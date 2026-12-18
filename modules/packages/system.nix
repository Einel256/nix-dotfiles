{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    btop
    htop
    powertop
    pciutils
    usbutils
    efibootmgr
    ryzenadj 
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly
    gst_all_1.gst-libav      # plays almost every format via ffmpeg
    gst_all_1.gst-vaapi
  ];
}
