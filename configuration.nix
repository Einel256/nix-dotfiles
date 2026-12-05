{
  umbriel,
  noctalia,
  spicetify-nix,
... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules

    umbriel.nixosModules.default
    noctalia.nixosModules.default
    spicetify-nix.nixosModules.default
  ];

  system.stateVersion = "26.05";

  home-manager.backupFileExtension = "backup";
}
