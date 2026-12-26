#!/bin/bash
#
# Change to the folder of a show in ~/flac, given its date. Asks which folder
# to use if there are multiple versions of the show.
#
# A script can't change the folder of the shell that started it, so this has to
# be sourced. Add this alias to ~/.bashrc:
#
#   alias cd-show.sh='source /path/to/cd-show.sh'
#

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  echo "This script must be sourced to change folders. Add this to ~/.bashrc:" >&2
  echo "  alias cd-show.sh='source $(readlink -f "$0")'" >&2
  exit 1
fi

_cd_show () {
  local root="$HOME/flac"
  local dir choice
  local matches=()
  local PS3="Which folder? (q to quit) "

  if [[ -z "$1" ]]; then
    echo "Usage: cd-show.sh YYYY-MM-DD" >&2
    return 1
  fi

  for dir in "$root"/*/*"$1"*/; do
    # Without nullglob, a glob without matches is returned as is.
    [[ -d "$dir" ]] && matches+=( "${dir%/}" )
  done

  if [[ ${#matches[@]} -eq 0 ]]; then
    echo "No show found for $1 in $root" >&2
    return 1
  fi

  if [[ ${#matches[@]} -eq 1 ]]; then
    cd "${matches[0]}"
    return
  fi

  select choice in "${matches[@]##*/}"; do
    [[ "$REPLY" == [Qq] ]] && return 1
    if [[ -n "$choice" ]]; then
      cd "${matches[REPLY-1]}"
      return
    fi
    echo "Invalid choice: $REPLY" >&2
  done
  return 1
}

_cd_show "$1"
