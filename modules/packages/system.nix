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
  ];
}
