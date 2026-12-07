{ inputs, pkgs, ... }:

{
  nixpkgs.overlays = [ inputs.nix-meltype.overlays.default ];

  # ─── Timezone ──────────────────────────────────────
  time.timeZone = "Asia/Tokyo";

  # ─── Locale ────────────────────────────────────────
  i18n = {
    defaultLocale = "en_US.UTF-8";

    extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };
  };

  # ─── Input Method ──────────────────────────────────
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";

     fcitx5.addons = [
      pkgs.fcitx5-mozc
      pkgs.fcitx5-gtk
      pkgs.fcitx5-meltype
    ];

    fcitx5.waylandFrontend = true;
  };

  environment.sessionVariables = {
    GTK_IM_MODULE = "fcitx";
    QT_IM_MODULE = "fcitx";
    XMODIFIERS = "@im=fcitx";
  };
}
