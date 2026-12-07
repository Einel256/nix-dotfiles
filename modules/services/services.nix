
{ ... }:

{

  services.displayManager.ly = {
    enable = true;
    settings = {
      bigclock = true;
    };
  };

  services.power-profiles-daemon.enable = false;

  services.printing.enable = true;

  services.tailscale.enable = true;

  services.mpd.enable = true;

  services.fstrim.enable = true;
  services.fwupd.enable = true;

  hardware.bluetooth.enable = true;

  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };


    zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

    boot.kernel.sysctl = {
     "vm.swappiness" = 150;
     "vm.page-cluster" = 0;
     "vm.vfs_cache_pressure" = 100;
     "vm.dirty_ratio" = 10;
     "vm.dirty_background_ratio" = 5;

     "kernel.core_pattern" = "|/run/current-system/sw/bin/false";
  };

  security.pam.loginLimits = [
    { domain = "*"; type = "hard"; item = "core"; value = "0"; }
    { domain = "*"; type = "soft"; item = "core"; value = "0"; }
  ];

  services.auto-cpufreq.enable = true;
  services.auto-cpufreq.settings = {
    battery = {
      governor = "powersave";
      turbo = "never";
    };
    charger = {
      governor = "performance";
      turbo = "auto";
    };
  };

  systemd.services.NetworkManager-wait-online.enable = false;
  systemd.services.systemd-udev-settle.enable = false;

  systemd.coredump.enable = false;
  security.audit.enable = false;

  systemd.oomd.enable = true;

  services.journald.extraConfig = ''
    Storage=volatile
    RuntimeMaxUse=16M
  '';
}
