{ pkgs, ... }:

let
  doki-mod-manager = pkgs.callPackage ../packages/doki-mod-manager.nix { };
in
{
  home.packages = [ doki-mod-manager ];

  xdg.desktopEntries.doki-mod-manager = {
    name = "Kunzite's Doki Doki Mod Manager";
    genericName = "Doki Doki Mod Manager";
    exec = "doki-mod-manager %U";
    terminal = false;
    categories = [ "Game" "Utility" ];
    comment = "Mod manager for Doki Doki Literature Club";
    startupNotify = true;
  };
}
