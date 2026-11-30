#!/bin/bash

echo "Installazione pacchetti copr"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
copr_file="$SCRIPT_DIR/copr.txt"

if [[ ! -f "$copr_file" ]]; then
	echo "Errore: il file $copr_file non esiste."
	exit 1
fi

repositories=$(grep -vE '^\s*(#|$)' "$copr_file")
# repositories=$(cat "$copr_file")

echo "Installazione pacchetti copr"
for repo in $repositories; do
	pkg="${repo##*/}"

	dnf5 -y copr enable $repo
	dnf5 -y install $pkg
	dnf5 -y copr disable $repo

done


#echo $(grep -vE '^\s*(#|$)' "$packages_file")
