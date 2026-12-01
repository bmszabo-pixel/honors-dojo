{ pkgs, ... }:
{
  home.username = "root";
  home.homeDirectory = "/root";
  home.stateVersion = "24.05";
  home.file."managed.txt".text = "managed by home-manager";
}
