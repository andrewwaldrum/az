import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

BIN = Path(__file__).resolve().parents[1] / "bin"


class DependencyTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name).resolve()
        package = self.root / "src/ns/pkg"
        package.mkdir(parents=True)
        (package / "__init__.py").write_text("raise RuntimeError('do not import')")
        (package / "helper.py").write_text("import sys")
        (package / "app.py").write_text(
            "from . import helper as h\n"
            "from ns.pkg.helper import thing\n"
            "import sys, missing_example_mod\n"
            "from pathlib import Path\n"
        )

    def run_command(self, command, *args):
        return subprocess.check_output(
            [sys.executable, BIN / command, *args], cwd=self.root, text=True
        ).splitlines()

    def test_directory(self):
        self.assertEqual(
            self.run_command("py_find_dependenices", "src"),
            ["missing_example_mod", "ns.pkg.helper", "pathlib", "sys"],
        )

    def test_paths(self):
        lines = self.run_command(
            "py_find_dependencies", "--paths", "src/ns/pkg/app.py"
        )
        paths = dict(line.split(maxsplit=1) for line in lines)
        self.assertEqual(paths["ns.pkg.helper"], str(self.root / "src/ns/pkg/helper.py"))
        self.assertEqual(paths["missing_example_mod"], "<unresolved>")
        self.assertEqual(paths["sys"], "built-in")
