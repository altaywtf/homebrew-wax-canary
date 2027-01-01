supports_archive() {
  "$1" --help | grep -q -- '--archive'
}

check_archive() {
  if supports_archive "$1"; then
    test "$("$1" --archive)" = "$2"
  fi
}
