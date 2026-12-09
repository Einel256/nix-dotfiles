{ lib, ... }:

let
  apps = builtins.fromTOML (builtins.readFile ../../config/umbriel/apps.toml);
  keybindsTemplate = builtins.readFile ../../config/umbriel/cfg/keybinds.toml;

  replacements = {
    "@terminal@" = apps.terminal;
    "@browser@" = apps.browser;
    "@fileManager@" = apps.file_manager;
    "@editor@" = apps.editor;
    "@settings@" = apps.settings;
    "@systemMonitor@" = apps.system_monitor;
    "@audioMixer@" = apps.audio_mixer;
  };

  names = builtins.attrNames replacements;
  values = map (n: replacements.${n}) names;
in
{
  # 旧構成で cfg をディレクトリ丸ごとsymlinkしていた場合、個別ファイル管理に切り替えるため実ディレクトリへ戻す
  home.activation.fixUmbrielCfgDir =
    lib.hm.dag.entryBefore [ "checkLinkTargets" ] ''
      if [ -L "$HOME/.config/umbriel/cfg" ]; then
        rm "$HOME/.config/umbriel/cfg"
      fi
    '';

  xdg.configFile."umbriel/cfg/keybinds.toml".text =
    builtins.replaceStrings names values keybindsTemplate;
}
