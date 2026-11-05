#!/bin/bash
//! 2>/dev/null; command -v rust-script >/dev/null 2>&1 || { echo "Error: Install rust-script with: cargo install rust-script" >&2; exit 1; }; exec rust-script "$0" "$@"
//! Build the assembly tour: every assembly's section view, and one page that steps through them.
//!
//! ```text
//! ./tour.rs [--jobs N] [--only SLUG]... [--models DIR]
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
//! ```cargo
//! [dependencies]
//! anyhow = "1"
//! serde_json = "1"
//! ```

use anyhow::{bail, Context, Result};
use std::path::{Path, PathBuf};
use std::process::Command;
use std::sync::Mutex;
use std::time::Instant;

const SUFFIX: &str = "_assembly.view.json";
const ROBOT: &str = "robot_assembly.view.json";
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
  VIEWS.forEach((v, i) => pick.add(new Option(`${i + 1}. ${v.title}`, v.slug)));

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
    models: Option<PathBuf>,
}

fn main() -> Result<()> {
    let args = parse_args(std::env::args().skip(1))?;
    let models = models_dir(&args)?;
    let views = discover(&models)?;
    let out = models.join("out").join("tour");
    build_views(select(&views, &args.only)?, args.jobs, &|v| build_view(&models, &out, v))?;
    write_index(&out, &views)?;
    println!("tour: {} views in {}", views.len(), out.display());
    Ok(())
}

fn parse_args(mut it: impl Iterator<Item = String>) -> Result<Args> {
    let mut args = Args { jobs: 4, only: vec![], models: None };
    while let Some(a) = it.next() {
        let mut value = || it.next().with_context(|| format!("{a} needs a value"));
        match a.as_str() {
            "--jobs" => args.jobs = value()?.parse().context("--jobs takes a number")?,
            "--only" => args.only.push(value()?),
            "--models" => args.models = Some(PathBuf::from(value()?)),
            _ => bail!("unknown argument {a}; usage: tour.rs [--jobs N] [--only SLUG]... [--models DIR]"),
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
    let queue = Mutex::new(views.into_iter().rev().collect::<Vec<_>>());
    let failures = Mutex::new(vec![]);
    std::thread::scope(|s| {
        for _ in 0..jobs {
            s.spawn(|| {
                // Pop in its own statement: in a `while let`, the lock would be held through the build.
                loop {
                    let Some(view) = queue.lock().unwrap().pop() else { break };
                    if let Err(e) = build(&view) {
                        failures.lock().unwrap().push(format!("{}: {e:#}", view.slug));
                    }
                }
            });
        }
    });
    let failures = failures.into_inner().unwrap();
    if !failures.is_empty() {
        bail!("{} view(s) failed:\n{}", failures.len(), failures.join("\n"));
    }
    Ok(())
}

fn build_view(models: &Path, out: &Path, view: &View) -> Result<()> {
    let dir = out.join(&view.slug);
    if dir.exists() {
        std::fs::remove_dir_all(&dir).with_context(|| format!("clearing {}", dir.display()))?;
    }
    let started = Instant::now();
    let scadmesh = std::env::var_os("SCADMESH").unwrap_or_else(|| "scadmesh".into());
    let run = Command::new(&scadmesh).arg("view").arg(&view.sidecar).arg("--out").arg(&dir).current_dir(models).output()
        .with_context(|| format!("running {}", scadmesh.to_string_lossy()))?;
    if !run.status.success() {
        bail!("scadmesh view failed:\n{}", tail(&String::from_utf8_lossy(&run.stderr), 12));
    }
    println!("built {} ({:.0} s)", view.slug, started.elapsed().as_secs_f64());
    Ok(())
}

fn tail(text: &str, lines: usize) -> String {
    let all: Vec<&str> = text.lines().collect();
    all[all.len().saturating_sub(lines)..].join("\n")
}

fn write_index(out: &Path, views: &[View]) -> Result<()> {
    std::fs::create_dir_all(out)?;
    std::fs::write(out.join("index.html"), index_html(views)).context("writing the tour's index.html")
}

/// The tour page, with the views' slugs and titles in its script.
fn index_html(views: &[View]) -> String {
    let list: Vec<_> = views.iter().map(|v| serde_json::json!({"slug": v.slug, "title": v.title})).collect();
    let json = serde_json::to_string(&list).expect("a list of strings serialises").replace("</", "<\\/");
    TEMPLATE.replace("/*VIEWS*/[]", &json)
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
        assert_eq!(args(&[]).unwrap(), Args { jobs: 4, only: vec![], models: None });
        let a = args(&["--jobs", "2", "--only", "base", "--only", "robot", "--models", "m"]).unwrap();
        assert_eq!(a, Args { jobs: 2, only: vec!["base".into(), "robot".into()], models: Some("m".into()) });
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
    fn index_lists_the_views_and_cannot_close_its_script() {
        let mut v = view("base");
        v.title = "Base </script> stack".into();
        let html = index_html(&[view("robot"), v]);
        assert!(html.contains(r#"{"slug":"robot","title":"ROBOT"}"#));
        assert!(html.contains(r#"Base <\/script> stack"#));
        assert!(!html.contains("/*VIEWS*/"));
    }

    #[test]
    fn a_failing_view_fails_the_run_and_names_it() {
        let m = scratch("fail");
        std::env::set_var("SCADMESH", "tour-test-no-such-binary");
        let out = m.join("out");
        let err = build_views(vec![view("base")], 2, &|v| build_view(&m, &out, v)).unwrap_err().to_string();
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
    fn tail_keeps_the_last_lines() {
        assert_eq!(tail("a\nb\nc", 2), "b\nc");
        assert_eq!(tail("a", 5), "a");
    }
}
