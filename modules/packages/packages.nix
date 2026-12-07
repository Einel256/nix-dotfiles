{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;
  programs.nix-ld.enable = true;
  environment.systemPackages = with pkgs; [
    qt6Packages.fcitx5-configtool

    zsh
    zsh-syntax-highlighting
    zsh-autosuggestions
    zsh-completions

    cava
    zoxide
    eza
    fzf
    kitty
    aria2
    yt-dlp
    audacity
    ffmpeg
    mpc
    rmpc
    mpv
    spotify
    pkgs.nerd-fonts.jetbrains-mono
    vesktop

    codex
    opencode
    qpwgraph

    clock-rs
    rsync
    tree
    btop
    htop
    tldr
    bat
    tmux
    localsend
    pay-respects
    lazygit
    cmake
    ninja
    cargo-watch
    yazi
    efibootmgr

    sshfs
    unzip
    ncdu
    fastfetch
    easyeffects
    neovim
    wget
    git
    ffmpegthumbnailer
    obs-studio
    obsidian

    asciiquarium
    cmatrix
    genact
    fortune
    cowsay
    lolcat
    cbonsai
  ];
}
