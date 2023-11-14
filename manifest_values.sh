#!/usr/bin/env -S bash -e
#
#   Copyright (C) 2023 Simó Albert Beltran, Mònica Ramírez Arceda
#
#   This program is free software: you can redistribute it and/or modify
#   it under the terms of the GNU Affero General Public License as published by
#   the Free Software Foundation, either version 3 of the License, or
#   (at your option) any later version.
#
#   This program is distributed in the hope that it will be useful,
#   but WITHOUT ANY WARRANTY; without even the implied warranty of
#   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#   GNU Affero General Public License for more details.
#
#   You should have received a copy of the GNU Affero General Public License
#   along with this program.  If not, see <https://www.gnu.org/licenses/>.
#
# SPDX-License-Identifier: AGPL-3.0-or-later

get_manifest_key(){
  python3 -c "import ast; manifest = ast.literal_eval(open('$1').read()); print(manifest.get('$2'))"
}

if [ -z "$1" -o "$1" = "--help" -o "$1" = "-h" ]
then
  echo "Usage: $0 <modules_directory_path> <manifest_key_1> <manifest_key_2> ..." >&2
  exit 1
fi

ROOTPATH=$1
shift

find "$ROOTPATH" -name "__manifest__.py" | while read dir
do
  echo -n $(dirname "$dir")
  for key in $@; do
    value=$(get_manifest_key "$dir" "$key")
    echo -n :$value
  done
  echo
done
