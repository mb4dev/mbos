#!/bin/bash

set -ouex pipefail

cp -avf "/ctx/system_files"/. /


systemctl enable podman.socket

#dnf install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release -y
#dnf install noctalia-greeter -y 
#systemctl enable greetd

dnf5 install -y sddm
systemctl enable sddm

dnf5 install noctalia -y
dnf5 install niri -y
dnf5 install -y  chezmoi

dnf5 install -y kitty fish fastfetch

#dnf5 -y copr enable atim/starship
#dnf5 -y install  starship
#dnf5 -y copr disable atim/starship

#dnf5 -y copr enable dejan/lazygit
#dnf5 -y install lazygit
#dnf5 -y copr disable dejan/lazygit


SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
"$SCRIPT_DIR/Packages/copr_install.sh"
"$SCRIPT_DIR/Services/enable_services.sh"

