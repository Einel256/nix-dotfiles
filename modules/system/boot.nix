
{ pkgs, ... }:

{

  boot.loader = {
    systemd-boot.enable = false;

    efi.canTouchEfiVariables = true;

    timeout = 10;

    limine = {
      enable = true;
      maxGenerations = 5;
      enableEditor = false;


      style = {
        wallpapers = [
          ../../config/limine/1.png
          ../../config/limine/2.jpg
          ../../config/limine/3.jpg
          ../../config/limine/4.jpg
          ../../config/limine/5.jpg
          ../../config/limine/6.jpg
        ];

        wallpaperStyle = "stretched";

        interface = {
          branding = "NixOS";
          brandingColor = "CF5DFF";

          helpColor = "64DBEE";
          helpColorBright = "CF5DFF";

          helpHidden = true;
        };

        graphicalTerminal = {
          margin = 150;
          marginGradient = 0;
        };
      };

      extraConfig = ''
        verbose: yes
        terse: yes
        remember_last_entry: yes
      '';

      extraEntries = ''
         /Windows Boot Manager
            protocol: efi
            path: boot():/EFI/Microsoft/Boot/bootmgfw.efi
      '';
    };
  };

  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;
}
