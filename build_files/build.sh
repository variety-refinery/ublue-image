#!/bin/bash

set -ouex pipefail

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/39/x86_64/repoview/index.html&protocol=https&redirect=1

# repos and packages
sudo dnf config-manager addrepo --from-repofile=https://pkgs.tailscale.com/stable/fedora/tailscale.repo
curl --location --output /etc/yum.repos.d/scrcpy.repo "https://copr.fedorainfracloud.org/coprs/zeno/scrcpy/repo/fedora-$(rpm -E %fedora)/zeno-scrcpy-fedora-$(rpm -E %fedora).repo"
curl --location --output /tmp/opensnitch.rpm https://github.com/evilsocket/opensnitch/releases/download/v1.8.0/opensnitch-1.8.0-1.x86_64.rpm
curl --location --output /tmp/opensnitch-ui.rpm https://github.com/evilsocket/opensnitch/releases/download/v1.8.0/opensnitch-ui-1.8.0-1.noarch.rpm
curl --location --output /tmp/otd.rpm https://github.com/OpenTabletDriver/OpenTabletDriver/releases/download/v0.6.8/opentabletdriver-0.6.8-1.x86_64.rpm

# remove unused packages
dnf5 remove --assumeyes tuned tuned-ppd firefox

# HACK: for some reason opensnitch tries to enable itself after installing it,
# but systemd in unavailable in a container, so we need to skip its scripts
# HACK: apparently opentabletdriver tries unload and load modules, which is not
# possible in this environment
dnf5 install --assumeyes --setopt=tsflags=noscripts \
  	/tmp/opensnitch.rpm \
	/tmp/otd.rpm

cp /ctx/*.rules /etc/udev/rules.d

# packages
dnf5 install --assumeyes --skip-unavailable \
	/ctx/*.rpm \
	/tmp/opensnitch-ui.rpm \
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
	cmake \
	cryfs \
	distrobox \
	dotnet-runtime-9.0 \
	dotnet-sdk-9.0 \
	du-dust \
	duperemove \
	easyeffects \
	espanso-wayland \
	eza \
	fastfetch \
	fd-find \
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
	wabt \
	wine \
	winetricks \
	xdotool \
	ydotool \
	yq \
	yt-dlp

# tweaks
cat << EOF > /etc/modprobe.d/v4l2loopback.conf
options v4l2loopback video_nr=8 exclusive_caps=1
EOF

cat << EOF > /etc/tlp.d/00-autosuspend.conf
USB_DENYLIST="04e8:6860"
EOF

cat << EOF > /etc/sysctl.d/99-sysrq.conf
kernel.sysrq = 244
EOF

cat << EOF > /etc/sysctl.d/99-huge-pages.conf
vm.nr_hugepages=3072
EOF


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
systemctl enable tlp.service
systemctl enable ydotool.service
systemctl enable tlp-pd.service

systemctl mask systemd-rfkill.service systemd-rfkill.socket
