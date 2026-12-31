
{ config, pkgs, lib, ... }:

{
  imports = [
    ./spicetify.nix
    ./umbriel.nix
    ./doki-mod-manager.nix
  ];

  # ─── Home ──────────────────────────────────────────
  home = {
    username = "einel256";
    homeDirectory = "/home/einel256";
    stateVersion = "26.05";
  };


  # ─── Qt ──────────────────────────────────────────────
  home.packages = with pkgs; [
    kdePackages.knewstuff
    python313Packages.kde-material-you-colors
  ];

  home.sessionVariables = {
  QT_QPA_PLATFORMTHEME = "kde";
  };

  # Keep npm global installs out of the read-only /nix/store.
  home.sessionPath = [ "${config.home.homeDirectory}/.local/npm/bin" ];
  home.file.".npmrc".text = ''
    prefix=${config.home.homeDirectory}/.local/npm
  '';

  # ─── Shell ─────────────────────────────────────────
  programs.zsh = {
    enable = true;
    initContent = builtins.readFile ./zshrc;
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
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
      publicShare = "${config.home.homeDirectory}/public";
      templates = "${config.home.homeDirectory}/templates";
      videos = "${config.home.homeDirectory}/videos";
    };

    configFile = {
      "starship.toml".source = ./starship.toml;

      hypr.source = ../../config/hypr;
      hypr-rdp.source = ../../config/hypr-rdp;
      mpd.source = ../../config/mpd;
      nvim.source = ../../config/nvim;
      noctalia.source = ../../config/noctalia;
      rmpc.source = ../../config/rmpc;
      yazi.source = ../../config/yazi;

      # Umbriel
      "umbriel/config.toml".source = ../../config/umbriel/config.toml;
      "umbriel/outputs.toml".source = ../../config/umbriel/outputs.toml;
      "umbriel/cfg/animation.toml".source = ../../config/umbriel/cfg/animation.toml;
      "umbriel/cfg/appearance.toml".source = ../../config/umbriel/cfg/appearance.toml;
      "umbriel/cfg/autostart.toml".source = ../../config/umbriel/cfg/autostart.toml;
      "umbriel/cfg/events.toml".source = ../../config/umbriel/cfg/events.toml;
      "umbriel/cfg/hot-corners.toml".source = ../../config/umbriel/cfg/hot-corners.toml;
      "umbriel/cfg/input.toml".source = ../../config/umbriel/cfg/input.toml;
      "umbriel/cfg/layer-rule.toml".source = ../../config/umbriel/cfg/layer-rule.toml;
      "umbriel/cfg/layout.toml".source = ../../config/umbriel/cfg/layout.toml;
      "umbriel/cfg/outputs.toml".source = ../../config/umbriel/cfg/outputs.toml;
      "umbriel/cfg/overview.toml".source = ../../config/umbriel/cfg/overview.toml;
      "umbriel/cfg/rules.toml".source = ../../config/umbriel/cfg/rules.toml;
      "umbriel/cfg/workspaces.toml".source = ../../config/umbriel/cfg/workspaces.toml;
      "umbriel/scripts".source = ../../config/umbriel/scripts;


      "kitty/kitty.conf".source =
          ../../config/kitty/kitty.conf;
      "kitty/search.py".source =
          ../../config/kitty/search.py;
       "kitty/scroll_mark.py".source =
          ../../config/kitty/scroll_mark.py;

       # CAVA
"cava/config".source = ../../config/cava/config;

# Shaders
"cava/shaders/bar_spectrum.frag".source = ../../config/cava/shaders/bar_spectrum.frag;
"cava/shaders/eye_of_phi.frag".source = ../../config/cava/shaders/eye_of_phi.frag;
"cava/shaders/northern_lights.frag".source = ../../config/cava/shaders/northern_lights.frag;
"cava/shaders/orion_circle.frag".source = ../../config/cava/shaders/orion_circle.frag;
"cava/shaders/orion_circle_rotate.frag".source = ../../config/cava/shaders/orion_circle_rotate.frag;
"cava/shaders/orion_saturn_core.frag".source = ../../config/cava/shaders/orion_saturn_core.frag;
"cava/shaders/orion_saturn_subring.frag".source = ../../config/cava/shaders/orion_saturn_subring.frag;
"cava/shaders/pass_through.vert".source = ../../config/cava/shaders/pass_through.vert;
"cava/shaders/spectrogram.frag".source = ../../config/cava/shaders/spectrogram.frag;
"cava/shaders/winamp_line_style_spectrum.frag".source = ../../config/cava/shaders/winamp_line_style_spectrum.frag;

# Static themes
"cava/themes/solarized_dark".source = ../../config/cava/themes/solarized_dark;
"cava/themes/tricolor".source = ../../config/cava/themes/tricolor;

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
      migrate_dir "$HOME/公開" "$HOME/public"
    '';

  # ─── Home Directory Structure ─────────────────────
  home.activation.createUserDirectories =
    lib.hm.dag.entryAfter [ "migrateUserDirectories" ] ''
      mkdir -p \
        "$HOME/.local/bin" \
        "$HOME/.local/share" \
        "$HOME/.local/state" \
        "$HOME/trpg" \
        "$HOME/server" \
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
        /etc/nixos/images/avatars/ \
        "$HOME/pictures/avatars/"

      ${pkgs.rsync}/bin/rsync -av \
        /etc/nixos/images/wallpapers/ \
        "$HOME/pictures/wallpapers/"
    '';

}
