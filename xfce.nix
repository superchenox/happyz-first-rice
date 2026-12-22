{ config, pkgs, ... }:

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
    xfce.xfce4-whiskermenu-plugin
    papirus-icon-theme
    bibata-cursors
  ];
}
