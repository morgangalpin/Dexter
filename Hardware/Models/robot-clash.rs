#!/bin/bash
//! 2>/dev/null; command -v rust-script >/dev/null 2>&1 || { echo "Error: Install rust-script with: cargo install rust-script" >&2; exit 1; }; exec rust-script "$0" "$@"
//! Check the whole robot, in one of `robot_assembly.scad`'s poses, for what no
//! group's own clash check sees: the joins between groups, and the parts the
//! pose turns past each other across J1, J2 and J3.
//!
//! ```text
//! ./robot-clash.rs [--pose straight|curled] [--reuse] [-- <scadmesh clash options>]
//! ```
//!
//! The manifest is built, never written by hand. Each group's part takes its
//! kind, side, bearing, engaged pairs and exceptions from that group's own
//! `<assembly>.clash.json`, so a group's manifest stays the one place that says
//! them. SIDES maps each group's side onto the robot: the label two parts must
//! differ in to be turning past each other, and the rigid body the pose carries
//! the part with. `robot_assembly.scad` echoes the body it draws each part on;
//! a part drawn on another body than its side's fails the run. The robot's own
//! parts (the L2 and L3 tubes and the belts) are bought, each belt on its own
//! side and engaged with the parts the robot says it runs on.
//!
//! Every part is exported in the pose, through the robot's `part` variable, to
//! `out/robot-clash/<pose>/`. Only the parts within REACH of a part of another
//! group, or on another body, go into the check; `scadmesh clash` keeps each
//! pair's result in `out/robot-clash/pairs/`. The report then leaves out every
//! pair inside one group on one body, which the pose does not move and that
//! group's own check owns. In any pose but the first, it also leaves out every
//! pair on one robot side, which no pose moves and the first pose holds:
//! turned, such a pair's seats stand oblique to the axes `scadmesh clash`
//! samples along, and their edges read as contacts. Exits 1 on a failure or an
//! inconsistency.
//!
//! ```cargo
//! [dependencies]
//! anyhow = "1"
//! serde_json = "1"
//! render-check = { path = "render-check" }
//! ```

use anyhow::{bail, Context, Result};
use render_check::meshes::BACKEND;
use render_check::plan::{Graph, Job};
use render_check::sched::{run_jobs, Outcome, Status};
use render_check::{diagnostics, print_fits, run, Ctx};
use serde_json::{json, Value};
use std::collections::{BTreeMap, BTreeSet};
use std::path::Path;
use std::time::SystemTime;

const ROBOT: &str = "robot_assembly.scad";
const OUT: &str = "out/robot-clash";
const POSES: &[&str] = &["straight", "curled"];
/// How near another group's part, or another body's, a part must come to be checked, mm.
const REACH: f64 = 2.0;
/// The facets every part is exported at: the parts' own (assembly-clearance skill).
const FN: &str = "$fn=360";

/// Each group's slug in the robot and its clash manifest.
const GROUPS: &[(&str, &str)] = &[
    ("base", "100-Base/base_assembly"), ("pivot", "300-Pivot/pivot_assembly"),
    ("armbody", "200-ArmBody/armbody_assembly"), ("endarm", "400-EndArm/endarm_assembly"),
    ("exgear", "500-ExternalGear/exgear_assembly"), ("diff", "700-Differential/diff_assembly"),
    ("tool", "900-ToolInterface/tool_assembly"), ("gripper", "920-ParallelGripper/gripper_assembly"),
    ("claw2", "930-ClawGripper/claw2_assembly"), ("claw4", "930-ClawGripper/claw4_assembly"),
    ("harness", "800-Harness/harness_assembly"),
];

/// [slug, group side, robot side, body]. A robot side names what moves together
/// across groups (the differential's output, the tool interface's base and the
/// gripper's are one); a body is one of the four the pose turns
/// (robot_assembly.scad THE POSE). A slug of "*tool" stands for the tool
/// interface and every gripper.
const SIDES: &[(&str, &str, &str, &str)] = &[
    ("base", "fixed", "ground", "ground"), ("base", "turning", "j1", "j1"), ("base", "rotor", "base_rotor", "j1"),
    ("pivot", "fixed", "ground", "ground"), ("pivot", "turning", "j1", "j1"), ("pivot", "arm", "j2", "j2"),
    ("armbody", "turning", "j1", "j1"), ("armbody", "rotor", "armbody_rotor", "j1"),
    ("armbody", "fixed", "j2", "j2"), ("armbody", "idler", "armbody_idler", "j2"),
    ("exgear", "fixed", "j2", "j2"), ("exgear", "input", "exgear_input", "j2"),
    ("exgear", "diff_input", "exgear_diff_input", "j2"), ("exgear", "output", "exgear_output", "j2"),
    ("harness", "fixed", "j2", "j2"),
    ("endarm", "l2", "j2", "j2"), ("endarm", "l3", "j3", "j3"),
    ("endarm", "inner", "endarm_inner", "j2"), ("endarm", "outer", "endarm_outer", "j2"),
    ("diff", "fixed", "j3", "j3"), ("diff", "carrier", "j4", "j3"), ("diff", "out", "j5", "j3"),
    ("diff", "in_a", "diff_in_a", "j3"), ("diff", "in_b", "diff_in_b", "j3"),
    ("*tool", "fixed", "j5", "j3"), ("*tool", "roll", "roll", "j3"), ("*tool", "span", "span", "j3"),
];

/// One part of the robot's manifest.
#[derive(Clone, Debug, PartialEq)]
struct Part {
    id: String,
    group: String,
    kind: String,
    side: String,
    body: String,
    bearing: Option<(String, String)>,
}

/// What `robot_assembly.scad` echoes for this script.
struct Echo {
    skips: Vec<(String, Vec<String>)>,
    bodies: BTreeMap<String, String>,
    frames: Vec<(String, String, Value)>,
    belts_on: Vec<(String, Vec<String>)>,
}

/// The robot's manifest, before the parts out of reach are dropped.
#[derive(Default)]
struct Manifest {
    parts: Vec<Part>,
    engaged: Vec<(String, String)>,
    exceptions: Vec<Value>,
    errors: Vec<String>,
    unchecked: Vec<String>,
    /// Each (owning group, group id) already in, so a part two manifests of one group list goes in once.
    seen: BTreeSet<(String, String)>,
}

/// The group whose own checks hold a slug's pairs: a gripper's manifest lists the tool interface's parts
/// it is built on, so the tool interface and every gripper are one.
fn owner(slug: &str) -> &str {
    if ["gripper", "claw2", "claw4"].contains(&slug) { "tool" } else { slug }
}

struct Args {
    pose: String,
    reuse: bool,
    passthrough: Vec<String>,
}

const USAGE: &str = "usage: robot-clash.rs [--pose straight|curled] [--reuse] [-- <scadmesh clash options>]";

fn parse_args(args: &[String]) -> Result<Args> {
    let (own, rest) = match args.iter().position(|a| a == "--") {
        Some(i) => (&args[..i], args[i + 1..].to_vec()),
        None => (args, Vec::new()),
    };
    let (mut pose, mut reuse, mut it) = ("straight".to_string(), false, own.iter());
    while let Some(a) = it.next() {
        match a.as_str() {
            "--reuse" => reuse = true,
            "--pose" => pose = it.next().context(USAGE)?.clone(),
            s if s.starts_with("--pose=") => pose = s["--pose=".len()..].to_string(),
            other => bail!("unexpected argument {other}\n{USAGE}"),
        }
    }
    if !POSES.contains(&pose.as_str()) {
        bail!("no such pose {pose}: one of {POSES:?}");
    }
    Ok(Args { pose, reuse, passthrough: rest })
}

/// The robot side and body of a group's side.
fn side_of(slug: &str, side: &str) -> Option<(&'static str, &'static str)> {
    let tool = ["tool", "gripper", "claw2", "claw4"].contains(&slug);
    SIDES.iter().find(|s| (s.0 == slug || (tool && s.0 == "*tool")) && s.1 == side).map(|s| (s.2, s.3))
}

/// The value of one `ECHO: name = value` line, as JSON (OpenSCAD's lists,
/// strings and numbers are JSON's).
fn echoed(text: &str, name: &str) -> Result<Value> {
    let tag = format!("ECHO: {name} = ");
    let line = text.lines().find_map(|l| l.strip_prefix(&tag)).with_context(|| format!("the robot echoes no {name}"))?;
    serde_json::from_str(line).with_context(|| format!("parsing the robot's {name}"))
}

fn strings(v: &Value) -> Vec<String> {
    v.as_array().map(|a| a.iter().filter_map(|s| s.as_str().map(String::from)).collect()).unwrap_or_default()
}

fn parse_echo(text: &str) -> Result<Echo> {
    let pairs = |name| -> Result<Vec<(String, Value)>> {
        Ok(echoed(text, name)?.as_array().context(name)?.iter()
            .map(|e| (e[0].as_str().unwrap_or_default().to_string(), e[1].clone())).collect())
    };
    let frames = echoed(text, "frames")?.as_array().context("frames")?.iter()
        .map(|f| (f[0].as_str().unwrap_or_default().into(), f[1].as_str().unwrap_or_default().into(), f[2].clone()))
        .collect();
    Ok(Echo {
        skips: pairs("skips")?.into_iter().map(|(k, v)| (k, strings(&v))).collect(),
        bodies: pairs("bodies")?.into_iter().map(|(k, v)| (k, v.as_str().unwrap_or_default().to_string())).collect(),
        frames,
        belts_on: pairs("belts_on")?.into_iter().map(|(k, v)| (k, strings(&v))).collect(),
    })
}

/// A point carried by a 4 x 4 matrix.
fn apply(m: &Value, p: &[f64; 3]) -> [f64; 3] {
    let row = |i: usize| (0..3).map(|j| m[i][j].as_f64().unwrap_or(0.0) * p[j]).sum::<f64>() + m[i][3].as_f64().unwrap_or(0.0);
    [row(0), row(1), row(2)]
}

/// A bearing's race's bearing: "b_inner" is b's.
fn bare(id: &str) -> &str {
    ["_inner", "_outer", "_shield"].iter().find_map(|s| id.strip_suffix(s)).unwrap_or(id)
}

/// The body a group's part is drawn on, for its frame: its own, or its bearing's, or the group's only one.
fn drawn_body(echo: &Echo, slug: &str, id: &str) -> Option<String> {
    let rid = |i: &str| format!("{slug}-{i}");
    let only: Vec<&String> = echo.frames.iter().filter(|f| f.0 == slug).map(|f| &f.1).collect();
    echo.bodies.get(&rid(id)).or_else(|| echo.bodies.get(&rid(bare(id))))
        .or(if only.len() == 1 { Some(only[0]) } else { None }).cloned()
}

fn load(models: &Path, file: &str) -> Result<Value> {
    let path = models.join(format!("{file}.clash.json"));
    serde_json::from_str(&std::fs::read_to_string(&path).with_context(|| format!("reading {}", path.display()))?)
        .with_context(|| format!("parsing {}", path.display()))
}

/// One group's manifest entries in the robot, with its engaged pairs and exceptions.
fn add_group(m: &mut Manifest, echo: &Echo, slug: &str, skip: &[String], group: &Value) {
    let mut ids = BTreeSet::new();
    for e in group["parts"].as_array().into_iter().flatten() {
        let (id, rid) = (e["id"].as_str().unwrap_or_default(), format!("{slug}-{}", e["id"].as_str().unwrap_or_default()));
        if !wanted(m, echo, slug, skip, e) {
            continue;
        }
        match part_of(echo, slug, &rid, e) {
            Ok(p) => { ids.insert(id.to_string()); m.parts.push(p); }
            Err(err) => m.errors.push(format!("{err:#}")),
        }
    }
    add_pairs(m, echo, slug, group, &ids);
}

/// Whether a manifest entry goes in: not drawn by another group, not in already, and drawn by the robot.
fn wanted(m: &mut Manifest, echo: &Echo, slug: &str, skip: &[String], e: &Value) -> bool {
    let (id, bearing) = (e["id"].as_str().unwrap_or_default(), e["bearing"].as_str());
    let rid = format!("{slug}-{id}");
    if skip.iter().any(|s| s == id || Some(s.as_str()) == bearing) || !m.seen.insert((owner(slug).into(), id.into())) {
        return false;
    }
    if bearing.is_none() && !echo.bodies.contains_key(&rid) {
        m.unchecked.push(format!("{rid} (in its manifest, not drawn by the robot)"));
        return false;
    }
    true
}

fn part_of(echo: &Echo, slug: &str, rid: &str, e: &Value) -> Result<Part> {
    let side = e["side"].as_str().unwrap_or_default();
    let (label, body) = side_of(slug, side).with_context(|| format!("{rid}: no robot side for {slug}'s side {side}"))?;
    let bearing = e["bearing"].as_str().map(|b| (format!("{slug}-{b}"), e["race"].as_str().unwrap_or_default().to_string()));
    if let Some(drawn) = echo.bodies.get(rid).filter(|_| bearing.is_none()) {
        if drawn != body {
            bail!("{rid}: the robot draws it on {drawn}, but its side, {slug}'s {side}, moves with {body}");
        }
    }
    Ok(Part { id: rid.into(), group: owner(slug).into(), kind: e["kind"].as_str().unwrap_or_default().into(),
              side: label.into(), body: body.into(), bearing })
}

/// A group's engaged pairs, and its exceptions carried into the robot's frame by the first part's frame.
fn add_pairs(m: &mut Manifest, echo: &Echo, slug: &str, group: &Value, ids: &BTreeSet<String>) {
    let pair = |v: &Value| -> Option<(String, String)> {
        let (a, b) = (v[0].as_str()?, v[1].as_str()?);
        (ids.contains(a) && ids.contains(b)).then(|| (a.to_string(), b.to_string()))
    };
    for (a, b) in group["engaged"].as_array().into_iter().flatten().filter_map(pair) {
        m.engaged.push((format!("{slug}-{a}"), format!("{slug}-{b}")));
    }
    for x in group["exceptions"].as_array().into_iter().flatten() {
        let Some((a, b)) = pair(&x["pair"]) else { continue };
        let frame = drawn_body(echo, slug, &a).and_then(|body| echo.frames.iter().find(|f| f.0 == slug && f.1 == body));
        let (Some(f), Some(at)) = (frame, x["at"].as_array()) else { continue };
        let p = [0, 1, 2].map(|i| at[i].as_f64().unwrap_or(0.0));
        m.exceptions.push(json!({"pair": [format!("{slug}-{a}"), format!("{slug}-{b}")], "at": apply(&f.2, &p),
                                 "radius": x["radius"], "reason": x["reason"]}));
    }
}

/// The robot's own parts: the tubes and the belts, and what each belt runs on.
fn add_own(m: &mut Manifest, echo: &Echo) {
    for (id, body) in echo.bodies.iter().filter(|(id, _)| !id.contains('-')) {
        let side = if id.starts_with("belt_") { id.clone() } else { body.clone() };
        m.parts.push(Part { id: id.clone(), group: "robot".into(), kind: "bought".into(), side, body: body.clone(), bearing: None });
    }
    for (belt, on) in &echo.belts_on {
        m.engaged.extend(on.iter().map(|p| (belt.clone(), p.clone())));
    }
}

fn build(models: &Path, echo: &Echo) -> Result<Manifest> {
    let mut m = Manifest::default();
    for (slug, skip) in &echo.skips {
        let file = GROUPS.iter().find(|g| g.0 == slug).with_context(|| format!("no clash manifest for the robot's group {slug}"))?.1;
        add_group(&mut m, echo, slug, skip, &load(models, file)?);
    }
    add_own(&mut m, echo);
    let listed: BTreeSet<String> = m.parts.iter().map(|p| p.id.clone()).collect();
    let bearings: BTreeSet<String> = m.parts.iter().filter_map(|p| p.bearing.as_ref().map(|b| b.0.clone())).collect();
    for id in echo.bodies.keys().filter(|id| id.contains('-') && !listed.contains(*id) && !bearings.contains(*id)) {
        m.unchecked.push(format!("{id} (drawn by the robot, in no clash manifest)"));
    }
    Ok(m)
}

/// The newest `.scad` under the models directory, outside `out/`.
fn newest_source(dir: &Path) -> Result<SystemTime> {
    let mut newest = SystemTime::UNIX_EPOCH;
    for entry in std::fs::read_dir(dir)? {
        let path = entry?.path();
        if path.is_dir() && path.file_name().is_some_and(|n| n != "out" && n != "target") {
            newest = newest.max(newest_source(&path)?);
        } else if path.extension().is_some_and(|e| e == "scad") {
            newest = newest.max(std::fs::metadata(&path)?.modified()?);
        }
    }
    Ok(newest)
}

fn export_args(pose: &str, id: &str, out: &str) -> Vec<String> {
    let mut a: Vec<String> = [BACKEND, "-o", out, "--export-format=binstl"].map(String::from).to_vec();
    for d in [format!("part=\"{id}\""), format!("pose=\"{pose}\""), FN.to_string()] {
        a.extend(["-D".to_string(), d]);
    }
    a.push(ROBOT.to_string());
    a
}

fn export_part(ctx: &Ctx, pose: &str, id: &str, out: &str) -> Result<()> {
    let owned = export_args(pose, id, out);
    let r = run(&ctx.openscad, &owned.iter().map(String::as_str).collect::<Vec<_>>(), &ctx.dir)?;
    let complaints = diagnostics(&r.stderr);
    if !r.ok || !complaints.is_empty() {
        bail!("exporting {id} failed:\n{}", if r.ok { complaints.join("\n") } else { r.stderr.trim_end().to_string() });
    }
    Ok(())
}

/// Export every part not already fresh, all at once.
fn export(ctx: &Ctx, pose: &str, dir: &str, ids: &[String], reuse: bool) -> Result<usize> {
    let sources = newest_source(&ctx.dir)?;
    let path = |id: &str| format!("{dir}/{id}.stl");
    let fresh = |id: &str| std::fs::metadata(ctx.dir.join(path(id))).and_then(|m| m.modified()).is_ok_and(|t| t > sources);
    let graph = Graph::new(ids.iter().filter(|id| !(reuse && fresh(id))).map(|id| Job::new(id)).collect())?;
    let workers = std::thread::available_parallelism().map_or(1, |n| n.get());
    let results = run_jobs(&graph, workers, false, |job| match export_part(ctx, pose, &job.id, &path(&job.id)) {
        Ok(()) => Outcome { ok: true, output: String::new() },
        Err(e) => Outcome { ok: false, output: format!("{e:#}\n") },
    });
    results.iter().for_each(|r| print!("{}", r.output));
    if results.iter().any(|r| r.status != Status::Passed) {
        bail!("not every part exported");
    }
    Ok(results.len())
}

type Bbox = ([f64; 3], [f64; 3]);

/// A binary STL's bounding box.
fn bbox(path: &Path) -> Result<Bbox> {
    let data = std::fs::read(path).with_context(|| format!("reading {}", path.display()))?;
    let n = u32::from_le_bytes(data.get(80..84).context("a truncated STL")?.try_into()?) as usize;
    let mut b = ([f64::MAX; 3], [f64::MIN; 3]);
    for t in 0..n {
        for v in 0..3 {
            let at = 84 + t * 50 + 12 + v * 12;
            for i in 0..3 {
                let x = f32::from_le_bytes(data[at + 4 * i..at + 4 * i + 4].try_into()?) as f64;
                b.0[i] = b.0[i].min(x);
                b.1[i] = b.1[i].max(x);
            }
        }
    }
    Ok(b)
}

fn gap(a: &Bbox, b: &Bbox) -> f64 {
    (0..3).map(|i| (a.0[i] - b.1[i]).max(b.0[i] - a.1[i]).max(0.0)).fold(0.0, f64::max)
}

/// Whether the pose can move a pair, or no group's check holds both: the pairs this check owns. In a
/// posed run (any pose but the first), only the pairs on two robot sides, which the pose can move.
fn owned(a: &Part, b: &Part, posed: bool) -> bool {
    (a.group != b.group || a.body != b.body) && (!posed || a.side != b.side)
}

/// The parts within REACH of a part this check owns a pair with.
/// A bearing goes in with all three of its races or none.
fn in_reach(parts: &[Part], boxes: &[Bbox], posed: bool) -> Vec<Part> {
    let near: Vec<bool> = (0..parts.len())
        .map(|i| (0..parts.len()).any(|j| j != i && owned(&parts[i], &parts[j], posed) && gap(&boxes[i], &boxes[j]) <= REACH)).collect();
    let bearing = |i: usize| parts[i].bearing.as_ref().map(|b| b.0.clone());
    let kept: BTreeSet<String> = (0..parts.len()).filter(|&i| near[i]).filter_map(bearing).collect();
    (0..parts.len()).filter(|&i| near[i] || bearing(i).is_some_and(|b| kept.contains(&b))).map(|i| parts[i].clone()).collect()
}

fn manifest_json(parts: &[Part], m: &Manifest) -> Value {
    let ids: BTreeSet<&str> = parts.iter().map(|p| p.id.as_str()).collect();
    let both = |a: &str, b: &str| ids.contains(a) && ids.contains(b);
    let entries: Vec<Value> = parts.iter().map(|p| {
        let mut e = json!({"id": p.id, "kind": p.kind, "side": p.side});
        if let Some((b, r)) = &p.bearing {
            e["bearing"] = json!(b);
            e["race"] = json!(r);
        }
        e
    }).collect();
    let engaged: Vec<Value> = m.engaged.iter().filter(|(a, b)| both(a, b)).map(|(a, b)| json!([a, b])).collect();
    let exceptions: Vec<&Value> = m.exceptions.iter()
        .filter(|x| both(x["pair"][0].as_str().unwrap_or_default(), x["pair"][1].as_str().unwrap_or_default())).collect();
    json!({"parts": entries, "engaged": engaged, "exceptions": exceptions})
}

/// The report: every owned pair within reach, then each owned failure and bridged bearing.
fn report(result: &Value, parts: &[Part], posed: bool) -> usize {
    let by_id: BTreeMap<&str, &Part> = parts.iter().map(|p| (p.id.as_str(), p)).collect();
    let owns = |a: &str, b: &str| matches!((by_id.get(a), by_id.get(b)), (Some(x), Some(y)) if owned(x, y, posed));
    let pairs: Vec<&Value> = result["pairs"].as_array().into_iter().flatten()
        .filter(|p| owns(p["a"].as_str().unwrap_or_default(), p["b"].as_str().unwrap_or_default())).collect();
    println!("{:<64} {:>6} {:>8}  verdict", "pair", "needs", "min gap");
    let mut failures = 0;
    for p in &pairs {
        let bad = p["issues"].as_array().is_some_and(|i| !i.is_empty());
        failures += bad as usize;
        println!("{:<64} {:>6.3} {:>8.3}  {}", format!("{} x {}", str_of(p, "a"), str_of(p, "b")),
                 p["need"].as_f64().unwrap_or(0.0), p["min_gap"].as_f64().unwrap_or(0.0), if bad { "FAIL" } else { "ok" });
    }
    for p in pairs.iter().filter(|p| p["issues"].as_array().is_some_and(|i| !i.is_empty())) {
        println!("\n{} x {}:", str_of(p, "a"), str_of(p, "b"));
        strings(&p["issues"]).iter().for_each(|i| println!("  {i}"));
    }
    failures + bridges(result, &by_id)
}

fn str_of<'a>(v: &'a Value, k: &str) -> &'a str {
    v[k].as_str().unwrap_or_default()
}

/// Parts of one group bridging another's bearing.
fn bridges(result: &Value, by_id: &BTreeMap<&str, &Part>) -> usize {
    let group_of = |id: &str| by_id.get(id).map(|p| p.group.clone());
    let bad: Vec<&Value> = result["bearings"].as_array().into_iter().flatten()
        .filter(|b| b["bridges"].as_bool() == Some(true))
        .filter(|b| group_of(str_of(b, "part")) != group_of(&format!("{}_inner", str_of(b, "bearing")))).collect();
    bad.iter().for_each(|b| println!("\n{} touches both races of {}", str_of(b, "part"), str_of(b, "bearing")));
    bad.len()
}

fn robot_echo(ctx: &Ctx, pose: &str, dir: &str) -> Result<Echo> {
    let out = format!("{dir}/robot.echo");
    let args = [BACKEND, "-o", &out, "-D", "part=\"frame\"", "-D", &format!("pose=\"{pose}\""), ROBOT];
    let r = run(&ctx.openscad, &args, &ctx.dir)?;
    // An echo export writes the run's errors and warnings into the file, not to stderr.
    let text = std::fs::read_to_string(ctx.dir.join(&out)).unwrap_or_default();
    let complaints: Vec<&str> = text.lines().filter(|l| l.starts_with("ERROR") || l.starts_with("WARNING")).collect();
    if !r.ok || !diagnostics(&r.stderr).is_empty() || !complaints.is_empty() {
        bail!("echoing the robot failed:\n{}{}", r.stderr.trim_end(), complaints.join("\n"));
    }
    parse_echo(&text)
}

fn clash(ctx: &Ctx, manifest: &str, dir: &str, extra: &[String]) -> Result<Value> {
    let fits = print_fits(&std::fs::read_to_string(ctx.dir.join("print_fit.scad")).context("reading print_fit.scad")?)?;
    let mut args: Vec<String> = ["clash", manifest, "--mesh-dir", dir, "--cache", &format!("{OUT}/pairs"), "--json"].map(String::from).to_vec();
    for (flag, v) in [("--slip", fits.0), ("--press", fits.1), ("--run", fits.2)] {
        args.extend([flag.to_string(), v.to_string()]);
    }
    args.extend(extra.iter().cloned());
    let r = run(&ctx.scadmesh, &args.iter().map(String::as_str).collect::<Vec<_>>(), &ctx.dir)?;
    eprint!("{}", r.stderr);
    serde_json::from_str(&r.stdout).with_context(|| format!("scadmesh clash gave no report:\n{}", r.stdout.trim_end()))
}

fn main() -> Result<()> {
    let args = parse_args(&std::env::args().skip(1).collect::<Vec<_>>())?;
    let ctx = Ctx::new(std::env::current_dir()?)?;
    let dir = format!("{OUT}/{}", args.pose);
    std::fs::create_dir_all(ctx.dir.join(&dir))?;
    let echo = robot_echo(&ctx, &args.pose, &dir)?;
    let m = build(&ctx.dir, &echo)?;
    let ids: Vec<String> = m.parts.iter().map(|p| p.id.clone()).collect();
    println!("{} parts in the {} pose; exporting to {dir}/", ids.len(), args.pose);
    let made = export(&ctx, &args.pose, &dir, &ids, args.reuse)?;
    let boxes = m.parts.iter().map(|p| bbox(&ctx.dir.join(format!("{dir}/{}.stl", p.id)))).collect::<Result<Vec<_>>>()?;
    let posed = args.pose != POSES[0];
    let parts = in_reach(&m.parts, &boxes, posed);
    println!("{made} exported; {} within {REACH} mm of another group or body", parts.len());
    let manifest = format!("{dir}/robot.clash.json");
    std::fs::write(ctx.dir.join(&manifest), serde_json::to_string_pretty(&manifest_json(&parts, &m))?)?;
    let failures = report(&clash(&ctx, &manifest, &dir, &args.passthrough)?, &parts, posed);
    m.unchecked.iter().for_each(|u| println!("unchecked: {u}"));
    m.errors.iter().for_each(|e| println!("ERROR: {e}"));
    println!("\n{failures} failure(s), {} inconsistenc(ies) in the {} pose", m.errors.len(), args.pose);
    std::process::exit(if failures + m.errors.len() == 0 { 0 } else { 1 });
}

#[cfg(test)]
mod tests {
    use super::*;

    fn part(id: &str, group: &str, body: &str) -> Part {
        Part { id: id.into(), group: group.into(), kind: "printed".into(), side: body.into(), body: body.into(), bearing: None }
    }

    #[test]
    fn arguments_take_a_pose_and_pass_the_rest_on() {
        let a = parse_args(&["--pose".into(), "curled".into(), "--reuse".into(), "--".into(), "--spacing".into(), "0.1".into()]).unwrap();
        assert_eq!((a.pose.as_str(), a.reuse), ("curled", true));
        assert_eq!(a.passthrough, ["--spacing", "0.1"]);
        assert_eq!(parse_args(&[]).unwrap().pose, "straight");
        assert_eq!(parse_args(&["--pose=curled".into()]).unwrap().pose, "curled");
        assert!(parse_args(&["--pose".into(), "bent".into()]).is_err());
        assert!(parse_args(&["--bogus".into()]).is_err());
    }

    #[test]
    fn sides_map_onto_the_robot_and_tools_share_theirs() {
        assert_eq!(side_of("armbody", "turning"), Some(("j1", "j1")));
        assert_eq!(side_of("claw4", "span"), Some(("span", "j3")));
        assert_eq!(side_of("diff", "out"), side_of("tool", "fixed").map(|s| (s.0, "j3")));
        assert_eq!(side_of("base", "nowhere"), None);
    }

    #[test]
    fn races_name_their_bearing() {
        assert_eq!(bare("bearing_lower_inner"), "bearing_lower");
        assert_eq!(bare("b6703_hub_shield"), "b6703_hub");
        assert_eq!(bare("hub"), "hub");
    }

    #[test]
    fn echo_lines_parse_as_json() {
        let text = "ECHO: skips = [[\"base\", [\"pivot\"]]]\nECHO: bodies = [[\"base-disc\", \"ground\"], [\"l2_tube\", \"j2\"]]\n\
                    ECHO: frames = [[\"base\", \"ground\", [[1, 0, 0, 5], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]]]\n\
                    ECHO: belts_on = [[\"belt_a\", [\"exgear-gear\"]]]\n";
        let e = parse_echo(text).unwrap();
        assert_eq!(e.skips, [("base".to_string(), vec!["pivot".to_string()])]);
        assert_eq!(e.bodies["l2_tube"], "j2");
        assert_eq!(apply(&e.frames[0].2, &[1.0, 2.0, 3.0]), [6.0, 2.0, 3.0]);
        assert_eq!(drawn_body(&e, "base", "bearing_lower_inner").as_deref(), Some("ground"));
        assert!(parse_echo("nothing").is_err());
    }

    #[test]
    fn a_group_builds_its_parts_pairs_and_exceptions() {
        let e = parse_echo("ECHO: skips = []\nECHO: bodies = [[\"base-disc\", \"ground\"], [\"base-skirt\", \"ground\"]]\n\
                            ECHO: frames = [[\"base\", \"ground\", [[1, 0, 0, 5], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]]]\n\
                            ECHO: belts_on = []\n").unwrap();
        let g = json!({"parts": [{"id": "disc", "kind": "printed", "side": "fixed"},
                                 {"id": "skirt", "kind": "printed", "side": "turning"},
                                 {"id": "b_inner", "kind": "bought", "side": "turning", "bearing": "b", "race": "inner"},
                                 {"id": "probe", "kind": "printed", "side": "fixed"},
                                 {"id": "pivot", "kind": "printed", "side": "turning"}],
                       "engaged": [["disc", "skirt"], ["disc", "probe"]],
                       "exceptions": [{"pair": ["disc", "b_inner"], "at": [0, 0, 0], "radius": 1, "reason": "r"}]});
        let mut m = Manifest::default();
        add_group(&mut m, &e, "base", &["pivot".to_string()], &g);
        assert_eq!(m.parts.iter().map(|p| p.id.as_str()).collect::<Vec<_>>(), ["base-disc", "base-b_inner"]);
        assert_eq!(m.errors.len(), 1, "the skirt is drawn on the ground, its side turns with J1");
        assert_eq!(m.unchecked.len(), 1);
        assert!(m.engaged.is_empty(), "neither engaged pair has both its parts in the robot's manifest");
        assert_eq!(m.exceptions[0]["at"], json!([5.0, 0.0, 0.0]));
        assert_eq!(m.parts[1].bearing, Some(("base-b".to_string(), "inner".to_string())));
    }

    #[test]
    fn only_pairs_the_pose_moves_or_no_group_holds_are_owned() {
        let (a, b, c, d) = (part("x-a", "x", "j2"), part("x-b", "x", "j2"), part("x-c", "x", "j3"), part("y-d", "y", "j2"));
        assert!(!owned(&a, &b, false));
        assert!(owned(&a, &c, false) && owned(&a, &d, false));
        assert!(!owned(&a, &d, true), "a and d are on one robot side, which a pose cannot move");
        assert!(owned(&a, &c, true));
        let near = ([0.0; 3], [1.0; 3]);
        let far = ([10.0; 3], [11.0; 3]);
        let kept = in_reach(&[a.clone(), b.clone(), d.clone()], &[near, near, far], false);
        assert!(kept.is_empty(), "d is out of reach and a and b are one group's on one body");
        assert_eq!(in_reach(&[a, b, d], &[near, near, near], false).len(), 3);
    }

    #[test]
    fn a_bearing_is_kept_with_all_its_races() {
        let race = |id: &str, r: &str| Part { bearing: Some(("x-b".into(), r.into())), ..part(id, "x", "j2") };
        let parts = [race("x-b_inner", "inner"), race("x-b_outer", "outer"), part("y-c", "y", "j2")];
        let (near, far) = (([0.0; 3], [1.0; 3]), ([10.0; 3], [11.0; 3]));
        let kept = in_reach(&parts, &[near, far, near], false);
        assert_eq!(kept.len(), 3, "the outer race is out of reach, but its inner race is not");
    }

    #[test]
    fn a_gripper_and_its_tool_interface_are_one_group_and_list_a_part_once() {
        assert_eq!(owner("claw2"), "tool");
        assert_eq!(owner("base"), "base");
        let e = parse_echo("ECHO: skips = []\nECHO: bodies = [[\"tool-horn\", \"j3\"], [\"gripper-horn\", \"j3\"]]\n\
                            ECHO: frames = []\nECHO: belts_on = []\n").unwrap();
        let g = json!({"parts": [{"id": "horn", "kind": "printed", "side": "roll"}]});
        let mut m = Manifest::default();
        add_group(&mut m, &e, "tool", &[], &g);
        add_group(&mut m, &e, "gripper", &[], &g);
        assert_eq!(m.parts.len(), 1);
        assert_eq!(m.parts[0].group, "tool");
    }

    #[test]
    fn exports_name_the_part_pose_and_facets() {
        let a = export_args("curled", "base-disc", "o/base-disc.stl");
        assert_eq!(a.last().unwrap(), ROBOT);
        assert!(a.windows(2).any(|w| w == ["-D", "part=\"base-disc\""]));
        assert!(a.windows(2).any(|w| w == ["-D", "pose=\"curled\""]));
        assert!(a.windows(2).any(|w| w == ["-D", FN]));
    }

    #[test]
    fn the_manifest_keeps_only_pairs_it_holds_both_of() {
        let mut m = Manifest::default();
        m.engaged = vec![("a".into(), "b".into()), ("a".into(), "z".into())];
        m.exceptions = vec![json!({"pair": ["a", "z"], "at": [0, 0, 0], "radius": 1, "reason": "r"})];
        let mut p = part("a", "g", "j2");
        p.bearing = Some(("g-b".into(), "inner".into()));
        let j = manifest_json(&[p, part("b", "g", "j2")], &m);
        assert_eq!(j["engaged"], json!([["a", "b"]]));
        assert_eq!(j["exceptions"], json!([]));
        assert_eq!(j["parts"][0]["race"], "inner");
    }

    #[test]
    fn the_report_counts_owned_failures_and_foreign_bridges() {
        let parts = [part("x-a", "x", "j2"), part("x-b", "x", "j2"), part("y-c", "y", "j2"), part("x-r_inner", "x", "j2")];
        let r = json!({"pairs": [{"a": "x-a", "b": "x-b", "need": 0.15, "min_gap": 0.0, "issues": ["bad"]},
                                 {"a": "x-a", "b": "y-c", "need": 0.15, "min_gap": 0.0, "issues": ["bad"]},
                                 {"a": "x-b", "b": "y-c", "need": 0.15, "min_gap": 0.2, "issues": []}],
                       "bearings": [{"part": "y-c", "bearing": "x-r", "bridges": true},
                                    {"part": "x-a", "bearing": "x-r", "bridges": true}]});
        assert_eq!(report(&r, &parts, false), 2, "one owned failure, and y-c bridging x's bearing; x-a's is x's own");
        assert_eq!(report(&r, &parts, true), 1, "posed, x-a and y-c are on one side; only the bridge is left");
        assert!(gap(&([0.0; 3], [1.0; 3]), &([3.0, 0.0, 0.0], [4.0, 1.0, 1.0])) == 2.0);
    }
}
