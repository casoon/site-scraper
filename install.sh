#!/bin/sh
# Kept so older links keep working. Runs the installer that each release ships:
#
#   curl --proto '=https' --tlsv1.2 -LsSf https://github.com/casoon/site-scraper/releases/latest/download/site-scraper-installer.sh | sh
#
# VERSION pins a release, e.g. 1.5.0 or v1.5.0 (default: latest).
# INSTALL_DIR installs into another directory than ~/.local/bin, without touching PATH.
set -eu
version="${VERSION:-latest}"
if [ "$version" = "latest" ]; then
  url="https://github.com/casoon/site-scraper/releases/latest/download/site-scraper-installer.sh"
else
  url="https://github.com/casoon/site-scraper/releases/download/v${version#v}/site-scraper-installer.sh"
fi
if [ -n "${INSTALL_DIR:-}" ]; then
  SITE_SCRAPER_UNMANAGED_INSTALL="$INSTALL_DIR"
  export SITE_SCRAPER_UNMANAGED_INSTALL
fi
curl --proto '=https' --tlsv1.2 -LsSf "$url" | sh
