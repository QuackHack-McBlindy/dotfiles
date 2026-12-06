use std::process::{Command, Stdio};
use std::sync::atomic::{AtomicBool, Ordering};

use hyprland::keyword::{Keyword, OptionValue};
use hyprland::Result; // top-level Result alias in hyprland 0.4.0-beta.3

static RUNNING: AtomicBool = AtomicBool::new(false);

fn start_zoomer() {
    if RUNNING.swap(true, Ordering::SeqCst) {
        return;
    }
    Command::new("hypr_zoomer")
        .stdout(Stdio::null())
        .stderr(Stdio::null())
        .spawn()
        .expect("failed to start hypr_zoomer");
}

fn stop_zoomer() {
    if !RUNNING.swap(false, Ordering::SeqCst) {
        return;
    }
    let _ = Command::new("pkill").arg("hypr_zoomer").status();
}

fn toggle() {
    if RUNNING.load(Ordering::SeqCst) {
        stop_zoomer();
    } else {
        start_zoomer();
    }
}

fn zoom(delta: f32) -> Result<()> {            // <-- Result<()>, not HResult<()>
    let current = match Keyword::get("cursor:zoom_factor")?.value {
        OptionValue::Float(f) => f as f32,
        _ => 1.0,
    };

    let new_zoom = (current + delta).clamp(1.0, 10.0);
    Keyword::set("cursor:zoom_factor", new_zoom)?;
    Ok(())
}

fn follow_focus(enable: bool) {
    let cfg_dir = dirs::config_dir().unwrap().join("hypr_zoomer");
    let cfg_path = cfg_dir.join("config.toml");
    let _ = std::fs::create_dir_all(&cfg_dir);
    let mut cfg = std::fs::read_to_string(&cfg_path).unwrap_or_default();

    if enable {
        cfg = cfg.replace(
            "auto_track_active_window = false",
            "auto_track_active_window = true",
        );
    } else {
        cfg = cfg.replace(
            "auto_track_active_window = true",
            "auto_track_active_window = false",
        );
    }
    let _ = std::fs::write(&cfg_path, cfg);
}

fn main() -> Result<()> {                       // <-- Result<()>, not HResult<()>
    let args: Vec<String> = std::env::args().collect();
    match args.get(1).map(String::as_str) {
        Some("toggle") => toggle(),
        Some("start") => start_zoomer(),
        Some("stop") => stop_zoomer(),
        Some("zoom-in") => zoom(0.5)?,
        Some("zoom-out") => zoom(-0.5)?,
        Some("reset") => Keyword::set("cursor:zoom_factor", 1.0)?,
        Some("follow-focus-on") => follow_focus(true),
        Some("follow-focus-off") => follow_focus(false),
        _ => eprintln!(
            "usage: magctl {{toggle|start|stop|zoom-in|zoom-out|reset|follow-focus-on|follow-focus-off}}"
        ),
    }
    Ok(())
}
