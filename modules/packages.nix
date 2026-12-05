{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    qt6Packages.fcitx5-configtool

    zsh
    zsh-syntax-highlighting
    zsh-autosuggestions
    zsh-completions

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

    codex
    opencode
    qpwgraph

    rsync
    tree
    htop
    tldr
    bat
    tmux
    localsend
    pay-respects
    lazygit
    cargo-watch
    yazi

    unzip
    ncdu
    fastfetch
    cmatrix
    easyeffects
    neovim
    wget
    git
    ffmpegthumbnailer
    obs-studio
    obsidian
  ];
}
