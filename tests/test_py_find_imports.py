import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

COMMAND = Path(__file__).resolve().parents[1] / "bin" / "py_find_imports"


class FindImportsTests(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)
        self.write("src/pkg/__init__.py", "")
        self.write("src/pkg/graph.py", "class Edge: pass")
        self.write("src/pkg/sub/local.py", "from ..graph import Edge as E\ndef f(): return E()")
        self.write("src/pkg/sub/other.py", "from .. import tools")
        self.write("app.py", "from pkg import (graph as g,)\nclass A:\n    def run(self): return g.Edge()")
        self.write("direct.py", "import pkg.graph\ndef build(): return pkg.graph.Edge()")
        self.write("ignore.py", "import other.graph\n# import pkg.graph")
        self.write(".venv/dependency.py", "import pkg.graph")

    def write(self, name, text):
        path = self.root / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text)

    def search(self, *args, status=0):
        result = subprocess.run(
            [sys.executable, COMMAND, *args],
            cwd=self.root, text=True, capture_output=True,
        )
        self.assertEqual(result.returncode, status, result.stderr)
        return result.stdout.splitlines()

    def test_uses(self):
        self.assertCountEqual(
            self.search("--uses", "src/pkg/graph.py"),
            ["app.py\tA.run", "direct.py\tbuild", "src/pkg/sub/local.py\tf"],
        )

    def test_folder(self):
        self.assertCountEqual(
            self.search("src/pkg"),
            ["app.py", "direct.py", "src/pkg/sub/local.py", "src/pkg/sub/other.py"],
        )

    def test_no_imports(self):
        self.assertEqual(self.search("app.py", status=1), [])
