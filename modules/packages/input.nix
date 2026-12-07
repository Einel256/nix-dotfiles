{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    qt6Packages.fcitx5-configtool
  ];
}
