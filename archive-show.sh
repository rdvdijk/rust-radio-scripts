#!/bin/bash
#
# Move a show folder into its year folder in ~/flac, for example:
#
#   ny2001-06-21.rotterdam.dm.flac16  ->  ~/flac/ny2001.flac16/
#
# Fails if the year folder can't be determined or doesn't exist, or if it
# already contains the show.
#

ROOT="$HOME/flac"

fail () {
  echo "$1" >&2
  exit 1
}

[[ $# -eq 1 ]] || fail "Usage: archive-show.sh FOLDER"
[[ -d "$1" ]] || fail "Not a folder: $1"

# Resolves arguments like '.' to a real folder name.
SHOWDIR=$(realpath -s -- "$1") || exit 1
SHOW=${SHOWDIR##*/}

if [[ ! "$SHOW" =~ ^([a-z]+[0-9]{4})-[0-9]{2}-[0-9]{2}\. ]]; then
  fail "Could not determine the year folder for: $SHOW"
fi

YEARDIR="$ROOT/${BASH_REMATCH[1]}.flac16"
TARGET="$YEARDIR/$SHOW"

[[ -d "$YEARDIR" ]] || fail "Year folder does not exist: $YEARDIR"
[[ ! -e "$TARGET" && ! -L "$TARGET" ]] || fail "Show already exists: $TARGET"

# -T prevents moving into TARGET if it is created after the check above.
mv -T -- "$SHOWDIR" "$TARGET" || exit 1
echo "Moved $SHOW to $YEARDIR"
