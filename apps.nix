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
    librewolf
    # Development
    zed-editor
    # File Manager
    nemo-with-extensions
    # Utils
    # Add your distro utils here
    localsend
    bitwarden-desktop
    bitwarden-cli
    protonmail-desktop
    proton-pass
    # Flatpak (add the flathub repo dumbass)
    flatpak
  ];
  services.flatpak.enable = true;
}
