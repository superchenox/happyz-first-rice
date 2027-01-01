{ config, pkgs, ... }:

{
  programs.niri.enable = true;
  programs.noctalia.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
    ];
    config.niri.default = [ "gnome" "gtk" ];
  };
  security.polkit.enable = true;
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    XCURSOR_THEME = "Bibata-Modern-Ice";
    XCURSOR_SIZE = "24";
  };
  environment.systemPackages = with pkgs; [
    xwayland-satellite
    wl-clipboard
    fuzzel
    bemoji
    wtype
    bibata-cursors
    papirus-icon-theme
    mpvpaper
  ];
  services.displayManager.ly = {
    enable = true;
    settings = {
      animation = "matrix";
      cmatrix_fg = "0x00B8BB26";
      cmatrix_head_col = "0x01EBDBB2";
      bigclock = "en";
      asterisk = "*";
      auth_fails = 3;
    };
  };
}
