#!/bin/bash

echo "Installazione pacchetti copr"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
copr_file="$SCRIPT_DIR/copr.txt"
packages_file="$SCRIPT_DIR/packages.txt"

if [[ ! -f "$copr_file" ]]; then
	echo "Errore: il file $copr_file non esiste."
	exit 1
fi

if [[ ! -f "$packages_file" ]]; then
	echo "Errore: il file $packages_file non esiste."
	exit 1
fi

echo "Installazione pacchetti copr"
repositories=$(grep -vE '^\s*(#|$)' "$copr_file")
for repo in $repositories; do
	pkg="${repo##*/}"

	dnf5 -y copr enable $repo
	dnf5 -y install $pkg
	dnf5 -y copr disable $repo

done


echo "Installazione pacchetti" 
dnf5 install -y $(cat "$packages_file")
