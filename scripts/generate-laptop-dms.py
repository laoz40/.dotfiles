"""Generate laptop DMS settings from the shared layout."""
import json
import os
from copy import deepcopy
from pathlib import Path
from tempfile import NamedTemporaryFile

root = Path(__file__).resolve().parent.parent
shared = json.loads((root / "dms/.config/dms/settings.json").read_text())
template = json.loads((root / "scripts/dms-laptop-profile.json").read_text())
laptop = root / "laptop/.config/dms"


def write_config(path, config):
    path.parent.mkdir(parents=True, exist_ok=True)
    content = json.dumps(config, ensure_ascii=False, indent=2) + "\n"
    if path.is_file() and path.read_text() == content:
        return
    with NamedTemporaryFile(mode="w", dir=path.parent, delete=False) as staging:
        staging.write(content)
    Path(staging.name).replace(path)


widgets = deepcopy(shared["controlCenterWidgets"])
if not any(widget["id"] == "bluetooth" for widget in widgets):
    tailscale = next(
        (widget for widget in widgets if widget["id"] == "builtin_tailscale"), None
    )
    bluetooth = {"id": "bluetooth", "enabled": True, "w": 2, "h": 1}
    if tailscale and tailscale["w"] > bluetooth["w"]:
        bluetooth.update(h=tailscale["h"], col=tailscale["col"], row=tailscale["row"])
        tailscale["w"] -= bluetooth["w"]
        tailscale["col"] += bluetooth["w"]
    else:
        next_row = max((widget["row"] + widget["h"] for widget in widgets), default=0)
        bluetooth.update(col=0, row=next_row)
    widgets.append(bluetooth)
write_config(laptop / "config.d/control-center.json", {"controlCenterWidgets": widgets})

minimal_id = "profile_1797843600840_8cqeism"
profiles = {}
for name, profile_id in (("Minimal", minimal_id), ("Rounded", "rounded"), ("Sharp", "sharp")):
    profile = deepcopy(template)
    profile["name"] = name
    settings = profile["settings"]
    settings["radiusStrength"] = 12 if name == "Rounded" else 0
    settings["blurBorderEnabled"] = name != "Minimal"
    settings["barConfigs"] = deepcopy(shared["barConfigs"])
    for bar in settings["barConfigs"]:
        bar["rightWidgets"] = [
            widget for widget in bar["rightWidgets"]
            if widget["id"] != "battery"
            and not (widget["id"] == "sysmon" and any(
                metric["device"].startswith("gpu:") for metric in widget.get("metrics", [])
            ))
        ]
        bar["rightWidgets"].append({"id": "battery", "enabled": True})
        bar["batteryColorMode"] = "primary"
        if bar["id"] == "bar-sharp-profile":
            bar.update(
                name="Rounded" if name == "Rounded" else "Sharp",
                barInsetPadding=0,
                bottomGap=0,
                transparency=1 if name == "Minimal" else 0.9,
                squareCorners=name != "Rounded",
                noBackground=name == "Minimal",
                widgetOutlineEnabled=False,
                popupGapsAuto=False,
                popupGapsManual=0,
            )
    profiles[name.lower()] = settings
    write_config(laptop / "profiles" / profile_id / "profile.json", profile)

cache = Path(os.environ.get("XDG_CACHE_HOME", Path.home() / ".cache"))
selection = cache / "hyprland-profile"
active = selection.read_text().strip() if selection.is_file() else "minimal"
active = "rounded" if active == "main" else active
write_config(laptop / "config.d/minimal.json", profiles.get(active, profiles["minimal"]))
