{
  inputs,
  umbriel,
  noctalia,
  spicetify-nix,
  artcraft,
... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules

    umbriel.nixosModules.default
    noctalia.nixosModules.default
    inputs.luciole.nixosModules.default
    spicetify-nix.nixosModules.default
    artcraft.nixosModules.default
  ];

  system.stateVersion = "26.05";

  home-manager.backupFileExtension = "backup";

  programs.artcraft.enable = true;

  programs.luciole.enable = true;
  services.gvfs.enable = true;

}
