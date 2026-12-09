{ pkgs, ... }:

let
  customFonts = pkgs.runCommand "custom-fonts" {} ''
    mkdir -p $out/share/fonts/truetype
    find ${../../fonts} -type f -iname '*.ttf' \
      -exec cp -t $out/share/fonts/truetype {} +
  '';

in
{
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    customFonts
  ];
}
