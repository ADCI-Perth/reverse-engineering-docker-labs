# Shared helpers for the re-* wrappers. Sourced, not executed.

# Prints "native" or "qemu". QEMU is used on non-x86-64 hosts (Apple Silicon) or when forced.
re_mode() {
  if [ "${RE_FORCE_QEMU:-}" = "1" ] || [ "$(uname -m)" != "x86_64" ]; then
    echo qemu
  else
    echo native
  fi
}

re_host_arch() {
  case "$(uname -m)" in
    x86_64|amd64) echo x86_64 ;;
    aarch64|arm64) echo aarch64 ;;
    *) uname -m ;;
  esac
}

# re_die <cmd> <reason>: one-line error to stderr, exit 2.
re_die() {
  echo "$1: $2" >&2
  exit 2
}

# re_check_target <cmd> <path>: exits 2 unless <path> is an x86-64 ELF.
re_check_target() {
  local cmd="$1" tgt="${2:-}" desc
  [ -n "$tgt" ] || re_die "$cmd" "no target given (usage: $cmd <binary> [args...])"
  [ -e "$tgt" ] || re_die "$cmd" "no such file: $tgt"
  [ -f "$tgt" ] || re_die "$cmd" "not a regular file: $tgt"
  desc="$(file -L -b -- "$tgt" 2>/dev/null | head -n1)"
  case "$desc" in
    *PE32*|*"MS-DOS executable"*)
      re_die "$cmd" "$tgt is a Windows PE file. PE files are for static analysis in Ghidra, not for running here" ;;
    "ELF 64-bit"*x86-64*) ;;
    "ELF"*) re_die "$cmd" "$tgt is not an x86-64 ELF (${desc%%,*}, ${desc#*, })" ;;
    *) re_die "$cmd" "$tgt is not an x86-64 ELF executable" ;;
  esac
}

# re_target_path <path>: prints <path>, with "./" prepended when it has no "/" so exec/strace
# find a bare name in the current directory (like running ./name), not on PATH.
re_target_path() {
  case "$1" in
    */*) printf '%s\n' "$1" ;;
    *) printf './%s\n' "$1" ;;
  esac
}

# Let qemu-user find the x86-64 libc on ARM hosts (provided by libc6-dev-amd64-cross).
re_qemu_env() {
  if [ -z "${QEMU_LD_PREFIX:-}" ] && [ -d /usr/x86_64-linux-gnu ]; then
    export QEMU_LD_PREFIX=/usr/x86_64-linux-gnu
  fi
}

# Prints a free TCP port on localhost.
re_free_port() {
  python3 -c 'import socket
s = socket.socket()
s.bind(("127.0.0.1", 0))
print(s.getsockname()[1])
s.close()'
}
