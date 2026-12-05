
{ ... }:

{

  services.displayManager.ly = {
    enable = true;
    settings = {
      bigclock = true;
    };
  };

  services.printing.enable = true;

  services.tailscale.enable = true;

  services.mpd.enable = true;

  hardware.bluetooth.enable = true;

  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };
}
