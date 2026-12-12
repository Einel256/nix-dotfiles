{ pkgs, ... }:

let
  pname = "doki-mod-manager";
  version = "1.8.1";

  src = pkgs.fetchurl {
    url = "https://github.com/BKunzite/DokiModManager/releases/download/${version}-release/Kunzite_Doki_Doki_Mod_Manager-x86_64.AppImage";
    hash = "sha256-LwY10re/thU+MswaBy7m83aNAOgFfrbFM0+j7UFmF+8=";
  };

  appimageContents = pkgs.appimageTools.extractType2 {
    inherit pname version src;
  };

  # App expects writable <exe dir>/../.dokimodmanager (i.e. usr/.dokimodmanager).
  # The mountpoint must exist inside the extracted store path so bwrap can bind over it.
  appimageContentsWithDataDir = pkgs.runCommand "${pname}-${version}-extracted-writable" { } ''
    cp -a ${appimageContents} $out
    chmod -R u+w $out
    mkdir -p $out/usr/.dokimodmanager
  '';
in
pkgs.appimageTools.wrapAppImage {
  inherit pname version;
  src = appimageContentsWithDataDir;

  # App writes logs/state to <exe dir>/.dokimodmanager (read-only in Nix store).
  chdirToPwd = false;
  extraPreBwrapCmds = ''
    export WEBKIT_DISABLE_COMPOSITING_MODE=1
    mkdir -p "''${XDG_DATA_HOME:-$HOME/.local/share}/doki-mod-manager"
  '';
  extraBwrapArgs = [
    ''--bind "''${XDG_DATA_HOME:-$HOME/.local/share}/doki-mod-manager" ${appimageContentsWithDataDir}/usr/.dokimodmanager''
    ''--chdir "''${HOME:-/tmp}"''
  ];

  extraInstallCommands = ''
    install -m 444 -D ${appimageContents}/*.desktop -t $out/share/applications || true
    substituteInPlace $out/share/applications/*.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=${pname}' || true
  '';

  meta = with pkgs.lib; {
    description = "Kunzite Doki Doki Mod Manager";
    homepage = "https://github.com/BKunzite/DokiModManager";
    license = licenses.asl20;
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
