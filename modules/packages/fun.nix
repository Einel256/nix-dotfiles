{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    asciiquarium
    cmatrix
    genact
    fortune
    cowsay
    lolcat
    cbonsai
    figlet
    rig
    bsdgames
  ];
}
