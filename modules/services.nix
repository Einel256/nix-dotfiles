{ ... }:

{
  services.printing.enable = true;

  services.tailscale.enable = true;

  services.mpd.enable = true;

  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
 };
}
