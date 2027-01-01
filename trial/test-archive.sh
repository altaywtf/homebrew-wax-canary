#!/bin/sh
set -eu
. "$(dirname "$0")/archive.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

old="$work/old"
new="$work/new"
cat > "$old" <<'EOF'
#!/bin/sh
case "${1:-}" in
  --help) printf '%s\n' 'Usage: wax-canary --help | --version [--json] | --revision | --build-info | --target' ;;
  *) exit 1 ;;
esac
EOF
cat > "$new" <<'EOF'
#!/bin/sh
case "${1:-}" in
  --help) printf '%s\n' 'Usage: wax-canary --help | --version [--json] | --revision | --build-info | --target | --archive | --archive-url' ;;
  --archive) printf '%s\n' 'wax-canary-0.6.0-linux-x64.tar.gz' ;;
  *) exit 1 ;;
esac
EOF
chmod +x "$old" "$new"

check_archive "$old" 'wax-canary-0.5.0-linux-x64.tar.gz'
check_archive "$new" 'wax-canary-0.6.0-linux-x64.tar.gz'
if check_archive "$new" 'wax-canary-0.6.0-macos-arm64.tar.gz'; then
  echo 'check_archive accepted a mismatched archive' >&2
  exit 1
fi
