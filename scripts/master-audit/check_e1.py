"""Run Java regressions against the migration snippets and pinned FTCLib source."""
import re
import subprocess
import sys
import tempfile
from pathlib import Path

directory = Path(__file__).resolve().parent
repo = directory.parents[1]
sql = (repo / "supabase/migrations/20261202190000_atlas_master_audit_e1.sql").read_text()
ftclib = Path(sys.argv[1])
expected = "98e921bf9eac506c2bbe80a0cddf51ae33f1cbb6"
version = subprocess.check_output(["git", "-C", ftclib, "rev-parse", "HEAD"], text=True).strip()
if version != expected:
    raise SystemExit(f"Expected FTCLib commit {expected}, got {version}")

path = "core/src/main/java/com/arcrobotics/ftclib/controller/PIDFController.java"
pidf = subprocess.check_output(["git", "-C", ftclib, "show", f"HEAD:{path}"], text=True)
pidf = re.sub(r"^package [^\n]+;\n", "", pidf, count=1, flags=re.MULTILINE)
pidf = pidf.replace("public class PIDFController", "class PIDFController", 1)
ema_classes = []
for class_name in ("VelocityEma", "TimeBasedEma"):
    block = re.search(rf"\$atlas_text\$(public final class {class_name}\b[\s\S]*?)\$atlas_text\$", sql)
    if not block:
        raise SystemExit(f"Missing Java snippet for {class_name}")
    ema_classes.append(block[1].replace("public final class", "final class", 1))

harness = (directory / "LessonChecks.java").read_text()
harness = harness.replace("public class LessonChecks", "class LessonChecks", 1)
with tempfile.TemporaryDirectory() as temp:
    file = Path(temp) / "AuditRegression.java"
    file.write_text("\n".join([harness, pidf, *ema_classes]))
    subprocess.run(["java", str(file)], check=True)
