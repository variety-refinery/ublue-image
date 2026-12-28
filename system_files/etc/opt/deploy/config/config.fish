fish_add_path --global --path ~/.local/share/flatpak/exports/bin/
fish_add_path --global --path /var/lib/flatpak/exports/bin
fish_add_path --global --path ~/.local/bin
set --global --export ELECTRON_OZONE_PLATFORM_HINT "wayland"
set --global --export GTK_USE_PORTAL "1"
set --global --export EDITOR "nvim"

if status is-interactive
  eval (typst completions fish)
  eval (tailscale completion fish)

  starship init fish | source

  if test "$PWD" = "/var/home/$USER"
    cd
  end

  function fish_user_key_bindings
    fish_default_key_bindings -M insert
    fish_vi_key_bindings --no-erase insert
  end

  function fish_title
    if test (echo -n "$argv" | wc -c) -gt 64
      echo -n "$argv" | head -c 32
      echo -n "…"
      echo -n "$argv" | tail -c 32
    else if test -z "$argv"
      echo "fish"
    else
      echo $argv
    end
  end

  function make-setuid
    run0 chown root:root $argv[1]
    run0 chmod 4511 $argv[1]
  end

  function fish_greeting
    nonsense

    if ffmpeg -hide_banner -encoders 2>/dev/null | grep --quiet --ignore-case ' av2\|libaom-av2\|libavm'
      echo -e "\x1B[1m\x1B[5;32mGREEN ALERT: AV2 SUPPORT DETECTED IN FFMPEG"
    end
  end

  function forward-port
    if test -z "$argv"; or test "$argv[1]" = "--help"
        echo "usage: forward-port <USER> <HOST> <REMOTE PORT> <LOCAL PORT>"
        return
    end

    ssh -NTL $argv[4]:$argv[2]:$argv[3] $argv[1]@$argv[2]
  end

  function with-cover-art
    if test -z "$argv"; or test "$argv[1]" = "--help"
        echo "usage: with-cover-art <AUDIO> <COVER ART> <OUTPUT>"
        return
    end

    ffmpeg -i $argv[1] -i $argv[2] -map 0:a -map 1:v -map_metadata 0 -metadata:s:v "title=cover" -metadata:s:v "comment=Cover (front)" -disposition:v   attached_pic $argv[3]
  end

  function get-time-in
    node -p "(new Intl.DateTimeFormat(\"en-GB\", {timeZone: \"$argv[1]\", timeStyle: \"full\", dateStyle: \"full\"})).format(new Date())"
  end

  set fish_cursor_default block blink
  set fish_cursor_insert line blink
  set fish_cursor_replace_one underscore
  set fish_cursor_replace underscore
  set fish_cursor_external line
  set fish_cursor_visual block

  bind --mode insert ctrl-space accept-autosuggestion
  bind --mode insert \eh backward-char
  bind --mode insert \ej down-or-search
  bind --mode insert \ek up-or-search
  bind --mode insert \el forward-char

  alias c="cargo"
  alias cp="cp --interactive --verbose --reflink=auto"
  alias grep="grep --color=auto"
  alias ip="ip --color=auto"
  alias less="less -R"
  alias ln="ln --interactive"
  alias mv="mv --interactive --verbose"
  alias rm="rm -I"
  alias unzstd="unzstd --rm"
  alias zstd="zstd --rm"

  abbr --add --position=command borg "borg --progress --iec"
  abbr --add --position=command sen "tailscale set --exit-node"
  abbr --add --position=command tstat "tailscale status"
  abbr --add --position=command mkcert "openssl req -x509 -newkey rsa:4096 -keyout private.pem -out certificate.pem -sha256 -days 365 -nodes"

  function __last_history_item
    echo $history[1]
  end
  abbr --add !! --position anywhere --function __last_history_item
  abbr --add --position command unfuck-esp32 "sudo groupadd --system plugdev && sudo usermod -aG plugdev niko"
  abbr --add --set-cursor --position command av1 systemd-inhibit ffmpeg -i % -c:v libsvtav1 -preset 0 -crf 47

  if test -z "$container"
    alias tree="eza --tree --all"
    alias ls="eza --icons=auto"
    alias la="eza --icons=auto --long --all --all"
    alias ll="eza --icons=auto --long"
  end
end

# pnpm
set -gx PNPM_HOME "/home/niko/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end
