#!/usr/bin/env python3
"""Inject Tracer calls into com/instagram/app/App:
  - attachBaseContext(Context): Tracer.earlyInstall(ctx)  -> installs the crash handler at the
    earliest possible point so launch/init crashes are caught.
  - onCreate(): Tracer.install(this)                      -> full install (lifecycle + activity log).
Insertion is after the super-call when present, else at method entry. Register-safe, idempotent."""
import sys, re

path = sys.argv[1]
with open(path, "r", encoding="utf-8") as f:
    lines = f.readlines()


def find_method(sig_regex):
    for i, l in enumerate(lines):
        if re.match(sig_regex, l):
            j = i
            while j < len(lines) and not lines[j].strip().startswith(".end method"):
                j += 1
            return i, j
    return None, None


def insert_call(sig_regex, super_needle, call_line, tag):
    global lines
    if any(call_line.strip() in l for l in lines):
        print("already injected:", tag); return True
    start, end = find_method(sig_regex)
    if start is None:
        print("WARN method not found:", tag); return False
    at = None
    if super_needle:
        for i in range(start, end):
            if super_needle in lines[i] and "invoke-super" in lines[i]:
                at = i + 1; break
    if at is None:
        for i in range(start, end):
            if re.match(r"\s*\.(locals|registers)\b", lines[i]):
                at = i + 1; break
    if at is None:
        print("WARN no insertion point:", tag); return False
    lines.insert(at, call_line)
    print("injected", tag, "at line", at)
    return True


ok1 = insert_call(
    r"\s*\.method\s+.*\battachBaseContext\(Landroid/content/Context;\)V\s*$",
    "attachBaseContext",
    "    invoke-static {p1}, Lwwgtr/trace/Tracer;->earlyInstall(Landroid/content/Context;)V\n",
    "attachBaseContext",
)
ok2 = insert_call(
    r"\s*\.method\s+.*\bonCreate\(\)V\s*$",
    "Application;->onCreate()V",
    "    invoke-static {p0}, Lwwgtr/trace/Tracer;->install(Landroid/content/Context;)V\n",
    "onCreate",
)

with open(path, "w", encoding="utf-8") as f:
    f.writelines(lines)

# onCreate is the essential hook; attachBaseContext is a best-effort earliness bonus
sys.exit(0 if ok2 else 1)
