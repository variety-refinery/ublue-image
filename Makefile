LOCAL_BIN = /home/niko/.local/bin
CARGO_BIN = /home/niko/.cargo/bin
CARGO = $(CARGO_BIN)/cargo

INSTALL_BINARY = install -D --mode 700 --owner=niko --group=niko
XDG_OPEN = /usr/bin/xdg-open

CARGO_APPS = $(CARGO_BIN)/gifski $(CARGO_BIN)/harper-ls $(CARGO_BIN)/tldr $(CARGO_BIN)/topgrade $(CARGO_BIN)/typst
NIKO_CORPORATION_PROPRIETARY_RUST_SHIT = $(CARGO_BIN)/heartbeat $(CARGO_BIN)/nonsense $(CARGO_BIN)/utag $(CARGO_BIN)/uuidize $(LOCAL_BIN)/fans
NIKO_CORPORATION_SCRIPTS = $(LOCAL_BIN)/do-maintenance $(LOCAL_BIN)/mpd-60 $(LOCAL_BIN)/mpd-70 $(LOCAL_BIN)/mpd-80 $(LOCAL_BIN)/mpd-pause $(LOCAL_BIN)/start-xmrig
MISC_UTILS = $(LOCAL_BIN)/jpegqs $(LOCAL_BIN)/xmrig/xmrig

EVERYTHING = $(CARGO_APPS) $(NIKO_CORPORATION_PROPRIETARY_RUST_SHIT) $(NIKO_CORPORATION_SCRIPTS) $(MISC_UTILS)

deploy: $(EVERYTHING)
	echo "all programs are installed :3"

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
	echo "go install jpegqs"
	$(XDG_OPEN) https://github.com/ilyakurdyukov/jpeg-quantsmooth

$(LOCAL_BIN)/xmrig/xmrig: $(XDG_OPEN)
	echo "go install xmrig"
	$(XDG_OPEN) https://github.com/xmrig/xmrig
