# User packages, grouped by purpose.
{pkgs, ...}: {
  home.packages = with pkgs; [
    # --- CLI tools ---
    tree
    tmux
    btop
    fastfetch
    unzip
    exiftool
    unstable.claude-code
    unstable.codex
    rustup # Is this needed?
    yazi
    unstable.ani-cli
    wl-clipboard
    file

    # --- Development ---
    nodejs
    uv
    ripgrep
    gleam
    beamPackages.erlang # for gleam
    beamPackages.rebar3 # also for gleam
    foundry
    (python3.withPackages (ps:
      with ps; [
        pytest # 61A
        jupyter
        ipyparallel
        numpy
      ]))
    sqlite-interactive
    elan
    poppler-utils # Help claude search PDF's better

    # --- Hyprland desktop ---
    kitty
    symbola
    waybar
    rofi
    hyprlock
    hypridle
    hyprpaper
    rose-pine-hyprcursor
    networkmanagerapplet

    # --- Media keys & audio ---
    playerctl
    brightnessctl
    pavucontrol

    # Video player & fuzzy finder
    mpv
    fzf

    # --- Apps ---
    librewolf
    vesktop
    spotify
    bitwarden-desktop
    dux-files
    vscode
    xournalpp
    localsend
    wootility
    tor-browser

    # --- Games ---
    osu-lazer-bin
    (prismlauncher.override {
      jdks = [jdk25 jdk21 jdk17 jdk8];
    })
    lunar-client
    taisei

    # --- Fonts ---
    nerd-fonts.jetbrains-mono
  ];
}
