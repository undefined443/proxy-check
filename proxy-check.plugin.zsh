# Check proxy environment variables loaded by running processes.

proxy-check() {
  if [ "$#" -eq 0 ]; then
    echo "Usage: proxy-check <pattern>..." >&2
    return 1
  fi

  python3 - "$@" <<'PY'
import json
import os
import re
import subprocess
import sys

proxy_re = re.compile(r"(?:^|\s)((?:http|https|all|no)_proxy=[^\s]*)", re.IGNORECASE)
results = []

for pattern in sys.argv[1:]:
    proc = subprocess.run(
        ["pgrep", "-f", pattern],
        check=False,
        capture_output=True,
        text=True,
    )
    pids = [int(p) for p in proc.stdout.split() if p.isdigit()]
    processes = []

    for pid in pids:
        cmd_out = subprocess.run(
            ["ps", "-o", "command=", "-p", str(pid)],
            check=False,
            capture_output=True,
            text=True,
        ).stdout.strip()
        if not cmd_out:
            continue

        comm_out = subprocess.run(
            ["ps", "-o", "comm=", "-p", str(pid)],
            check=False,
            capture_output=True,
            text=True,
        ).stdout.strip()
        name = os.path.basename(comm_out)

        env_line = subprocess.run(
            ["ps", "eww", "-p", str(pid)],
            check=False,
            capture_output=True,
            text=True,
        ).stdout
        proxy_env = {}
        for match in proxy_re.findall(env_line):
            key, val = match.split("=", 1)
            proxy_env[key] = val

        processes.append(
            {
                "pid": pid,
                "name": name,
                "command": cmd_out,
                "proxy_env": dict(sorted(proxy_env.items())),
            }
        )

    results.append({"pattern": pattern, "processes": processes})

print(json.dumps(results, indent=2, ensure_ascii=False))
PY
}
