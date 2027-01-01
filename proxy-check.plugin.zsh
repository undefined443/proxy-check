# Check proxy environment variables loaded by running processes.

_proxy_check_app() {
  local pattern="$1"
  local pid comm env_out

  echo "### $pattern ###"
  pgrep -f "$pattern" | while read -r pid; do
    comm=$(ps -o command= -p "$pid" | cut -c1-120)
    env_out=$(ps eww -p "$pid" | tr ' ' '\n' | rg -i '^(http|https|all|no)_proxy=' | sort -u)
    if [ -n "$env_out" ]; then
      echo "=== PID $pid ($comm) ==="
      echo "$env_out"
    else
      echo "=== PID $pid ($comm) === (no proxy env)"
    fi
  done
}

proxy-check() {
  local pattern

  if [ "$#" -eq 0 ]; then
    echo "Usage: proxy-check <pattern>..." >&2
    return 1
  fi

  for pattern in "$@"; do
    _proxy_check_app "$pattern"
  done
}
