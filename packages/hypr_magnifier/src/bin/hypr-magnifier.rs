use anyhow::{bail, Context, Result};
use std::process::Command;

const MIN: f64 = 1.0;
const MAX: f64 = 10.0;
const STEP: f64 = 0.5;

fn get_current() -> Result<f64> {
    let out = Command::new("hyprctl")
        .args(["getoption", "cursor:zoom_factor"])
        .output()
        .context("run hyprctl getoption")?;
    if !out.status.success() {
        bail!(
            "hyprctl getoption failed: {}",
            String::from_utf8_lossy(&out.stderr).trim()
        );
    }
    let text = String::from_utf8_lossy(&out.stdout);
    for line in text.lines() {
        let line = line.trim();
        if let Some(rest) = line.strip_prefix("float:") {
            if let Ok(v) = rest.trim().parse::<f64>() {
                return Ok(v);
            }
        }
        if let Some(rest) = line.strip_prefix("int:") {
            if let Ok(v) = rest.trim().parse::<f64>() {
                return Ok(v);
            }
        }
    }
    bail!("could not parse zoom_factor from: {text}");
}

fn set_zoom(z: f64) -> Result<()> {
    let z = z.clamp(MIN, MAX);
    let out = Command::new("hyprctl")
        .args([
            "eval",
            &format!("hl.config({{ cursor = {{ zoom_factor = {z} }} }})"),
        ])
        .output()
        .context("run hyprctl eval")?;
    if !out.status.success() {
        bail!(
            "hyprctl eval failed: {}",
            String::from_utf8_lossy(&out.stderr).trim()
        );
    }
    println!("zoom = {z}");
    Ok(())
}

fn main() -> Result<()> {
    let args: Vec<String> = std::env::args().skip(1).collect();
    if args.is_empty() {
        bail!("usage: hypr-magnifier <zoom-in|zoom-out|reset|status|set-zoom N>");
    }
    match args[0].as_str() {
        "zoom-in" => {
            let cur = get_current()?;
            set_zoom(cur + STEP)?;
        }
        "zoom-out" => {
            let cur = get_current()?;
            set_zoom(cur - STEP)?;
        }
        "reset" => set_zoom(1.0)?,
        "status" => println!("{}", get_current()?),
        "set-zoom" => {
            let v: f64 = args
                .get(1)
                .context("set-zoom needs a number")?
                .parse()
                .context("not a number")?;
            set_zoom(v)?;
        }
        other => bail!("unknown command: {other}"),
    }
    Ok(())
}
