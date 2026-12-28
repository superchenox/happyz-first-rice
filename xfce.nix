{ config, lib, pkgs, ... }:

{
  services.xserver = {
    enable = true;
    desktopManager = {
      xterm.enable = false;
      xfce.enable = true;
    };
    displayManager.lightdm.enable = true;
  };
  services.displayManager.defaultSession = "xfce";

  environment.systemPackages = with pkgs; [
    xfce4-whiskermenu-plugin
    papirus-icon-theme
    bibata-cursors
    xwinwrap
  ];
  environment,xfce.excludePackages = with pkgs; [
    xfdesktop
  ];
  programs.thunar.enable = lib.mkForce false;
}
