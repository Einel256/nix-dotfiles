{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    zoxide
    eza
    fzf
    ripgrep
    fd
    jq
    bat
    tree
    yazi
    ncdu
    tldr
    pay-respects
    nix-index
    comma
  ];
}
