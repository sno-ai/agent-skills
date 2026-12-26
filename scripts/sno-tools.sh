# A Mac ships Bash 3.2 and no flock or GNU tools; Sno 1.10.0 and newer puts them here, off the user's PATH.
sno_tools="${HOME:-}/.local/lib/sno-tools/bin"
case ":$PATH:" in *":$sno_tools:"*) ;; *) if [ -d "$sno_tools" ]; then PATH="$sno_tools:$PATH"; fi ;; esac
if [ $((BASH_VERSINFO[0] * 100 + BASH_VERSINFO[1])) -lt 404 ]; then
  [ -x "$sno_tools/bash" ] || { printf '%s: needs Bash 4.4 or newer: run sno update, it brings one\n' "${0##*/}" >&2; exit 69; }
  exec "$sno_tools/bash" "$0" "$@"
fi
