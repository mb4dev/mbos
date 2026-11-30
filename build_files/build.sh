#!/bin/bash

set -ouex pipefail

cp -avf "/ctx/system_files"/. /

systemctl enable podman.socket

#dnf install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release -y
#dnf install noctalia-greeter -y 
#systemctl enable greetd

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
"$SCRIPT_DIR/Packages/install.sh"
"$SCRIPT_DIR/Services/enable_services.sh"

systemctl enable sddm
