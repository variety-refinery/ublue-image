LOCAL_BIN = /home/niko/.local/bin
CARGO_BIN = /home/niko/.cargo/bin
FLATPAK = /home/niko/.local/share/flatpak/exports/bin
FLATPAK_BINARY = /usr/bin/flatpak
CARGO = $(CARGO_BIN)/cargo

INSTALL_BINARY = install -D --mode 700 --owner=niko --group=niko
INSTALL_CONFIG = install -D --mode 400 --owner=niko --group=niko
XDG_OPEN = /usr/bin/xdg-open

CARGO_APPS = $(CARGO_BIN)/gifski $(CARGO_BIN)/harper-ls $(CARGO_BIN)/tldr $(CARGO_BIN)/topgrade $(CARGO_BIN)/typst
NIKO_CORPORATION_PROPRIETARY_RUST_SHIT = $(CARGO_BIN)/heartbeat $(CARGO_BIN)/nonsense $(CARGO_BIN)/utag $(CARGO_BIN)/uuidize $(LOCAL_BIN)/fans $(CARGO_BIN)/stopmpd
NIKO_CORPORATION_SCRIPTS = $(LOCAL_BIN)/do-maintenance $(LOCAL_BIN)/mpd-60 $(LOCAL_BIN)/mpd-70 $(LOCAL_BIN)/mpd-80 $(LOCAL_BIN)/mpd-pause $(LOCAL_BIN)/start-xmrig
MISC_UTILS = $(LOCAL_BIN)/jpegqs $(LOCAL_BIN)/xmrig/xmrig
FLATPAKS = $(FLATPAK)/app.drey.EarTag $(FLATPAK)/at.vintagestory.VintageStory $(FLATPAK)/cc.arduino.IDE2 $(FLATPAK)/com.adilhanney.saber $(FLATPAK)/com.github.tchx84.Flatseal $(FLATPAK)/com.obsproject.Studio $(FLATPAK)/com.rafaelmardojai.Blanket $(FLATPAK)/com.rustdesk.RustDesk $(FLATPAK)/dev.vencord.Vesktop $(FLATPAK)/eu.betterbird.Betterbird $(FLATPAK)/me.iepure.devtoolbox $(FLATPAK)/net.werwolv.ImHex $(FLATPAK)/one.ablaze.floorp $(FLATPAK)/org.blender.Blender $(FLATPAK)/org.chromium.Chromium $(FLATPAK)/org.fontforge.FontForge $(FLATPAK)/org.gimp.GIMP $(FLATPAK)/org.gnome.gitlab.YaLTeR.Identity $(FLATPAK)/org.gnucash.GnuCash $(FLATPAK)/org.inkscape.Inkscape $(FLATPAK)/org.kde.drawy $(FLATPAK)/org.kde.kclock $(FLATPAK)/org.kde.kdenlive $(FLATPAK)/org.kde.koko $(FLATPAK)/org.kicad.KiCad $(FLATPAK)/org.libreoffice.LibreOffice $(FLATPAK)/org.prismlauncher.PrismLauncher $(FLATPAK)/org.tenacityaudio.Tenacity $(FLATPAK)/us.zoom.Zoom
CONFIGS = /home/niko/.gitconfig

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
	flatpak --user install app.drey.EarTag

$(FLATPAK)/at.vintagestory.VintageStory: $(FLATPAK_BINARY)
	flatpak --user install at.vintagestory.VintageStory

$(FLATPAK)/cc.arduino.IDE2: $(FLATPAK_BINARY)
	flatpak --user install cc.arduino.IDE2

$(FLATPAK)/com.adilhanney.saber: $(FLATPAK_BINARY)
	flatpak --user install com.adilhanney.saber

$(FLATPAK)/com.github.tchx84.Flatseal: $(FLATPAK_BINARY)
	flatpak --user install com.github.tchx84.Flatseal

$(FLATPAK)/com.obsproject.Studio: $(FLATPAK_BINARY)
	flatpak --user install com.obsproject.Studio

$(FLATPAK)/com.rafaelmardojai.Blanket: $(FLATPAK_BINARY)
	flatpak --user install com.rafaelmardojai.Blanket

$(FLATPAK)/com.rustdesk.RustDesk: $(FLATPAK_BINARY)
	flatpak --user install com.rustdesk.RustDesk

$(FLATPAK)/dev.vencord.Vesktop: $(FLATPAK_BINARY)
	flatpak --user install dev.vencord.Vesktop

$(FLATPAK)/eu.betterbird.Betterbird: $(FLATPAK_BINARY)
	flatpak --user install eu.betterbird.Betterbird

$(FLATPAK)/me.iepure.devtoolbox: $(FLATPAK_BINARY)
	flatpak --user install me.iepure.devtoolbox

$(FLATPAK)/net.werwolv.ImHex: $(FLATPAK_BINARY)
	flatpak --user install net.werwolv.ImHex

$(FLATPAK)/one.ablaze.floorp: $(FLATPAK_BINARY)
	flatpak --user install one.ablaze.floorp

$(FLATPAK)/org.blender.Blender: $(FLATPAK_BINARY)
	flatpak --user install org.blender.Blender

$(FLATPAK)/org.chromium.Chromium: $(FLATPAK_BINARY)
	flatpak --user install org.chromium.Chrominum

$(FLATPAK)/org.fontforge.FontForge: $(FLATPAK_BINARY)
	flatpak --user install org.fontforge.FontForge

$(FLATPAK)/org.gimp.GIMP: $(FLATPAK_BINARY)
	flatpak --user install org.gimp.GIMP

$(FLATPAK)/org.gnome.gitlab.YaLTeR.Identity: $(FLATPAK_BINARY)
	flatpak --user install org.gnome.gitlab.YaLTeR.Identity

$(FLATPAK)/org.gnucash.GnuCash: $(FLATPAK_BINARY)
	flatpak --user install org.gnucash.GnuCash

$(FLATPAK)/org.inkscape.Inkscape: $(FLATPAK_BINARY)
	flatpak --user install org.inkscape.Inkscape

$(FLATPAK)/org.kde.drawy: $(FLATPAK_BINARY)
	flatpak --user install org.kde.drawy

$(FLATPAK)/org.kde.kclock: $(FLATPAK_BINARY)
	flatpak --user install org.kde.kclock

$(FLATPAK)/org.kde.kdenlive: $(FLATPAK_BINARY)
	flatpak --user install org.kde.kdenlive

$(FLATPAK)/org.kde.koko: $(FLATPAK_BINARY)
	flatpak --user install org.kde.koko

$(FLATPAK)/org.kicad.KiCad: $(FLATPAK_BINARY)
	flatpak --user install org.kicad.KiCad

$(FLATPAK)/org.libreoffice.LibreOffice: $(FLATPAK_BINARY)
	flatpak --user install org.libreoffice.LibreOffice

$(FLATPAK)/org.prismlauncher.PrismLauncher: $(FLATPAK_BINARY)
	flatpak --user install org.prismlauncher.PrismLauncher

$(FLATPAK)/org.tenacityaudio.Tenacity: $(FLATPAK_BINARY)
	flatpak --user install org.tenacityaudio.Tenacity

$(FLATPAK)/us.zoom.Zoom: $(FLATPAK_BINARY)
	flatpak --user install us.zoom.Zoom

/home/niko/.gitconfig: niko-corporation-scripts/gitconfig
	$(INSTALL_CONFIG) niko-corporation/scripts/gitconfig ~/.gitconfig
