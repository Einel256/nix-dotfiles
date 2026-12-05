
{ config, pkgs, lib, ... }:

{
  imports = [
    ./spicetify.nix
  ];

  # ─── Home ──────────────────────────────────────────
  home = {
    username = "einel256";
    homeDirectory = "/home/einel256";
    stateVersion = "26.05";
  };

  programs.home-manager.enable = true;

  # ─── Shell ─────────────────────────────────────────
  programs.zsh = {
    enable = true;
    initContent = builtins.readFile ./zshrc;
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  # ─── SSH ───────────────────────────────────────────
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      server = {
        HostName = "100.88.147.80";
        User = "server256";
        IdentityFile = "~/.ssh/id_ed25519";
      };
    };
  };

  # ─── XDG ───────────────────────────────────────────
  xdg = {
    enable = true;

    userDirs = {
      enable = true;
      createDirectories = true;

      desktop = "${config.home.homeDirectory}/desktop";
      documents = "${config.home.homeDirectory}/documents";
      download = "${config.home.homeDirectory}/downloads";
      music = "${config.home.homeDirectory}/music";
      pictures = "${config.home.homeDirectory}/pictures";
      videos = "${config.home.homeDirectory}/videos";
    };

    configFile = {
      "starship.toml".source = ./starship.toml;

      btop.source = ../config/btop;
      cava.source = ../config/cava;
      fastfetch.source = ../config/fastfetch;
      fcitx5.source = ../config/fcitx5;
      htop.source = ../config/htop;
      hypr.source = ../config/hypr;
      hypr-rdp.source = ../config/hypr-rdp;
      kitty.source = ../config/kitty;
      lazygit.source = ../config/lazygit;
      mpd.source = ../config/mpd;
      nvim.source = ../config/nvim;
      noctalia.source = ../config/noctalia;
      rmpc.source = ../config/rmpc;
      yazi.source = ../config/yazi;
      thefuck.source = ../config/thefuck;
      umbriel.source = ../config/umbriel;
    };
  };

  # ─── One-time Directory Migration ─────────────────
  home.activation.migrateUserDirectories =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      set -eu

      migrate_dir() {
        old="$1"
        new="$2"

        if [ -d "$old" ] && [ ! -L "$old" ]; then
          mkdir -p "$new"

          ${pkgs.rsync}/bin/rsync \
            -a \
            --ignore-existing \
            "$old/" "$new/"

          # Remove only when completely empty
          if [ -z "$(ls -A "$old")" ]; then
            rmdir "$old"
          fi
        fi
      }

      migrate_dir "$HOME/ダウンロード" "$HOME/downloads"
      migrate_dir "$HOME/画像" "$HOME/pictures"
      migrate_dir "$HOME/デスクトップ" "$HOME/desktop"
      migrate_dir "$HOME/ドキュメント" "$HOME/documents"
      migrate_dir "$HOME/ビデオ" "$HOME/videos"
      migrate_dir "$HOME/音楽" "$HOME/music"
    '';

  # ─── Home Directory Structure ─────────────────────
  home.activation.createUserDirectories =
    lib.hm.dag.entryAfter [ "migrateUserDirectories" ] ''
      mkdir -p \
        "$HOME/.local/bin" \
        "$HOME/.local/share" \
        "$HOME/.local/state" \
        "$HOME/trpg" \
        "$HOME/projects/personal" \
        "$HOME/projects/systems" \
        "$HOME/projects/programming" \
        "$HOME/projects/experiments" \
        "$HOME/workspace/temporary" \
        "$HOME/workspace/staging" \
        "$HOME/workspace/exports"
    '';
        # ─── Managed Images ────────────────────────────────
  home.activation.copyManagedImages =
    lib.hm.dag.entryAfter [ "createUserDirectories" ] ''
      set -eu

      mkdir -p "$HOME/pictures/avatars"
      mkdir -p "$HOME/pictures/wallpapers"

      ${pkgs.rsync}/bin/rsync -av \
        /etc/nixos/imeges/avatars/ \
        "$HOME/pictures/avatars/"

      ${pkgs.rsync}/bin/rsync -av \
        /etc/nixos/imeges/wallpapers/ \
        "$HOME/pictures/wallpapers/"
    '';
}
