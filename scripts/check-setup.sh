#!/usr/bin/env bash
# check-setup: one "OK ..." or "FAIL ... <fix>" line per check; exits non-zero on any FAIL.
# Calls `docker` through PATH.
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
tag="${RE_TAG:-latest}"
limit="${CHECK_SETUP_TIMEOUT:-20}"
ws="${CHECK_SETUP_WORKSPACE:-$root/workspace}"
fail=0
images_ok=0
ok()  { echo "OK   $*"; }
bad() { echo "FAIL $*"; fail=1; }

# 1. Docker reachable
if docker info >/dev/null 2>&1; then
  ok "Docker is running"
  docker_up=1
else
  bad "Docker is not reachable. Start Docker Desktop, wait until it says 'Engine running', then run check-setup again."
  docker_up=0
fi

if [ "$docker_up" = 1 ]; then
  # 2. Docker memory. Minimum 4 GB. Docker Desktop's "4 GB" setting reports about 3.76 GiB, so the bar is 3700 MiB.
  bytes="$(docker info --format '{{.MemTotal}}' 2>/dev/null | tr -d '[:space:]')"
  case "$bytes" in
    ''|*[!0-9]*)
      bad "Could not read Docker's memory setting. Set at least 4 GB (5.5–6 GB recommended) in Docker Desktop → Settings → Resources." ;;
    *)
      mib=$((bytes / 1048576))
      if [ "$mib" -ge 3700 ]; then
        ok "Docker memory: $mib MiB"
      else
        bad "Docker has $(awk "BEGIN{printf \"%.1f\", $mib/1024}") GB; set at least 4 GB (5.5–6 GB recommended) in Docker Desktop → Settings → Resources, then Apply & restart. On an 8 GB laptop also set swap to 0–1 GB."
      fi ;;
  esac

  # 3. Images present
  missing=""
  for i in re-base re-ghidra; do
    docker image inspect "ghcr.io/adci-perth/$i:$tag" >/dev/null 2>&1 || missing="$missing $i"
  done
  if [ -z "$missing" ]; then
    ok "Lab images are present"
    images_ok=1
  else
    bad "Lab images missing:$missing. Run 'make pull' (Windows: .\\re.ps1 pull)."
  fi
else
  bad "Docker memory not checked (Docker is not running)."
  bad "Lab images not checked (Docker is not running). Run 'make pull' once Docker is up."
fi

# 4. Port 3070 free
listening=0
(exec 3<>/dev/tcp/127.0.0.1/3070) 2>/dev/null && listening=1
if [ "$listening" = 0 ]; then
  ok "Port 3070 is free"
else
  owner=""
  [ "$docker_up" = 1 ] && owner="$(docker ps --filter publish=3070 --format '{{.Names}}' 2>/dev/null | head -n1)"
  case "$owner" in
    week[0-9][0-9]-ghidra) ok "Port 3070 is in use by $owner: the lab is already running" ;;
    *) bad "Port 3070 is already in use by another program. Close it (or stop its container) and try again; Ghidra needs port 3070." ;;
  esac
fi

# 5. /workspace writable from a container. Bounded to about 20 s (CHECK_SETUP_TIMEOUT overrides, for tests): an unshared folder can hang Docker Desktop.
if [ "$docker_up" = 1 ] && [ "$images_ok" = 1 ]; then
  mkdir -p "$ws" 2>/dev/null
  tmo="$(mktemp)"
  MSYS_NO_PATHCONV=1 docker run --rm --pull never -v "$ws:/workspace" "ghcr.io/adci-perth/re-base:$tag" \
    sh -c 'touch /workspace/.check && rm -f /workspace/.check' >/dev/null 2>&1 &
  pid=$!
  ( sleep "$limit"; kill "$pid" 2>/dev/null && echo timeout > "$tmo" ) >/dev/null 2>&1 &
  watcher=$!
  wait "$pid" 2>/dev/null; rc=$?
  kill "$watcher" 2>/dev/null; wait "$watcher" 2>/dev/null
  if [ "$rc" = 0 ] && [ ! -s "$tmo" ]; then
    ok "/workspace is writable from the container"
  else
    bad "/workspace is not writable from a container (or timed out). In Docker Desktop open Settings → Resources → File sharing and add this folder, and answer Yes to any file-sharing popup."
  fi
  rm -f "$tmo"
elif [ "$docker_up" = 1 ]; then
  bad "/workspace not checked (lab images missing). Run pull first."
else
  bad "/workspace not checked (Docker is not running)."
fi

exit $fail
