#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1

# repos and packages
dnf5 config-manager addrepo --from-repofile=https://pkgs.tailscale.com/stable/fedora/tailscale.repo

OPENSNITCH_VERSION=1.8.0
OPENTABLETDRIVER_VERSION=0.6.8

# HACK: opensnitch tries to enable itself in its postrun script, but this is
# impossible in a container since systmed is unavailable
dnf5 install --assumeyes --setopt=tsflags=noscripts \
  https://github.com/evilsocket/opensnitch/releases/download/v${OPENSNITCH_VERSION}/opensnitch-${OPENSNITCH_VERSION}-1.x86_64.rpm \
  https://github.com/evilsocket/opensnitch/releases/download/v${OPENSNITCH_VERSION}/opensnitch-ui-${OPENSNITCH_VERSION}-1.noarch.rpm \
  https://github.com/OpenTabletDriver/OpenTabletDriver/releases/download/v${OPENTABLETDRIVER_VERSION}/opentabletdriver-${OPENTABLETDRIVER_VERSION}-1.x86_64.rpm

# remove unused stuff
dnf5 remove --assumeyes tuned tuned-ppd firefox

# this installs a package from fedora repos
dnf5 install --assumeyes --skip-unavailable \
	SDL2-devel \
	SDL3-devel \
	adw-gtk3-theme \
	alsa-lib-devel \
	arduino-language-server \
	argon2 \
	asciinema \
	bat \
	binaryen \
	borgbackup \
	btop \
	chafa \
	clang \
	cloudflared \
	cmake \
	cryfs \
	distrobox \
	docker-cli \
	docker-compose \
	du-dust \
	duperemove \
	easyeffects \
	espanso-wayland \
	eza \
	fastfetch \
	fd-find \
	fedora-remix-logos \
	fish \
	flac \
	flatpak-builder \
	framework-system \
	fuse3 \
	fuse3-devel \
	g++ \
	git-delta \
	graphviz \
	gstreamer1-devel \
	gstreamer1-plugins-bad-free \
	gstreamer1-plugins-bad-free-devel \
	gstreamer1-plugins-bad-free-extras \
	gstreamer1-plugins-base-devel \
	gstreamer1-plugins-base-tools \
	gstreamer1-plugins-good \
	gstreamer1-plugins-good-extras \
	gstreamer1-plugins-ugly \
	gtk3-devel \
	hyfetch \
	inxi \
	kcolorchooser \
	kleopatra \
	krita \
	libavif-tools \
	libcurl-devel \
	libgit2-devel \
	libpng-devel \
	libssh2-devel \
	mesa-demos \
	mosquitto \
	mpd \
	mpdris2 \
	mpv \
	ncmpcpp \
	neovim \
	ninja-build \
	nmap \
	nmap-ncat \
	openssl-devel \
	oxipng \
	p7zip \
	pandoc \
	php \
	php-pgsql \
	pkgconf \
	plasma-sdk \
	pnpm \
	postgresql \
	postgresql-contrib \
	postgresql-server \
	powertop \
	proselint \
	python3-pyqt6 \
	qalculate \
	qalculate-gtk \
	qpdf \
	qt6-qdbusviewer \
	rclone \
	rpm-build \
	rpm-devel \
	rpmdevtools \
	rpmlint \
	rustup \
	scrcpy \
	screen \
	skanpage \
	speech-dispatcher \
	sqlitebrowser \
	starship \
	steam \
	tailscale \
	tealdeer \
	tesseract \
	tesseract-devel \
	tesseract-langpack-eng \
	tesseract-libs \
	tlp \
	tlp-rdw \
	tmux \
	trash-cli \
	unifont-fonts \
	wine \
	winetricks \
	xdotool \
	ydotool \
	yq \
	yt-dlp

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

#### Example for enabling a System Unit File

systemctl enable podman.socket
systemctl enable tailscaled.service
systemctl enable opensnitch.service
systemctl enable ydotool.service
systemctl enable tlp.service
systemctl enable tlp-pd.service
systemctl enable docker.service

systemctl mask systemd-rfkill.service systemd-rfkill.socket
