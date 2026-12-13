#!/bin/bash
//! 2>/dev/null; command -v rust-script >/dev/null 2>&1 || { echo "Error: Install rust-script with: cargo install rust-script" >&2; exit 1; }; exec rust-script "$0" "$@"
//! Build the assembly tour: every assembly's section view, and one page that steps through them.
//!
//! ```text
//! ./tour.rs [--jobs N] [--only SLUG]... [--no-build] [--base REF] [--models DIR]
//! ```
//!
//! The views are `robot_assembly.view.json`, then every `*/*_assembly.view.json` in path order (the
//! group numbering). Each is written by `scadmesh view` (`$SCADMESH`, else `scadmesh` on PATH) to
//! `out/tour/<slug>/`, the slug being the sidecar's name less `_assembly.view.json`. `out/tour/index.html`
//! shows one view at a time under a bar holding the previous and next views and a list of them all; ← and →
//! step. Serve `out/tour` (for example `miniserve --index index.html out/tour`): the views load their parts
//! over HTTP. `--only` rebuilds the named views and rewrites the index; `--jobs` (default 4) is how many
//! views build at once; `--models` is the Hardware/Models directory, by default this script's own.
//!
//! The robot's view is composed rather than written whole. `robot_assembly.scad` draws every group's assembly and
//! echoes the ids it draws (`echo(parts = PARTS)`), each `<slug>-<id>` for a part of the view `<slug>`, or its own
//! (the stock, the belts, the frame). `robot_assembly.view.json` names only its own; each other part takes its
//! name, number, colour and group from its view (`compose`). There are hundreds, so they are exported to
//! `out/robot-parts/` in parallel by OpenSCAD (`$OPENSCAD`, else `openscad` on PATH), with the composed sidecar
//! and the echoes beside them, and `scadmesh view --stl-dir` reads them there.
//!
//! Each view's part list marks the parts that are new or changed since `--base` (default `version-3`), and
//! can show only those. A part with its own file (`<group>/<number>_<name>.scad`) is marked by that file and
//! the group libraries it uses; any other part, by whether the view's sidecar at the base has its id (see
//! `Marker`). `--no-build` builds nothing: it re-marks the views already built and rewrites the index.
//!
//! ```cargo
//! [dependencies]
//! anyhow = "1"
//! serde_json = "1"
//! ```

use anyhow::{bail, Context, Result};
use std::cell::RefCell;
use std::collections::{BTreeMap, HashMap, HashSet};
use std::path::{Component, Path, PathBuf};
use std::process::Command;
use std::sync::Mutex;
use std::time::Instant;

const SUFFIX: &str = "_assembly.view.json";
const ROBOT: &str = "robot_assembly.view.json";
const ROBOT_SLUG: &str = "robot";
/// The most robot parts exported at once: each OpenSCAD evaluates the whole robot.
const EXPORT_JOBS: usize = 12;
const BASE: &str = "version-3";
const MARKS_OPEN: &str = "<!--tour-marks-->";
const MARKS_CLOSE: &str = "<!--/tour-marks-->";
/// What mark_page() adds to a view's page, the marks at `/*MARKS*/{}` and the base at `/*BASE*/""`. It works
/// on the page `scadmesh view` writes: a row per part in `#parts`, each holding an `input[data-part]`, a
/// swatch, the name's span and the heights' span. Ticking a row's box shows the part, as a click does. The
/// page builds its rows in a module script, so this script is a module too: modules run in document order.
const MARKS: &str = r###"<!--tour-marks-->
<style>
  .mark { font: 600 10px/1.5 var(--mono); letter-spacing: .04em; text-transform: uppercase; padding: 0 5px;
    border-radius: 3px; margin-left: 6px; white-space: nowrap; }
  .mark.changed { color: var(--accent); background: var(--accent-soft); }
  .mark.new { color: var(--warn); background: var(--warn-soft); }
  .marks { display: flex; flex-wrap: wrap; align-items: center; gap: 4px 10px; margin: 6px 0 2px;
    font-size: 12.5px; color: var(--muted); }
  .marks label { margin-left: auto; color: var(--ink); white-space: nowrap; }
</style>
<script type="module">
// Written by tour.rs: the parts new or changed since the base, marked in the part list.
(() => {
  const MARKS = /*MARKS*/{}, BASE = /*BASE*/"";
  const rows = [...document.querySelectorAll("#parts input[data-part]")];
  if (!rows.length) return console.warn("tour.rs: the page has no part rows to mark");
  const word = m => (m === "new" ? "New" : "Changed") + " since " + BASE;
  for (const cb of rows) {
    const m = MARKS[cb.dataset.part], name = cb.closest(".part")?.querySelector(":scope > span:not([class])");
    if (m && name) name.append(Object.assign(document.createElement("span"), { className: "mark " + m, textContent: m, title: word(m) }));
  }
  const count = m => rows.filter(cb => MARKS[cb.dataset.part] === m).length;
  const head = Object.assign(document.createElement("div"), { className: "marks" });
  head.append(`Since ${BASE}: ${count("changed")} changed, ${count("new")} new`);
  const plain = rows.filter(cb => !MARKS[cb.dataset.part]), was = new Set();
  const set = (cb, on) => { cb.checked = on; cb.dispatchEvent(new Event("change", { bubbles: true })); };
  const only = Object.assign(document.createElement("input"), { type: "checkbox" });
  only.onchange = () => {
    for (const cb of plain) {
      if (only.checked) { if (cb.checked) was.add(cb); set(cb, false); }
      else if (was.delete(cb)) set(cb, true);
    }
  };
  const label = document.createElement("label");
  label.title = "Hide every part that is neither new nor changed";
  label.append(only, " Only these");
  if (plain.length && plain.length < rows.length) head.append(label);
  document.getElementById("parts").before(head);
})();
</script>
<!--/tour-marks-->"###;
/// The tour page; index_html() puts the views in at `/*VIEWS*/[]`.
const TEMPLATE: &str = r###"<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Dexter assembly tour</title>
<style>
  :root {
    --bar-bg: #f4f5f7; --bar-fg: #1f2329; --muted: #5b6470; --btn: #e3e6ea; --btn-hover: #d5d9de;
    --line: #d0d4d9; --page: #ffffff;
  }
  @media (prefers-color-scheme: dark) {
    :root {
      --bar-bg: #1f2329; --bar-fg: #e8eaed; --muted: #9aa3ad; --btn: #2d333b; --btn-hover: #3a414b;
      --line: #343a42; --page: #15181c;
    }
  }
  * { box-sizing: border-box; }
  html, body { margin: 0; height: 100%; background: var(--page); color: var(--bar-fg);
    font: 14px/1.3 system-ui, -apple-system, "Segoe UI", sans-serif; }
  nav { position: fixed; inset: 0 0 auto 0; height: 44px; display: flex; align-items: center; gap: 8px;
    padding: 0 12px; background: var(--bar-bg); border-bottom: 1px solid var(--line); z-index: 1; }
  .brand { font-weight: 600; white-space: nowrap; }
  .spacer { flex: 1; }
  button, select, a.alone { font: inherit; color: var(--bar-fg); background: var(--btn); border: 0;
    border-radius: 6px; height: 30px; padding: 0 10px; cursor: pointer; text-decoration: none; }
  button, a.alone { display: inline-block; line-height: 30px; white-space: nowrap; overflow: hidden;
    text-overflow: ellipsis; max-width: 22vw; }
  button:hover:not(:disabled), select:hover, a.alone:hover { background: var(--btn-hover); }
  button:disabled { opacity: .4; cursor: default; }
  select { max-width: min(40vw, 320px); }
  .count { color: var(--muted); font-variant-numeric: tabular-nums; white-space: nowrap; }
  iframe { position: fixed; top: 44px; left: 0; width: 100%; height: calc(100% - 44px); border: 0;
    display: block; background: var(--page); }
  @media (max-width: 640px) { .brand, .count, a.alone { display: none; } button { max-width: 26vw; } }
</style>
</head>
<body>
<nav aria-label="Assembly views">
  <span class="brand">Dexter</span>
  <span class="spacer"></span>
  <button id="prev" title="Previous view (←)"></button>
  <select id="pick" aria-label="Jump to a view"></select>
  <button id="next" title="Next view (→)"></button>
  <span class="count" id="count"></span>
  <span class="spacer"></span>
  <a class="alone" id="alone" target="_blank" rel="noopener" title="Open this view on its own page">Open ↗</a>
</nav>
<iframe id="view" title="Assembly view"></iframe>
<script>
  const VIEWS = /*VIEWS*/[];
  const pick = document.getElementById('pick');
  const frame = document.getElementById('view');
  VIEWS.forEach((v, i) => pick.add(new Option(`${i + 1}. ${v.title}${v.marked ? ` · ${v.marked} new/changed` : ''}`, v.slug)));

  function current() {
    const i = VIEWS.findIndex(v => '#' + v.slug === location.hash);
    return i < 0 ? 0 : i;
  }
  function go(slug) { location.hash = slug; }
  function step(d) { const v = VIEWS[current() + d]; if (v) go(v.slug); }
  function label(id, v, text) {
    const b = document.getElementById(id);
    b.disabled = !v;
    b.textContent = text(v ? v.title : (id === 'prev' ? 'Prev' : 'Next'));
    b.onclick = () => v && go(v.slug);
  }
  function show() {
    if (!VIEWS.length) return;
    const i = current(), v = VIEWS[i], src = v.slug + '/index.html';
    if (frame.getAttribute('src') !== src) frame.setAttribute('src', src);
    pick.value = v.slug;
    document.title = v.title + ' · Dexter';
    label('prev', VIEWS[i - 1], t => '‹ ' + t);
    label('next', VIEWS[i + 1], t => t + ' ›');
    document.getElementById('count').textContent = `${i + 1} / ${VIEWS.length}`;
    document.getElementById('alone').href = src;
  }
  function keys(e) {
    if (e.altKey || e.ctrlKey || e.metaKey || /^(INPUT|SELECT|TEXTAREA)$/.test(e.target.tagName)) return;
    if (e.key === 'ArrowLeft' || e.key === 'PageUp') { step(-1); e.preventDefault(); }
    if (e.key === 'ArrowRight' || e.key === 'PageDown') { step(1); e.preventDefault(); }
  }
  pick.onchange = () => go(pick.value);
  window.addEventListener('hashchange', show);
  document.addEventListener('keydown', keys);
  // The views are served from the same origin, so the arrows also work while a view has the focus.
  frame.addEventListener('load', () => {
    try { frame.contentWindow.document.addEventListener('keydown', keys); } catch (_) {}
  });
  if (!location.hash && VIEWS.length) history.replaceState(null, '', '#' + VIEWS[0].slug);
  show();
</script>
</body>
</html>
"###;

#[derive(Debug, Clone, PartialEq)]
struct View {
    slug: String,
    sidecar: PathBuf,
    title: String,
}

#[derive(Debug, PartialEq)]
struct Args {
    jobs: usize,
    only: Vec<String>,
    no_build: bool,
    base: String,
    models: Option<PathBuf>,
}

/// Each view's marked parts, by id: "new" or "changed".
type Marks = BTreeMap<String, &'static str>;

fn main() -> Result<()> {
    let args = parse_args(std::env::args().skip(1))?;
    let models = models_dir(&args)?;
    let views = discover(&models)?;
    let out = models.join("out").join("tour");
    // Marked first, so a bad --base fails before a long build.
    let marks = mark_views(&models, &args.base, &views)?;
    build_views(to_build(&args, &views)?, args.jobs, &|v| build_view(&models, &out, v, &views))?;
    write_marks(&out, &views, &marks, &args.base)?;
    write_index(&out, &views, &marks)?;
    println!("tour: {} views in {}", views.len(), out.display());
    Ok(())
}

fn parse_args(mut it: impl Iterator<Item = String>) -> Result<Args> {
    let mut args = Args { jobs: 4, only: vec![], no_build: false, base: BASE.into(), models: None };
    while let Some(a) = it.next() {
        let mut value = || it.next().with_context(|| format!("{a} needs a value"));
        match a.as_str() {
            "--jobs" => args.jobs = value()?.parse().context("--jobs takes a number")?,
            "--only" => args.only.push(value()?),
            "--no-build" => args.no_build = true,
            "--base" => args.base = value()?,
            "--models" => args.models = Some(PathBuf::from(value()?)),
            _ => bail!("unknown argument {a}; usage: tour.rs [--jobs N] [--only SLUG]... [--no-build] [--base REF] [--models DIR]"),
        }
    }
    if args.jobs == 0 {
        bail!("--jobs must be at least 1");
    }
    Ok(args)
}

fn models_dir(args: &Args) -> Result<PathBuf> {
    match &args.models {
        Some(dir) => Ok(dir.clone()),
        None => Ok(PathBuf::from(std::env::var("RUST_SCRIPT_BASE_PATH").context("run it as ./tour.rs, or pass --models")?)),
    }
}

/// The robot's view, then each group's assembly views, in path order.
fn discover(models: &Path) -> Result<Vec<View>> {
    let mut sidecars = vec![];
    for group in std::fs::read_dir(models)? {
        let group = group?.path();
        if group.is_dir() {
            sidecars.extend(std::fs::read_dir(&group)?.filter_map(|f| f.ok().map(|f| f.path())).filter(|p| slug_of(p).is_some()));
        }
    }
    sidecars.sort();
    let robot = models.join(ROBOT);
    if robot.is_file() {
        sidecars.insert(0, robot);
    }
    sidecars.iter().map(|p| view_of(models, p)).collect()
}

fn slug_of(sidecar: &Path) -> Option<String> {
    let name = sidecar.file_name()?.to_str()?;
    name.strip_suffix(SUFFIX).filter(|s| !s.is_empty()).map(str::to_string)
}

fn view_of(models: &Path, sidecar: &Path) -> Result<View> {
    let slug = slug_of(sidecar).with_context(|| format!("{} is not an assembly view", sidecar.display()))?;
    let text = std::fs::read_to_string(sidecar).with_context(|| format!("reading {}", sidecar.display()))?;
    let json: serde_json::Value = serde_json::from_str(&text).with_context(|| format!("parsing {}", sidecar.display()))?;
    let title = json["title"].as_str().unwrap_or(&slug).to_string();
    let rel = sidecar.strip_prefix(models).unwrap_or(sidecar).to_path_buf();
    Ok(View { slug, sidecar: rel, title })
}

/// The views to build: none with --no-build, else those --only names.
fn to_build(args: &Args, views: &[View]) -> Result<Vec<View>> {
    match args.no_build {
        true => Ok(vec![]),
        false => select(views, &args.only),
    }
}

/// The views named by --only, or all of them.
fn select(views: &[View], only: &[String]) -> Result<Vec<View>> {
    if only.is_empty() {
        return Ok(views.to_vec());
    }
    let known: Vec<&str> = views.iter().map(|v| v.slug.as_str()).collect();
    only.iter()
        .map(|s| views.iter().find(|v| &v.slug == s).cloned().with_context(|| format!("no view {s}; the views are {}", known.join(", "))))
        .collect()
}

/// Build the views, `jobs` at a time; every failure is reported before the run fails.
fn build_views(views: Vec<View>, jobs: usize, build: &(dyn Fn(&View) -> Result<()> + Sync)) -> Result<()> {
    in_parallel(views, jobs, "view", &|v| v.slug.clone(), build)
}

/// Run `work` on each item, `jobs` at a time; every failure is reported, by the item's label, before the run fails.
fn in_parallel<T: Send>(items: Vec<T>, jobs: usize, what: &str, label: &(dyn Fn(&T) -> String + Sync),
                        work: &(dyn Fn(&T) -> Result<()> + Sync)) -> Result<()> {
    let queue = Mutex::new(items.into_iter().rev().collect::<Vec<_>>());
    let failures = Mutex::new(vec![]);
    std::thread::scope(|s| {
        for _ in 0..jobs {
            s.spawn(|| {
                // Pop in its own statement: in a `while let`, the lock would be held through the work.
                loop {
                    let Some(item) = queue.lock().unwrap().pop() else { break };
                    if let Err(e) = work(&item) {
                        failures.lock().unwrap().push(format!("{}: {e:#}", label(&item)));
                    }
                }
            });
        }
    });
    let failures = failures.into_inner().unwrap();
    if !failures.is_empty() {
        bail!("{} {what}(s) failed:\n{}", failures.len(), failures.join("\n"));
    }
    Ok(())
}

fn build_view(models: &Path, out: &Path, view: &View, views: &[View]) -> Result<()> {
    let dir = out.join(&view.slug);
    if dir.exists() {
        std::fs::remove_dir_all(&dir).with_context(|| format!("clearing {}", dir.display()))?;
    }
    let started = Instant::now();
    let scadmesh = std::env::var_os("SCADMESH").unwrap_or_else(|| "scadmesh".into());
    let mut command = Command::new(&scadmesh);
    command.arg("view").current_dir(models);
    match view.slug == ROBOT_SLUG {
        true => { let parts = robot_parts(models, view, views)?; command.arg(parts.join(ROBOT)).arg("--stl-dir").arg(parts) }
        false => command.arg(&view.sidecar),
    };
    let run = command.arg("--out").arg(&dir).output().with_context(|| format!("running {}", scadmesh.to_string_lossy()))?;
    if !run.status.success() {
        bail!("scadmesh view failed:\n{}", tail(&String::from_utf8_lossy(&run.stderr), 12));
    }
    println!("built {} ({:.0} s)", view.slug, started.elapsed().as_secs_f64());
    Ok(())
}

/// The robot's parts, exported to `out/robot-parts/` with its echoes and its composed sidecar; returns that directory.
fn robot_parts(models: &Path, view: &View, views: &[View]) -> Result<PathBuf> {
    let dir = models.join("out").join("robot-parts");
    if dir.exists() {
        std::fs::remove_dir_all(&dir).with_context(|| format!("clearing {}", dir.display()))?;
    }
    std::fs::create_dir_all(&dir)?;
    let robot = read_json(&models.join(&view.sidecar))?;
    let scad = robot["scad"].as_str().context("the robot's view names no scad")?.to_string();
    openscad(models, &scad, &[], &dir.join("assembly.echo"))?;
    let parts = echoed_parts(&std::fs::read_to_string(dir.join("assembly.echo"))?)?;
    let subs = views.iter().filter(|v| v.slug != ROBOT_SLUG)
        .map(|v| Ok((v.slug.clone(), read_json(&models.join(&v.sidecar))?))).collect::<Result<BTreeMap<_, _>>>()?;
    let mut sidecar = compose(&robot, &parts, &subs)?;
    sidecar["scad"] = format!("../../{scad}").into();
    std::fs::write(dir.join(ROBOT), serde_json::to_string_pretty(&sidecar)?)?;
    let jobs = std::thread::available_parallelism().map_or(1, |n| n.get()).min(EXPORT_JOBS);
    let export = |p: &String| openscad(models, &scad, &["-D", &format!("part=\"{p}\"")], &dir.join(format!("{p}.stl")));
    in_parallel(parts, jobs, "part", &|p| p.clone(), &export)?;
    Ok(dir)
}

/// Run OpenSCAD (`$OPENSCAD`, else `openscad` on PATH) on `scad` in `models`, writing `out`.
fn openscad(models: &Path, scad: &str, args: &[&str], out: &Path) -> Result<()> {
    let exe = std::env::var_os("OPENSCAD").unwrap_or_else(|| "openscad".into());
    let run = Command::new(&exe).args(args).arg("-o").arg(out).arg(scad).current_dir(models).output()
        .with_context(|| format!("running {}", exe.to_string_lossy()))?;
    if !run.status.success() {
        bail!("openscad failed:\n{}", tail(&String::from_utf8_lossy(&run.stderr), 12));
    }
    Ok(())
}

fn read_json(path: &Path) -> Result<serde_json::Value> {
    let text = std::fs::read_to_string(path).with_context(|| format!("reading {}", path.display()))?;
    serde_json::from_str(&text).with_context(|| format!("parsing {}", path.display()))
}

/// The ids the robot's assembly draws, from its `echo(parts = PARTS)`.
fn echoed_parts(echo: &str) -> Result<Vec<String>> {
    let list = echo.lines().find_map(|l| l.strip_prefix("ECHO: parts = ")).context("the robot's assembly echoes no parts")?;
    serde_json::from_str(list).context("reading the echoed parts")
}

/// The robot's sidecar with its legend completed. An id the assembly draws is the robot sidecar's own, or
/// `<slug>-<id>`, which takes its name, number, colour and group from the view `slug`; those groups come first,
/// titled `<view title> · <group>`, in the order the assembly draws them. Every id drawn must be named, and
/// every id the robot's sidecar names must be drawn.
fn compose(robot: &serde_json::Value, parts: &[String], subs: &BTreeMap<String, serde_json::Value>) -> Result<serde_json::Value> {
    let own: Vec<String> = sidecar_parts(&robot.to_string())?.into_iter().map(|(id, _)| id).collect();
    let drawn: HashSet<&str> = parts.iter().map(String::as_str).collect();
    if let Some(id) = own.iter().find(|id| !drawn.contains(id.as_str())) {
        bail!("robot_assembly.view.json names {id}, which the robot's assembly does not draw");
    }
    let mut named: HashSet<String> = own.into_iter().collect();
    let mut slugs: Vec<&str> = vec![];
    for slug in parts.iter().filter_map(|p| p.split_once('-').map(|(s, _)| s)).filter(|s| subs.contains_key(*s)) {
        if !slugs.contains(&slug) {
            slugs.push(slug);
        }
    }
    let mut groups: Vec<serde_json::Value> = slugs.iter().flat_map(|s| sub_groups(s, &subs[*s], &drawn, &mut named)).collect();
    let unnamed: Vec<&str> = parts.iter().filter(|p| !named.contains(*p)).map(String::as_str).collect();
    if !unnamed.is_empty() {
        bail!("no view names {}", unnamed.join(", "));
    }
    groups.extend(robot["groups"].as_array().into_iter().flatten().cloned());
    let mut out = robot.clone();
    out["groups"] = groups.into();
    Ok(out)
}

/// The groups of the view `slug` that hold a drawn part not yet named, each holding only those, renamed `<slug>-<id>`.
fn sub_groups(slug: &str, sub: &serde_json::Value, drawn: &HashSet<&str>, named: &mut HashSet<String>) -> Vec<serde_json::Value> {
    let title = sub["title"].as_str().unwrap_or(slug);
    let mut groups = vec![];
    for g in sub["groups"].as_array().into_iter().flatten() {
        let kept: Vec<serde_json::Value> = g["parts"].as_array().into_iter().flatten().filter_map(|p| {
            let id = format!("{slug}-{}", p["id"].as_str()?);
            (drawn.contains(id.as_str()) && named.insert(id.clone())).then(|| { let mut p = p.clone(); p["id"] = id.into(); p })
        }).collect();
        if !kept.is_empty() {
            let mut g = g.clone();
            g["name"] = format!("{title} · {}", g["name"].as_str().unwrap_or_default()).into();
            g["parts"] = kept.into();
            groups.push(g);
        }
    }
    groups
}

fn tail(text: &str, lines: usize) -> String {
    let all: Vec<&str> = text.lines().collect();
    all[all.len().saturating_sub(lines)..].join("\n")
}

fn write_index(out: &Path, views: &[View], marks: &[Marks]) -> Result<()> {
    std::fs::create_dir_all(out)?;
    std::fs::write(out.join("index.html"), index_html(views, marks)).context("writing the tour's index.html")
}

/// The tour page, with the views' slugs, titles and counts of marked parts in its script.
fn index_html(views: &[View], marks: &[Marks]) -> String {
    let list: Vec<_> = views.iter().zip(marks)
        .map(|(v, m)| serde_json::json!({"slug": v.slug, "title": v.title, "marked": m.len()}))
        .collect();
    TEMPLATE.replace("/*VIEWS*/[]", &script_json(serde_json::json!(list)))
}

/// JSON that a page's script can hold: `</` cannot close the script.
fn script_json(value: serde_json::Value) -> String {
    value.to_string().replace("</", "<\\/")
}

/// Mark each built view's page; a view not built yet is left for its build.
fn write_marks(out: &Path, views: &[View], marks: &[Marks], base: &str) -> Result<()> {
    for (view, m) in views.iter().zip(marks) {
        let page = out.join(&view.slug).join("index.html");
        if let Ok(html) = std::fs::read_to_string(&page) {
            std::fs::write(&page, mark_page(&html, m, base)?).with_context(|| format!("writing {}", page.display()))?;
        }
    }
    Ok(())
}

/// The page with the marks' block before `</body>`, in place of any block a previous run added.
fn mark_page(html: &str, marks: &Marks, base: &str) -> Result<String> {
    let html = match (html.find(MARKS_OPEN), html.find(MARKS_CLOSE)) {
        (Some(a), Some(b)) if a < b => format!("{}{}", &html[..a], html[b + MARKS_CLOSE.len()..].trim_start_matches('\n')),
        _ => html.to_string(),
    };
    let at = html.rfind("</body>").context("the view's page has no </body>")?;
    let block = MARKS.replace("/*MARKS*/{}", &script_json(serde_json::json!(marks)))
        .replace("/*BASE*/\"\"", &script_json(serde_json::json!(base)));
    Ok(format!("{}{block}\n{}", &html[..at], &html[at..]))
}

/// Every view's marks against the base.
fn mark_views(models: &Path, base: &str, views: &[View]) -> Result<Vec<Marks>> {
    git(models, &["rev-parse", "--verify", "--quiet", &format!("{base}^{{commit}}")])
        .with_context(|| format!("--base {base} is not a commit"))?;
    let now = |p: &Path| std::fs::read_to_string(models.join(p)).ok();
    let then = |p: &Path| git_show(models, base, p);
    let marker = Marker::new(&now, &then, scad_files(models)?, base_specs(models, base));
    views.iter()
        .map(|v| {
            let sidecar = now(&v.sidecar).with_context(|| format!("reading {}", v.sidecar.display()))?;
            marker.view_marks(&sidecar, base_sidecar(models, base, &v.sidecar).as_deref())
        })
        .collect()
}

/// Every group's `.scad` files, by their paths from the models directory.
fn scad_files(models: &Path) -> Result<Vec<PathBuf>> {
    let mut files = vec![];
    for group in std::fs::read_dir(models)? {
        let group = group?.path();
        if group.is_dir() {
            files.extend(std::fs::read_dir(&group)?.filter_map(|f| f.ok().map(|f| f.path()))
                .filter(|p| p.extension().is_some_and(|e| e == "scad"))
                .map(|p| p.strip_prefix(models).unwrap_or(&p).to_path_buf()));
        }
    }
    Ok(files)
}

fn git(dir: &Path, args: &[&str]) -> Option<String> {
    let run = Command::new("git").args(args).current_dir(dir).output().ok()?;
    run.status.success().then(|| String::from_utf8_lossy(&run.stdout).into_owned())
}

/// A file at a commit, by its path from the models directory.
fn git_show(models: &Path, rev: &str, path: &Path) -> Option<String> {
    git(models, &["show", &format!("{rev}:./{}", path.to_string_lossy().replace('\\', "/"))])
}

/// The specifications at the base, run together: where its part numbers are listed.
fn base_specs(models: &Path, base: &str) -> String {
    let list = git(models, &["ls-tree", "-r", "--name-only", "--full-tree", base, "specs"]).unwrap_or_default();
    list.lines().filter(|f| f.ends_with(".md")).filter_map(|f| git(models, &["show", &format!("{base}:{f}")])).collect()
}

/// A view's sidecar at the base, or, for a view added since, as it was first committed.
fn base_sidecar(models: &Path, base: &str, path: &Path) -> Option<String> {
    git_show(models, base, path).or_else(|| {
        let path_arg = path.to_string_lossy().replace('\\', "/");
        let added = git(models, &["log", "--diff-filter=A", "--format=%H", &format!("{base}..HEAD"), "--", &path_arg])?;
        git_show(models, added.lines().last()?, path)
    })
}

#[derive(Debug, Clone, Copy, PartialEq)]
enum Mark {
    Same,
    Changed,
    New,
}

impl Mark {
    fn word(self) -> Option<&'static str> {
        match self {
            Mark::Same => None,
            Mark::Changed => Some("changed"),
            Mark::New => Some("new"),
        }
    }
}

/// A file's text, by its path from the models directory, or None where there is no such file.
type Reader<'a> = &'a dyn Fn(&Path) -> Option<String>;

/// Marks parts against the base. A part file is new if the base lacks it, and changed if its code differs,
/// comments, layout and the `config` default aside, or a group library it uses or includes changed. The
/// shared libraries at the top level are only ever added to, so a change to one changes no part.
struct Marker<'a> {
    now: Reader<'a>,
    base: Reader<'a>,
    scads: Vec<PathBuf>,
    /// The base's specifications, which list every part number it had.
    specs: String,
    files: RefCell<HashMap<PathBuf, Mark>>,
}

impl<'a> Marker<'a> {
    fn new(now: Reader<'a>, base: Reader<'a>, scads: Vec<PathBuf>, specs: String) -> Self {
        Marker { now, base, scads, specs, files: RefCell::new(HashMap::new()) }
    }

    /// The view's marked parts. A part without its own file (bought parts, fasteners, cut strakes) is
    /// marked by fileless_mark(): a tube or strake the view draws only since is not new.
    fn view_marks(&self, sidecar: &str, base_sidecar: Option<&str>) -> Result<Marks> {
        let ids: HashSet<String> = sidecar_parts(base_sidecar.unwrap_or("{}"))?.into_iter().map(|(id, _)| id).collect();
        Ok(sidecar_parts(sidecar)?.into_iter()
            .filter_map(|(id, pn)| self.part_mark(&id, &pn, &ids).word().map(|w| (id, w)))
            .collect())
    }

    /// New if all its files are; changed if any is new or changed.
    fn part_mark(&self, id: &str, pn: &str, base_ids: &HashSet<String>) -> Mark {
        let files = pn_files(pn, &self.scads);
        if files.is_empty() {
            return self.fileless_mark(id, pn, base_ids);
        }
        let marks: Vec<Mark> = files.iter().map(|f| self.file_mark(f, &mut HashSet::new())).collect();
        match () {
            _ if marks.iter().all(|&m| m == Mark::New) => Mark::New,
            _ if marks.iter().any(|&m| m != Mark::Same) => Mark::Changed,
            _ => Mark::Same,
        }
    }

    /// Project parts (`#...`) by whether the base listed their numbers: changed if some of a row's are new.
    /// A stock item (a fastener, a bearing) is new where the base's view lacks it, since its catalogue code
    /// says nothing about how many the robot uses.
    fn fileless_mark(&self, id: &str, pn: &str, base_ids: &HashSet<String>) -> Mark {
        let numbers: Vec<&str> = pn.split(',').map(str::trim).filter(|p| p.starts_with('#')).collect();
        let listed = numbers.iter().filter(|p| self.specs.contains(*p)).count();
        match () {
            _ if base_ids.contains(id) => Mark::Same,
            _ if numbers.is_empty() || listed == 0 => Mark::New,
            _ if listed < numbers.len() => Mark::Changed,
            _ => Mark::Same,
        }
    }

    /// `seen` holds the files on the way here, so a cycle of libraries ends.
    fn file_mark(&self, file: &Path, seen: &mut HashSet<PathBuf>) -> Mark {
        if let Some(&m) = self.files.borrow().get(file) {
            return m;
        }
        if !seen.insert(file.to_path_buf()) {
            return Mark::Same;
        }
        let mark = self.compare(file, seen);
        self.files.borrow_mut().insert(file.to_path_buf(), mark);
        mark
    }

    fn compare(&self, file: &Path, seen: &mut HashSet<PathBuf>) -> Mark {
        let Some(now) = (self.now)(file) else { return Mark::Same };
        let Some(then) = (self.base)(file) else { return Mark::New };
        if code(&now) != code(&then) || group_libraries(file, &now).iter().any(|d| self.file_mark(d, seen) != Mark::Same) {
            return Mark::Changed;
        }
        Mark::Same
    }
}

/// Each part's id and part number in a sidecar.
fn sidecar_parts(text: &str) -> Result<Vec<(String, String)>> {
    let json: serde_json::Value = serde_json::from_str(text).context("parsing a sidecar")?;
    let field = |p: &serde_json::Value, k: &str| p[k].as_str().unwrap_or_default().to_string();
    Ok(json["groups"].as_array().into_iter().flatten()
        .flat_map(|g| g["parts"].as_array().into_iter().flatten())
        .map(|p| (field(p, "id"), field(p, "pn")))
        .collect())
}

/// The files a part number names, `<group>/<number>_<name>.scad`: `#410-001` names both halves' files.
fn pn_files(pn: &str, scads: &[PathBuf]) -> Vec<PathBuf> {
    let Some(number) = pn.strip_prefix('#') else { return vec![] };
    let prefix = format!("{number}_");
    scads.iter().filter(|p| p.file_name().and_then(|n| n.to_str()).is_some_and(|n| n.starts_with(&prefix))).cloned().collect()
}

/// The code lines: no comments, indentation or blank lines, and no `config = ...;` line, which only says
/// which parameter set opens.
fn code(text: &str) -> Vec<String> {
    let is_config = |l: &str| l.strip_prefix("config").is_some_and(|r| r.trim_start().starts_with('=') && !r.trim_start().starts_with("=="));
    strip_comments(text).lines().map(str::trim).filter(|l| !l.is_empty() && !is_config(l)).map(str::to_string).collect()
}

/// The text without its `//` and `/* */` comments, strings kept whole.
fn strip_comments(text: &str) -> String {
    let (mut out, mut chars, mut in_string) = (String::new(), text.chars().peekable(), false);
    while let Some(c) = chars.next() {
        let next = chars.peek().copied();
        match (in_string, c, next) {
            (true, '\\', _) => out.extend([Some(c), chars.next()].into_iter().flatten()),
            (_, '"', _) => { in_string = !in_string; out.push(c) }
            (false, '/', Some('/')) => while chars.peek().is_some_and(|&n| n != '\n') { chars.next(); },
            (false, '/', Some('*')) => { chars.next(); skip_block_comment(&mut chars); out.push(' ') }
            _ => out.push(c),
        }
    }
    out
}

fn skip_block_comment(chars: &mut std::iter::Peekable<std::str::Chars>) {
    while let Some(c) = chars.next() {
        if c == '*' && chars.peek() == Some(&'/') {
            chars.next();
            return;
        }
    }
}

/// The group libraries a file uses or includes, by their paths from the models directory: not the shared
/// ones at the top level, and not BOSL2, which is found on the library path.
fn group_libraries(file: &Path, text: &str) -> Vec<PathBuf> {
    let dir = file.parent().unwrap_or(Path::new(""));
    strip_comments(text).lines()
        .filter_map(|l| {
            let l = l.trim();
            let rest = l.strip_prefix("use").or_else(|| l.strip_prefix("include"))?;
            Some(lexical(&dir.join(rest.trim_start().strip_prefix('<')?.split('>').next()?)))
        })
        .filter(|p| p.components().count() > 1)
        .collect()
}

/// The path with its `.` and `..` resolved without the file system.
fn lexical(path: &Path) -> PathBuf {
    let mut out = PathBuf::new();
    for c in path.components() {
        match c {
            Component::ParentDir => { out.pop(); }
            Component::CurDir => {}
            c => out.push(c),
        }
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    fn args(list: &[&str]) -> Result<Args> {
        parse_args(list.iter().map(|s| s.to_string()))
    }

    fn scratch(name: &str) -> PathBuf {
        let dir = std::env::temp_dir().join(format!("tour-test-{name}-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        dir
    }

    fn view(slug: &str) -> View {
        View { slug: slug.into(), sidecar: PathBuf::from(format!("{slug}{SUFFIX}")), title: slug.to_uppercase() }
    }

    #[test]
    fn parses_arguments() {
        assert_eq!(args(&[]).unwrap(), Args { jobs: 4, only: vec![], no_build: false, base: "version-3".into(), models: None });
        let a = args(&["--jobs", "2", "--only", "base", "--only", "robot", "--no-build", "--base", "v2", "--models", "m"]).unwrap();
        let want = Args { jobs: 2, only: vec!["base".into(), "robot".into()], no_build: true, base: "v2".into(), models: Some("m".into()) };
        assert_eq!(a, want);
        assert!(args(&["--base"]).is_err());
        assert!(args(&["--jobs"]).is_err());
        assert!(args(&["--jobs", "0"]).is_err());
        assert!(args(&["--frobnicate"]).is_err());
    }

    #[test]
    fn slugs_come_from_assembly_sidecars_only() {
        assert_eq!(slug_of(Path::new("400-EndArm/endarm_assembly.view.json")).as_deref(), Some("endarm"));
        assert_eq!(slug_of(Path::new("400-EndArm/410-001.view.json")), None);
        assert_eq!(slug_of(Path::new(SUFFIX)), None);
    }

    #[test]
    fn discovers_the_robot_first_then_groups_in_path_order() {
        let m = scratch("discover");
        for (dir, file, title) in [("200-B", "b_assembly.view.json", "Bee"), ("100-A", "a_assembly.view.json", "Ay"), ("100-A", "part.view.json", "x")] {
            std::fs::create_dir_all(m.join(dir)).unwrap();
            std::fs::write(m.join(dir).join(file), format!("{{\"title\": \"{title}\"}}")).unwrap();
        }
        std::fs::write(m.join(ROBOT), "{}").unwrap();
        let views = discover(&m).unwrap();
        let got: Vec<_> = views.iter().map(|v| (v.slug.as_str(), v.title.as_str())).collect();
        assert_eq!(got, [("robot", "robot"), ("a", "Ay"), ("b", "Bee")]);
        assert_eq!(views[1].sidecar, Path::new("100-A").join("a_assembly.view.json"));
        std::fs::remove_dir_all(&m).unwrap();
    }

    #[test]
    fn selects_named_views_or_all() {
        let views = [view("robot"), view("base")];
        assert_eq!(select(&views, &[]).unwrap().len(), 2);
        assert_eq!(select(&views, &["base".into()]).unwrap(), [view("base")]);
        let err = select(&views, &["nope".into()]).unwrap_err().to_string();
        assert!(err.contains("robot, base"), "{err}");
    }

    #[test]
    fn builds_nothing_with_no_build() {
        let views = [view("robot"), view("base")];
        let mut a = args(&["--only", "base"]).unwrap();
        assert_eq!(to_build(&a, &views).unwrap(), [view("base")]);
        a.no_build = true;
        assert!(to_build(&a, &views).unwrap().is_empty());
    }

    #[test]
    fn index_lists_the_views_and_cannot_close_its_script() {
        let mut v = view("base");
        v.title = "Base </script> stack".into();
        let marks = [Marks::new(), Marks::from([("a".to_string(), "new"), ("b".to_string(), "changed")])];
        let html = index_html(&[view("robot"), v], &marks);
        assert!(html.contains(r#"{"marked":0,"slug":"robot","title":"ROBOT"}"#), "{html}");
        assert!(html.contains(r#""marked":2"#));
        assert!(html.contains(r#"Base <\/script> stack"#));
        assert!(!html.contains("/*VIEWS*/"));
    }

    #[test]
    fn marks_a_page_once_however_often_it_runs() {
        let page = "<html><body><div id=\"parts\"></div></body></html>";
        let marks = Marks::from([("hub".to_string(), "changed")]);
        let once = mark_page(page, &marks, "version-3").unwrap();
        assert!(once.contains(r#"const MARKS = {"hub":"changed"}, BASE = "version-3";"#), "{once}");
        assert!(once.ends_with("<!--/tour-marks-->\n</body></html>"));
        let again = mark_page(&mark_page(&once, &Marks::new(), "x").unwrap(), &marks, "version-3").unwrap();
        assert_eq!(again, once);
        assert!(mark_page("<html></html>", &marks, "b").is_err());
        assert!(MARKS.starts_with(MARKS_OPEN) && MARKS.ends_with(MARKS_CLOSE));
        let escaped = mark_page(page, &Marks::new(), "</script>").unwrap();
        assert!(escaped.contains(r#"BASE = "<\/script>""#));
    }

    #[test]
    fn writes_marks_into_built_views_only() {
        let out = scratch("write-marks");
        std::fs::create_dir_all(out.join("base")).unwrap();
        std::fs::write(out.join("base/index.html"), "<body></body>").unwrap();
        let marks = [Marks::from([("a".to_string(), "new")]), Marks::new()];
        write_marks(&out, &[view("base"), view("robot")], &marks, "v").unwrap();
        assert!(std::fs::read_to_string(out.join("base/index.html")).unwrap().contains(r#"{"a":"new"}"#));
        assert!(!out.join("robot").exists());
        std::fs::remove_dir_all(&out).unwrap();
    }

    #[test]
    fn code_ignores_comments_layout_and_the_config_default() {
        let a = "// Parameter set: previous\nconfig = \"previous\"; // [previous, revised]\nx = 1; /* a\n b */ y = \"//\";\n";
        let b = "// Parameter set: revised\r\nconfig = \"revised\"; // [revised, previous]\r\n\r\n   x = 1;   y = \"//\";\r\n";
        assert_eq!(code(a), ["x = 1;   y = \"//\";"]);
        assert_eq!(code(b), ["x = 1;   y = \"//\";"]);
        assert_eq!(code("config == 1 ? a : b;\nconfig_b = 2;"), ["config == 1 ? a : b;", "config_b = 2;"]);
        assert_eq!(strip_comments("s = \"a\\\"//b\"; // c"), "s = \"a\\\"//b\"; ");
    }

    #[test]
    fn finds_group_libraries_only() {
        let text = "include <BOSL2/std.scad>\nuse <../print_fit.scad>\nuse <belt_director.scad>\ninclude <../400-EndArm/x.scad>\n// use <gone.scad>\nuser = 1;";
        let got = group_libraries(Path::new("200-ArmBody/210-004_A.scad"), text);
        let want: Vec<PathBuf> = ["200-ArmBody/BOSL2/std.scad", "200-ArmBody/belt_director.scad", "400-EndArm/x.scad"].iter().map(PathBuf::from).collect();
        assert_eq!(got, want);
    }

    #[test]
    fn part_numbers_name_their_files() {
        let scads: Vec<PathBuf> = ["400-EndArm/410-001_Half.scad", "400-EndArm/410-001_Half_B.scad", "400-EndArm/410-0011_X.scad"].iter().map(PathBuf::from).collect();
        assert_eq!(pn_files("#410-001", &scads).len(), 2);
        assert!(pn_files("C-504", &scads).is_empty());
        assert!(pn_files("#999-001", &scads).is_empty());
    }

    /// A marker over two sets of files, as they stand and at the base.
    fn marker_over<'a>(now: &'a dyn Fn(&Path) -> Option<String>, then: &'a dyn Fn(&Path) -> Option<String>, scads: &[&str]) -> Marker<'a> {
        Marker::new(now, then, scads.iter().map(PathBuf::from).collect(), "| #300-003 | strake | #300-006 |".into())
    }

    fn files(list: &[(&str, &str)]) -> HashMap<PathBuf, String> {
        list.iter().map(|(p, t)| (PathBuf::from(p), t.to_string())).collect()
    }

    #[test]
    fn marks_part_files_new_changed_or_the_same() {
        let now = files(&[
            ("g/1-1_Same.scad", "// new words\nx = 1;"), ("g/1-2_Edit.scad", "x = 2;"), ("g/1-3_New.scad", "x = 3;"),
            ("g/1-4_Lib.scad", "use <lib.scad>\nx = 4;"), ("g/lib.scad", "module m() cube(2);"),
            ("g/1-5_Top.scad", "use <../top.scad>\nx = 5;"), ("top.scad", "a = 2;"),
            ("g/1-6_Loop.scad", "use <1-6_Loop.scad>\nx = 6;"), ("g/1-7_Half.scad", "x = 7;"), ("g/1-7_Half_B.scad", "x = 7;"),
        ]);
        let mut then = now.clone();
        then.insert("g/1-1_Same.scad".into(), "x = 1; // old words".into());
        then.insert("g/1-2_Edit.scad".into(), "x = 1;".into());
        then.remove(Path::new("g/1-3_New.scad"));
        then.insert("g/lib.scad".into(), "module m() cube(1);".into());
        then.insert("top.scad".into(), "a = 1;".into());
        then.remove(Path::new("g/1-7_Half_B.scad"));
        let (n, t) = (|p: &Path| now.get(p).cloned(), |p: &Path| then.get(p).cloned());
        let scads: Vec<&str> = now.keys().filter_map(|p| p.to_str()).filter(|p| p.starts_with("g/")).collect();
        let m = marker_over(&n, &t, &scads);
        let mark = |pn: &str| m.part_mark("id", pn, &HashSet::new());
        let got: Vec<Mark> = ["#1-1", "#1-2", "#1-3", "#1-4", "#1-5", "#1-6", "#1-7"].iter().map(|pn| mark(pn)).collect();
        use Mark::*;
        assert_eq!(got, [Same, Changed, New, Changed, Same, Same, Changed]);
    }

    #[test]
    fn marks_parts_without_files_by_the_base_sidecar() {
        let none = |_: &Path| -> Option<String> { None };
        let (n, t) = (none, none);
        let m = marker_over(&n, &t, &[]);
        let now = r##"{"groups": [{"name": "A", "parts": [{"id": "brg", "pn": "6807"}, {"id": "bolts"}, {"id": "tube", "pn": "C-504"},
            {"id": "strakes", "pn": "#300-003, #300-006"}, {"id": "rods", "pn": "#300-003, #410-006"}]}]}"##;
        let then = r#"{"groups": [{"name": "A", "parts": [{"id": "brg", "pn": "6807"}, {"id": "tube"}]}]}"#;
        let marks = |list: &[(&str, &'static str)]| list.iter().map(|&(id, m)| (id.to_string(), m)).collect::<Marks>();
        assert_eq!(m.view_marks(now, Some(then)).unwrap(), marks(&[("bolts", "new"), ("rods", "changed")]));
        let all = marks(&[("brg", "new"), ("bolts", "new"), ("tube", "new"), ("rods", "changed")]);
        assert_eq!(m.view_marks(now, None).unwrap(), all);
        let only_new = r##"{"groups": [{"name": "A", "parts": [{"id": "r", "pn": "#999-001"}]}]}"##;
        assert_eq!(m.view_marks(only_new, None).unwrap(), marks(&[("r", "new")]));
        assert!(m.view_marks("not json", None).is_err());
    }

    #[test]
    fn marking_rejects_a_base_that_is_not_a_commit() {
        let err = mark_views(&std::env::temp_dir(), "tour-test-no-such-ref", &[]).unwrap_err().to_string();
        assert!(err.contains("--base tour-test-no-such-ref is not a commit"), "{err}");
    }

    #[test]
    fn resolves_paths_lexically() {
        assert_eq!(lexical(Path::new("g/./a/../../top.scad")), PathBuf::from("top.scad"));
    }

    #[test]
    fn a_failing_view_fails_the_run_and_names_it() {
        let m = scratch("fail");
        std::env::set_var("SCADMESH", "tour-test-no-such-binary");
        let out = m.join("out");
        let err = build_views(vec![view("base")], 2, &|v| build_view(&m, &out, v, &[])).unwrap_err().to_string();
        assert!(err.contains("base: running tour-test-no-such-binary"), "{err}");
        std::fs::remove_dir_all(&m).unwrap();
    }

    #[test]
    fn views_build_at_the_same_time() {
        // Each build waits until both are running; built one at a time, the first times out.
        use std::sync::atomic::{AtomicUsize, Ordering};
        let running = AtomicUsize::new(0);
        let build = |_: &View| -> Result<()> {
            running.fetch_add(1, Ordering::SeqCst);
            let deadline = Instant::now() + std::time::Duration::from_secs(2);
            while running.load(Ordering::SeqCst) < 2 {
                if Instant::now() > deadline {
                    bail!("the other build never started");
                }
                std::thread::sleep(std::time::Duration::from_millis(5));
            }
            Ok(())
        };
        build_views(vec![view("a"), view("b")], 2, &build).unwrap();
    }

    #[test]
    fn reads_the_echoed_parts() {
        let echo = "ECHO: \"x\"\nECHO: parts = [\"base-plate\", \"l2_tube\"]\nECHO: l1 = 2\n";
        assert_eq!(echoed_parts(echo).unwrap(), ["base-plate", "l2_tube"]);
        assert!(echoed_parts("ECHO: l1 = 2").is_err());
    }

    fn sidecar(title: &str, groups: &[(&str, &[&str])]) -> serde_json::Value {
        let groups: Vec<_> = groups.iter().map(|(name, ids)| serde_json::json!({
            "name": name, "role": "r", "parts": ids.iter().map(|id| serde_json::json!({"id": id, "name": id.to_uppercase(), "color": "#000"})).collect::<Vec<_>>()})).collect();
        serde_json::json!({"scad": "a.scad", "title": title, "groups": groups})
    }

    fn ids_by_group(v: &serde_json::Value) -> Vec<(String, Vec<String>)> {
        v["groups"].as_array().unwrap().iter().map(|g| (g["name"].as_str().unwrap().to_string(),
            g["parts"].as_array().unwrap().iter().map(|p| p["id"].as_str().unwrap().to_string()).collect())).collect()
    }

    #[test]
    fn composes_the_robot_from_its_views_in_drawing_order() {
        let robot = sidecar("Robot", &[("Stock", &["l2_tube", "tool-body"])]);
        let subs = BTreeMap::from([
            ("base".to_string(), sidecar("Base", &[("Frame", &["plate", "unused"]), ("Drive", &["motor"])])),
            ("diff".to_string(), sidecar("Diff", &[("Body", &["730-001"])])),
            ("tool".to_string(), sidecar("Tool", &[("Roll", &["servo"])]))]);
        let parts: Vec<String> = ["diff-730-001", "base-plate", "base-motor", "tool-body", "l2_tube"].map(String::from).to_vec();
        let got = compose(&robot, &parts, &subs).unwrap();
        let want = [("Diff · Body", vec!["diff-730-001"]), ("Base · Frame", vec!["base-plate"]), ("Base · Drive", vec!["base-motor"]),
                    ("Stock", vec!["l2_tube", "tool-body"])];
        assert_eq!(ids_by_group(&got), want.map(|(g, ids)| (g.to_string(), ids.into_iter().map(String::from).collect())));
        assert_eq!(got["groups"][1]["parts"][0]["name"], "PLATE");
        assert_eq!(got["groups"][1]["role"], "r");
        assert_eq!(got["title"], "Robot");
    }

    #[test]
    fn composing_names_every_part_drawn_and_draws_every_part_named() {
        let robot = sidecar("Robot", &[("Stock", &["l2_tube"])]);
        let subs = BTreeMap::from([("base".to_string(), sidecar("Base", &[("Frame", &["plate"])]))]);
        let parts = |ids: &[&str]| ids.iter().map(|s| s.to_string()).collect::<Vec<_>>();
        let err = compose(&robot, &parts(&["l2_tube", "base-plate", "base-ghost", "belt"]), &subs).unwrap_err().to_string();
        assert!(err.contains("no view names base-ghost, belt"), "{err}");
        let err = compose(&robot, &parts(&["base-plate"]), &subs).unwrap_err().to_string();
        assert!(err.contains("names l2_tube, which"), "{err}");
    }

    #[test]
    fn a_failing_item_is_named_by_its_label() {
        let err = in_parallel(vec![1, 2, 3], 2, "part", &|n| format!("p{n}"), &|n| if *n == 2 { bail!("broke") } else { Ok(()) })
            .unwrap_err().to_string();
        assert!(err.starts_with("1 part(s) failed:\np2: broke"), "{err}");
    }

    #[test]
    fn tail_keeps_the_last_lines() {
        assert_eq!(tail("a\nb\nc", 2), "b\nc");
        assert_eq!(tail("a", 5), "a");
    }
}
