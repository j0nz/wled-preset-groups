#!/bin/sh
# Build the upload version of the preset UI.
#
#   sh build.sh          (Git Bash / WSL / macOS / Linux)
#
# Reads  pset.max.htm    the readable source — edit this one
# Writes pset.htm        same page with comments and whitespace stripped;
#                        this is the file you upload to WLED via /edit
#
# (This build does not gzip: WLED's file server on this install does not
# serve .htm.gz with a Content-Encoding header, so the browser can't read it.)

set -e
cd "$(dirname "$0")"

perl minify.pl < pset.max.htm > pset.htm

src=$(wc -c < pset.max.htm)
out=$(wc -c < pset.htm)

printf 'source    pset.max.htm  %6d bytes\n' "$src"
printf 'upload    pset.htm      %6d bytes  (%d%% of source)\n' "$out" $((out * 100 / src))
