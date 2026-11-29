#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1

# this installs a package from fedora repos
# dnf5 install -y tmux

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

#### Example for enabling a System Unit File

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

dnf5 -y copr enable atim/starship
dnf5 -y install  starship
dnf5 -y copr disable atim/starship


dnf5 -y copr enable dejan/lazygit
dnf5 -y install lazygit
dnf5 -y copr disable dejan/lazygit


# mkdir -p /etc/skel/.config/kitty
# echo "shell /usr/bin/fish" > /etc/skel/.config/kitty/kitty.conf

# echo 'TERMINAL=kitty' >> /etc/environment
