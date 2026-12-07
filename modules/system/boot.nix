
{ pkgs, ... }:

{
  # ─── Bootloader ──────────────────────────────────────

  boot.loader = {
    systemd-boot.enable = false;

    efi.canTouchEfiVariables = true;

    timeout = 10;

    limine = {
      enable = true;
      maxGenerations = 5;
      enableEditor = false;

      # ─── Appearance ──────────────────────────────────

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

      # ─── Additional Configuration ────────────────────

      extraConfig = ''
        verbose: yes
        terse: yes
        remember_last_entry: yes
      '';

      # ─── Windows Boot Entry ──────────────────────────

      extraEntries = ''
         /Windows Boot Manager
            protocol: efi
            path: boot():/EFI/Microsoft/Boot/bootmgfw.efi
      '';
    };
  };

  # ─── Linux Kernel ───────────────────────────────────

  boot.kernelPackages = pkgs.linuxPackages_latest;
}
