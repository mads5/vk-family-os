#!/usr/bin/env python3
"""Sovereign Home capability registry CLI (M3). No arbitrary shell launches."""

from __future__ import annotations

import argparse
import json
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path
from typing import Any

SYSTEM_DIR = Path("/etc/sovereign-home/capabilities")
USER_DIR = Path.home() / ".config" / "sovereign-home" / "capabilities"
DESKTOP_ID_RE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._-]*\.desktop$")
SAFE_BIN_PREFIX = "/run/current-system/sw/bin/"


def die(msg: str, code: int = 1) -> None:
    print(f"error: {msg}", file=sys.stderr)
    raise SystemExit(code)


def load_json(path: Path) -> dict[str, Any]:
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        die(f"invalid manifest {path}: {exc}")
    if not isinstance(data, dict):
        die(f"manifest must be an object: {path}")
    return data


def validate_manifest(data: dict[str, Any], *, for_register: bool = False) -> None:
    required = [
        "id",
        "name",
        "provider",
        "integrationLevel",
        "launch",
        "availability",
        "dataOwner",
        "lifecycle",
    ]
    for key in required:
        if key not in data:
            die(f"missing field '{key}'")
    if not isinstance(data["id"], str) or not re.match(r"^[a-z][a-z0-9-]*$", data["id"]):
        die("id must match ^[a-z][a-z0-9-]*$")
    if data["integrationLevel"] != 0:
        die("M3 only allows integrationLevel 0")
    for section in ("launch", "availability"):
        validate_action(data[section], field=section)
    if for_register and data.get("lifecycle") == "system":
        die("user register cannot claim lifecycle=system")


def validate_action(action: Any, *, field: str) -> None:
    if not isinstance(action, dict) or "kind" not in action:
        die(f"{field}.kind required")
    kind = action["kind"]
    if kind == "desktop":
        desk = action.get("desktopId")
        if not isinstance(desk, str) or not DESKTOP_ID_RE.match(desk):
            die(f"{field}.desktopId invalid")
    elif kind == "exec":
        argv = action.get("argv")
        if not isinstance(argv, list) or not argv or not all(isinstance(a, str) for a in argv):
            die(f"{field}.argv must be non-empty string list")
        if not argv[0].startswith(SAFE_BIN_PREFIX):
            die(f"{field}.argv[0] must start with {SAFE_BIN_PREFIX}")
        for a in argv:
            if any(c in a for c in ("|", "&", ";", "$", "`", "\n", "\r")):
                die(f"{field}.argv contains forbidden characters")
            if a in ("sh", "bash", "zsh") or a.endswith("/sh") or a.endswith("/bash"):
                die(f"{field}: shell interpreters are not allowed")
    else:
        die(f"{field}.kind must be desktop|exec")


def iter_manifest_paths() -> list[Path]:
    paths: list[Path] = []
    if SYSTEM_DIR.is_dir():
        paths.extend(sorted(SYSTEM_DIR.glob("*.json")))
    if USER_DIR.is_dir():
        paths.extend(sorted(USER_DIR.glob("*.json")))
    return paths


def load_all() -> dict[str, tuple[dict[str, Any], Path, str]]:
    """id -> (data, path, origin system|user). User overrides system on same id."""
    caps: dict[str, tuple[dict[str, Any], Path, str]] = {}
    if SYSTEM_DIR.is_dir():
        for path in sorted(SYSTEM_DIR.glob("*.json")):
            data = load_json(path)
            validate_manifest(data)
            caps[data["id"]] = (data, path, "system")
    if USER_DIR.is_dir():
        for path in sorted(USER_DIR.glob("*.json")):
            data = load_json(path)
            validate_manifest(data)
            caps[data["id"]] = (data, path, "user")
    return caps


def find_desktop(desktop_id: str) -> Path | None:
    search = [
        Path("/run/current-system/sw/share/applications"),
        Path.home() / ".local/share/applications",
        Path("/usr/share/applications"),
    ]
    xdg = os.environ.get("XDG_DATA_DIRS", "")
    for part in xdg.split(":"):
        if part:
            search.append(Path(part) / "applications")
    for root in search:
        candidate = root / desktop_id
        if candidate.is_file():
            return candidate
    return None


def availability(data: dict[str, Any]) -> tuple[str, str]:
    action = data["availability"]
    if action["kind"] == "desktop":
        path = find_desktop(action["desktopId"])
        if path:
            return "available", str(path)
        return "unavailable", f"desktop not found: {action['desktopId']}"
    argv0 = action["argv"][0]
    if Path(argv0).is_file() and os.access(argv0, os.X_OK):
        return "available", argv0
    return "unavailable", f"exec not found: {argv0}"


def cmd_list(_: argparse.Namespace) -> None:
    caps = load_all()
    if not caps:
        print("(no capabilities registered)")
        return
    for cap_id, (data, _path, origin) in sorted(caps.items()):
        state, _detail = availability(data)
        print(f"{cap_id}\t{data['name']}\t{state}\t{origin}\tlevel={data['integrationLevel']}")


def cmd_show(args: argparse.Namespace) -> None:
    caps = load_all()
    if args.id not in caps:
        die(f"unknown capability: {args.id}")
    data, path, origin = caps[args.id]
    state, detail = availability(data)
    out = dict(data)
    out["_origin"] = origin
    out["_path"] = str(path)
    out["_status"] = state
    out["_statusDetail"] = detail
    print(json.dumps(out, indent=2, sort_keys=True))


def cmd_status(args: argparse.Namespace) -> None:
    caps = load_all()
    ids = sorted(caps) if args.id is None else [args.id]
    for cap_id in ids:
        if cap_id not in caps:
            die(f"unknown capability: {cap_id}")
        data, _path, origin = caps[cap_id]
        state, detail = availability(data)
        print(f"{cap_id}\t{state}\t{origin}\t{detail}")


def cmd_launch(args: argparse.Namespace) -> None:
    caps = load_all()
    if args.id not in caps:
        die(f"unknown capability: {args.id}")
    data, _path, _origin = caps[args.id]
    state, detail = availability(data)
    if state != "available":
        die(f"cannot launch {args.id}: {detail}")
    action = data["launch"]
    if action["kind"] == "desktop":
        desk = action["desktopId"]
        desktop_path = find_desktop(desk)
        if desktop_path is None:
            die(f"desktop missing: {desk}")
        if args.dry_run:
            print(f"DRY_RUN\tgtk-launch\t{desk}")
            return
        # gtk-launch looks up by id; fall back to gio
        if shutil.which("gtk-launch"):
            subprocess.Popen(["gtk-launch", desk], start_new_session=True)
        elif shutil.which("gio"):
            subprocess.Popen(["gio", "launch", str(desktop_path)], start_new_session=True)
        else:
            die("neither gtk-launch nor gio available")
        print(f"launched\t{args.id}\tdesktop\t{desk}")
        return
    argv = list(action["argv"])
    if args.dry_run:
        print("DRY_RUN\t" + "\t".join(argv))
        return
    subprocess.Popen(argv, start_new_session=True)
    print(f"launched\t{args.id}\texec\t{argv[0]}")


def cmd_register(args: argparse.Namespace) -> None:
    src = Path(args.file)
    if not src.is_file():
        die(f"file not found: {src}")
    data = load_json(src)
    validate_manifest(data, for_register=True)
    if data.get("lifecycle") not in ("user", "optional"):
        data["lifecycle"] = "user"
    USER_DIR.mkdir(parents=True, exist_ok=True)
    dest = USER_DIR / f"{data['id']}.json"
    dest.write_text(json.dumps(data, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(f"registered\t{data['id']}\t{dest}")


def cmd_unregister(args: argparse.Namespace) -> None:
    caps = load_all()
    if args.id not in caps:
        die(f"unknown capability: {args.id}")
    _data, path, origin = caps[args.id]
    if origin != "user":
        die(f"cannot unregister system capability: {args.id}")
    path.unlink()
    print(f"unregistered\t{args.id}")


def build_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(prog="sovereign-cap", description="Sovereign Home capability registry")
    sub = p.add_subparsers(dest="cmd", required=True)

    sub.add_parser("list", help="List capabilities").set_defaults(func=cmd_list)

    show = sub.add_parser("show", help="Show one capability JSON")
    show.add_argument("id")
    show.set_defaults(func=cmd_show)

    status = sub.add_parser("status", help="Availability status")
    status.add_argument("id", nargs="?", default=None)
    status.set_defaults(func=cmd_status)

    launch = sub.add_parser("launch", help="Launch a capability")
    launch.add_argument("id")
    launch.add_argument("--dry-run", action="store_true")
    launch.set_defaults(func=cmd_launch)

    reg = sub.add_parser("register", help="Register user capability from JSON file")
    reg.add_argument("file")
    reg.set_defaults(func=cmd_register)

    unreg = sub.add_parser("unregister", help="Unregister user capability")
    unreg.add_argument("id")
    unreg.set_defaults(func=cmd_unregister)

    return p


def main() -> None:
    parser = build_parser()
    args = parser.parse_args()
    args.func(args)


if __name__ == "__main__":
    main()
