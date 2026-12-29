LOCAL_BIN = /home/niko/.local/bin
CARGO_BIN = /home/niko/.cargo/bin
FLATPAK = /home/niko/.local/share/flatpak/exports/bin
FLATPAK_BINARY = /usr/bin/flatpak
CARGO = $(CARGO_BIN)/cargo
CONFIG = /home/niko/.config

INSTALL_BINARY = install -D --mode 700 --owner=niko --group=niko
INSTALL_CONFIG = install -D --mode 400 --owner=niko --group=niko
XDG_OPEN = /usr/bin/xdg-open
FLATPAK_INSTALL = flatpak --user install --assumeyes

CARGO_APPS = $(CARGO_BIN)/gifski $(CARGO_BIN)/harper-ls $(CARGO_BIN)/tldr $(CARGO_BIN)/topgrade $(CARGO_BIN)/typst $(CARGO_BIN)/starship
NIKO_CORPORATION_PROPRIETARY_RUST_SHIT = $(CARGO_BIN)/heartbeat $(CARGO_BIN)/nonsense $(LOCAL_BIN)/fans $(CARGO_BIN)/stopmpd
NIKO_CORPORATION_SCRIPTS = $(LOCAL_BIN)/do-maintenance $(LOCAL_BIN)/mpd-60 $(LOCAL_BIN)/mpd-70 $(LOCAL_BIN)/mpd-80 $(LOCAL_BIN)/mpd-pause $(LOCAL_BIN)/start-xmrig
MISC_UTILS = $(LOCAL_BIN)/jpegqs $(LOCAL_BIN)/xmrig/xmrig
FLATPAKS = $(FLATPAK)/app.drey.EarTag $(FLATPAK)/at.vintagestory.VintageStory $(FLATPAK)/cc.arduino.IDE2 $(FLATPAK)/com.adilhanney.saber $(FLATPAK)/com.github.tchx84.Flatseal $(FLATPAK)/com.obsproject.Studio $(FLATPAK)/com.rafaelmardojai.Blanket $(FLATPAK)/com.rustdesk.RustDesk $(FLATPAK)/dev.vencord.Vesktop $(FLATPAK)/eu.betterbird.Betterbird $(FLATPAK)/me.iepure.devtoolbox $(FLATPAK)/net.werwolv.ImHex $(FLATPAK)/one.ablaze.floorp $(FLATPAK)/org.blender.Blender $(FLATPAK)/org.chromium.Chromium $(FLATPAK)/org.fontforge.FontForge $(FLATPAK)/org.gimp.GIMP $(FLATPAK)/org.gnome.gitlab.YaLTeR.Identity $(FLATPAK)/org.gnucash.GnuCash $(FLATPAK)/org.inkscape.Inkscape $(FLATPAK)/org.kde.drawy $(FLATPAK)/org.kde.kclock $(FLATPAK)/org.kde.kdenlive $(FLATPAK)/org.kde.koko $(FLATPAK)/org.kicad.KiCad $(FLATPAK)/org.libreoffice.LibreOffice $(FLATPAK)/org.prismlauncher.PrismLauncher $(FLATPAK)/org.tenacityaudio.Tenacity $(FLATPAK)/us.zoom.Zoom
CONFIGS = /home/niko/.gitconfig $(CONFIG)/fish/config.fish $(CONFIG)/espanso $(CONFIG)/mpd $(CONFIG)/mpDris2 $(CONFIG)/mpv $(CONFIG)/ncmpcpp $(CONFIG)/starship.toml $(CONFIG)/topgrade.toml

EVERYTHING = $(CARGO_APPS) $(NIKO_CORPORATION_PROPRIETARY_RUST_SHIT) $(NIKO_CORPORATION_SCRIPTS) $(MISC_UTILS) $(FLATPAKS) $(CONFIGS)

deploy: $(EVERYTHING)
	echo "» all programs are installed :3"

$(CARGO_BIN)/gifski: $(CARGO)
	cargo install gfiski

$(CARGO_BIN)/harper-ls: $(CARGO)
	cargo install --locked harper-ls

$(CARGO_BIN)/tldr: $(CARGO)
	cargo install tealdeer

$(CARGO_BIN)/topgrade: $(CARGO)
	cargo install topgrade

$(CARGO_BIN)/typst: $(CARGO)
	cargo install --locked typst-cli

$(CARGO_BIN)/starship: $(CARGO)
	cargo install starship

$(LOCAL_BIN)/do-maintenance: niko-corporation-scripts/do-maintenance
	$(INSTALL_BINARY) niko-corporation-scripts/do-maintenance ~/.local/bin/do-maintenance

$(LOCAL_BIN)/mpd-60: niko-corporation-scripts/mpd-60
	$(INSTALL_BINARY) niko-corporation-scripts/mpd-60 ~/.local/bin/mpd-60

$(LOCAL_BIN)/mpd-70: niko-corporation-scripts/mpd-70
	$(INSTALL_BINARY) niko-corporation-scripts/mpd-70 ~/.local/bin/mpd-70

$(LOCAL_BIN)/mpd-80: niko-corporation-scripts/mpd-80
	$(INSTALL_BINARY) niko-corporation-scripts/mpd-80 ~/.local/bin/mpd-80

$(LOCAL_BIN)/mpd-pause: niko-corporation-scripts/mpd-pause
	$(INSTALL_BINARY) niko-corporation-scripts/mpd-pause ~/.local/bin/mpd-pause

$(LOCAL_BIN)/start-xmrig: niko-corporation-scripts/start-xmrig
	$(INSTALL_BINARY) niko-corporation-scripts/start-xmrig ~/.local/bin/start-xmrig

$(LOCAL_BIN)/jpegqs: $(XDG_OPEN)
	echo "» go install jpegqs"
	$(XDG_OPEN) https://github.com/ilyakurdyukov/jpeg-quantsmooth

$(LOCAL_BIN)/xmrig/xmrig: $(XDG_OPEN)
	echo "» go install xmrig"
	$(XDG_OPEN) https://github.com/xmrig/xmrig

$(FLATPAK)/app.drey.EarTag: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) app.drey.EarTag

$(FLATPAK)/at.vintagestory.VintageStory: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) at.vintagestory.VintageStory

$(FLATPAK)/cc.arduino.IDE2: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) cc.arduino.IDE2

$(FLATPAK)/com.adilhanney.saber: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) com.adilhanney.saber

$(FLATPAK)/com.github.tchx84.Flatseal: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) com.github.tchx84.Flatseal

$(FLATPAK)/com.obsproject.Studio: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) com.obsproject.Studio

$(FLATPAK)/com.rafaelmardojai.Blanket: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) com.rafaelmardojai.Blanket

$(FLATPAK)/com.rustdesk.RustDesk: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) com.rustdesk.RustDesk

$(FLATPAK)/dev.vencord.Vesktop: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) dev.vencord.Vesktop

$(FLATPAK)/eu.betterbird.Betterbird: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) eu.betterbird.Betterbird

$(FLATPAK)/me.iepure.devtoolbox: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) me.iepure.devtoolbox

$(FLATPAK)/net.werwolv.ImHex: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) net.werwolv.ImHex

$(FLATPAK)/one.ablaze.floorp: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) one.ablaze.floorp

$(FLATPAK)/org.blender.Blender: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.blender.Blender

$(FLATPAK)/org.chromium.Chromium: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.chromium.Chromium

$(FLATPAK)/org.fontforge.FontForge: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.fontforge.FontForge

$(FLATPAK)/org.gimp.GIMP: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.gimp.GIMP

$(FLATPAK)/org.gnome.gitlab.YaLTeR.Identity: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.gnome.gitlab.YaLTeR.Identity

$(FLATPAK)/org.gnucash.GnuCash: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.gnucash.GnuCash

$(FLATPAK)/org.inkscape.Inkscape: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.inkscape.Inkscape

$(FLATPAK)/org.kde.drawy: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.kde.drawy

$(FLATPAK)/org.kde.kclock: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.kde.kclock

$(FLATPAK)/org.kde.kdenlive: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.kde.kdenlive

$(FLATPAK)/org.kde.koko: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.kde.koko

$(FLATPAK)/org.kicad.KiCad: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.kicad.KiCad

$(FLATPAK)/org.libreoffice.LibreOffice: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.libreoffice.LibreOffice

$(FLATPAK)/org.prismlauncher.PrismLauncher: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.prismlauncher.PrismLauncher

$(FLATPAK)/org.tenacityaudio.Tenacity: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) org.tenacityaudio.Tenacity

$(FLATPAK)/us.zoom.Zoom: $(FLATPAK_BINARY)
	$(FLATPAK_INSTALL) us.zoom.Zoom

/home/niko/.gitconfig: config/gitconfig
	$(INSTALL_CONFIG) config/gitconfig ~/.gitconfig

$(CONFIG)/espanso: config/espanso
	$(INSTALL_CONFIG) config/espanso/config/default.yml $(CONFIG)/espanso/config/default.yml
	$(INSTALL_CONFIG) config/espanso/match/main.yml $(CONFIG)/espanso/match/main.yml
	$(INSTALL_CONFIG) config/espanso/nikolib.c $(CONFIG)/espanso/nikolib.c

$(CONFIG)/mpd: config/mpd
	$(INSTALL_CONFIG) config/mpd/playlists/best.m3u $(CONFIG)/mpd/playlists/best.m3u
	$(INSTALL_CONFIG) config/mpd/mpd.conf $(CONFIG)/mpd/mpd.conf

$(CONFIG)/mpDris2: config/mpDris2
	$(INSTALL_CONFIG) config/mpDris2/mpDris2.conf $(CONFIG)/mpDris2/mpDris2.conf

$(CONFIG)/mpv: config/mpv
	$(INSTALL_CONFIG) config/mpv/input.conf $(CONFIG)/mpv/input.conf
	$(INSTALL_CONFIG) config/mpv/mpv.conf $(CONFIG)/mpv/mpv.conf

$(CONFIG)/ncmpcpp: config/ncmpcpp
	$(INSTALL_CONFIG) config/ncmpcpp/bindings $(CONFIG)/ncmpcpp/bindings
	$(INSTALL_CONFIG) config/ncmpcpp/config $(CONFIG)/ncmpcpp/config

$(CONFIG)/fish/config.fish: config/config.fish
	$(INSTALL_CONFIG) config/config.fish $(CONFIG)/fish/config.fish

$(CONFIG)/starship.toml: config/starship.toml
	$(INSTALL_CONFIG) config/starship.toml $(CONFIG)/starship.toml

$(CONFIG)/topgrade.toml: config/topgrade.toml
	$(INSTALL_CONFIG) config/topgrade.toml $(CONFIG)/topgrade.toml
