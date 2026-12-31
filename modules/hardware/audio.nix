{ ... }:

{
  services.pulseaudio.enable = false;

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;

    alsa = {
      enable = true;
      support32Bit = true;
    };

    pulse.enable = true;
    jack.enable = true;
    wireplumber.enable = true;

    extraConfig.pipewire."99-hires-audio" = {
      "context.properties" = {
        # Let PipeWire negotiate a device-compatible sample rate.
        "default.clock.quantum" = 1024;
        "default.clock.min-quantum" = 256;
        "default.clock.max-quantum" = 8192;
      };
      "stream.properties" = {
        "resample.quality" = 15;
      };
    };

    extraConfig.pipewire-pulse."99-hires-audio" = {
      "stream.properties" = {
        "resample.quality" = 15;
      };
    };

    extraConfig.client."99-hires-audio" = {
      "stream.properties" = {
        "resample.quality" = 15;
      };
    };

    wireplumber.extraConfig = {
      "99-disable-suspend" = {
        "monitor.alsa.rules" = [
          {
            matches = [ { "node.name" = "~alsa_output.*"; } ];
            actions.update-props = {
              "session.suspend-timeout-seconds" = 0;
            };
          }
        ];
      };
      "10-bluez" = {
        "monitor.bluez.properties" = {
          # Prefer aptX when available, then LDAC, while keeping common fallbacks.
          "override.bluez5.codecs" = [ "aptx" "aptx_hd" "aptx_ll" "aptx_ll_duplex" "ldac" "aac" "sbc_xq" "sbc" ];
          "bluez5.enable-sbc-xq" = true;
          "bluez5.enable-msbc" = true;
          "bluez5.enable-hw-volume" = true;
          "bluez5.roles" = [ "a2dp_sink" "a2dp_source" "bap_sink" "bap_source" "hsp_hs" "hsp_ag" "hfp_hf" "hfp_ag" ];
        };
      };
    };
  };
}
