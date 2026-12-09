{
  description = "NixOS ASUS Vivobook";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    umbriel.url = "github:noctalia-dev/umbriel/cachix";
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    artcraft.url = "github:ipeglin/artcraft-nix";
    nix-meltype = {
      url = "github:aster-void/nix-meltype";
      inputs.nixpkgs.follows = "nixpkgs";
      };
    zen-browser.url = "github:joegoldin/zen-bonsai-browser";
    luciole.url = "github:noctalia-dev/luciole/cachix";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    nixpkgs-unstable,
    home-manager,
    umbriel,
    noctalia,
    spicetify-nix,
    artcraft,
    nix-cachyos-kernel,
    ...
  }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = {
        inherit inputs umbriel noctalia spicetify-nix artcraft nix-cachyos-kernel;
      };

            modules = [
        ./configuration.nix
        home-manager.nixosModules.default

        {
          nixpkgs.overlays = [
            nix-cachyos-kernel.overlays.pinned
            (final: prev: {
              unstable = import nixpkgs-unstable {
                system = "x86_64-linux";
                config.allowUnfree = true;
              };
            })
          ];

          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;

            extraSpecialArgs = {
              inherit spicetify-nix;
            };

            users.einel256 = import ./modules/home;
          };
        }
      ];
    };
  };
}
