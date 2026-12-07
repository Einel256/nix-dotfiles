{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    zsh
    zsh-syntax-highlighting
    zsh-autosuggestions
    zsh-completions
    kitty
    tmux
  ];
}
