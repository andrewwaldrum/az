"""Source discovery for the Python import commands."""

import os
from pathlib import Path
from typing import Iterator

SKIP = {".git", ".venv", "venv", "__pycache__", "node_modules", "target", ".tox"}


def python_files(directory: Path = Path(".")) -> Iterator[Path]:
    for root, dirs, files in os.walk(directory):
        dirs[:] = sorted(set(dirs) - SKIP)
        for name in sorted(files):
            if name.endswith(".py"):
                yield Path(root, name)


def module_path(path: Path) -> Path:
    if path.is_dir():
        return path
    if path.name == "__init__.py":
        return path.parent
    return path.with_suffix("")


def import_root(module: Path) -> Path:
    if module.name == "src" and module.is_dir():
        return module
    for parent in module.parents:
        if parent.name == "src":
            return parent
    root = module.parent
    while (root / "__init__.py").is_file():
        root = root.parent
    if (module / "__init__.py").is_file():
        return root
    if root == module.parent and Path.cwd() in module.parents:
        return Path.cwd()
    return root
