{ pkgs, spicetify-nix, ... }:

let
  spicePkgs = spicetify-nix.legacyPackages.${pkgs.system};
in
{
  imports = [
    spicetify-nix.homeManagerModules.spicetify
  ];

  programs.spicetify = {
    enable = true;
    theme = spicePkgs.themes.turntable;
    enabledExtensions = with spicePkgs.extensions; [
      adblockify
      autoSkip
      beautiful-lyrics
      fullAlbumDate
      fullAppDisplay
      shuffle
      hidePodcasts
      playlistIcons
      fullAlbumDate
      history
    ];
  };
}
