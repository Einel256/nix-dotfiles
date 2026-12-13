{ pkgs, inputs, ... }:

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
    brave
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.zen-bonsai-browser-unwrapped
    (pkgs.makeDesktopItem {
      name = "zen-bonsai-browser";
      desktopName = "Zen Bonsai Browser";
      exec = "zen %U";
      terminal = false;
      type = "Application";
      categories = [ "Network" "WebBrowser" ];
      mimeTypes = [
        "text/html"
        "x-scheme-handler/http"
        "x-scheme-handler/https"
      ];
    })
  ];
}
