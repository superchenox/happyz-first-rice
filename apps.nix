{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Multimedia
    mpv
    vlc
    shotcut
    handbrake
    obs-studio
    # Office and graphics
    libreoffice
    krita
    inkscape
    # Browsers
    tor-browser
    firefox
    # Development
    zed-editor
    # File Manager
    nemo-with-extensions
    # Utils
    #none rn,add your distro utils here
    # App Launcher
    wofi
    # Flatpak (add the flathub repo dumbass)
    flatpak
  ];
  services.flatpak.enable = true;
}
