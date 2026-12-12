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
    librewolf
    # Development
    zed-editor
    # File Manager
    nemo-with-extensions
    # Utils
    # Add your distro utils here
    localsend
    keepassxc
    cryptomator
    bitwarden-desktop
    bitwarden-cli
    protonmail-desktop
    proton-pass
    # App Launcher
    wofi
    rofi
    # Flatpak (add the flathub repo dumbass)
    flatpak
  ];
  services.flatpak.enable = true;
}
