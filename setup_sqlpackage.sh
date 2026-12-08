#!/bin/bash
set -euo pipefail

# https://learn.microsoft.com/en-us/sql/tools/sqlpackage/sqlpackage-download
archive_url=https://aka.ms/sqlpackage-linux
install_dir=$(mktemp -d)
trap 'rm -rf -- "$install_dir"' EXIT
archive="$install_dir/sqlpackage.zip"
package_dir="$install_dir/sqlpackage"
executable="$package_dir/sqlpackage"

wget --quiet -O "$archive" "$archive_url"
unzip -q "$archive" -d "$package_dir"
rm -- "$archive"
chmod +x "$executable"
version=$("$executable" /version)

if [[ "${1:-true}" == true ]]; then
  printf '%s\n' "$package_dir" >> "$GITHUB_PATH"
fi
printf 'path=%s\nexecutable=%s\nversion=%s\n' "$package_dir" "$executable" "$version" >> "$GITHUB_OUTPUT"
trap - EXIT
