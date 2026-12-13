{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    lazygit
    neovim
    cmake
    ninja
    cargo-watch
    nil
    nixfmt-rfc-style
    codex
    opencode
    nodejs
    python3
    nvd
    nix-output-monitor
  ];
}
