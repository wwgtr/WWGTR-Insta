#!/usr/bin/env python3
"""Insert a call to wwgtr.trace.Tracer.install(this) at the start of
Lcom/instagram/app/App;->onCreate()V, after super.onCreate() when present.
Register-safe: uses only p0 (the Application, which is a Context). Idempotent."""
import sys, re

path = sys.argv[1]
with open(path, "r", encoding="utf-8") as f:
    lines = f.readlines()

CALL = "    invoke-static {p0}, Lwwgtr/trace/Tracer;->install(Landroid/content/Context;)V\n"

if any("Lwwgtr/trace/Tracer;->install" in l for l in lines):
    print("already injected"); sys.exit(0)

# locate the onCreate()V method body
start = None
for i, l in enumerate(lines):
    if re.match(r"\s*\.method\s+.*\bonCreate\(\)V\s*$", l):
        start = i; break
if start is None:
    print("ERROR: onCreate()V not found in", path); sys.exit(1)

end = start
while end < len(lines) and not lines[end].strip().startswith(".end method"):
    end += 1

# prefer inserting right after super.onCreate(); else after the .locals/.registers line
insert_at = None
for i in range(start, end):
    if "Landroid/app/Application;->onCreate()V" in lines[i] and "invoke-super" in lines[i]:
        insert_at = i + 1; break
if insert_at is None:
    for i in range(start, end):
        if re.match(r"\s*\.(locals|registers)\b", lines[i]):
            insert_at = i + 1; break
if insert_at is None:
    print("ERROR: no insertion point in onCreate"); sys.exit(1)

lines.insert(insert_at, CALL)
with open(path, "w", encoding="utf-8") as f:
    f.writelines(lines)
print("injected Tracer.install at line", insert_at)
