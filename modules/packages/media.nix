{ pkgs,  ... }:

{
  environment.systemPackages = with pkgs; [
    ffmpeg
    ffmpegthumbnailer
    mpv
    mpc
    rmpc
    cava
    yt-dlp
    audacity
    easyeffects
    qpwgraph
    pwvucontrol
    obs-studio
    spotify
    imv
    zathura
  ];
}
