{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wget
    aria2
    rsync
    sshfs
    localsend
  ];
}
