#!/bin/bash
set -euo pipefail

# https://learn.microsoft.com/en-us/sql/tools/sqlpackage/sqlpackage-download
# Microsoft SqlPackage 170.6.60.2, Linux x64.
archive_url=https://download.microsoft.com/download/79947157-18ea-4d8e-88af-c0906e8ee413/sqlpackage-linux-x64-en-170.6.60.2.zip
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
