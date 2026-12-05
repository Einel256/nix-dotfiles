{ pkgs, ... }:

{
  users.users."einel256" = {
    isNormalUser = true;

    home = "/home/einel256";
    createHome = true;

    shell = pkgs.zsh;
    description = "einel256";

    extraGroups = [
      "networkmanager"
      "wheel"
    ];

    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
  };
}
