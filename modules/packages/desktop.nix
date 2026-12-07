{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wl-clipboard
    grim
    slurp
    swappy
    brightnessctl
    playerctl
    libnotify
    clock-rs
    fastfetch
    obsidian
    vesktop
  ];
}
