{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Multimedia
    mpv
    vlc
    shotcut
    handbrake
    obs-studio
    nuclear
    # Office and graphics
    libreoffice
    krita
    inkscape
    # Browsers
    tor-browser
    ladybird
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
  programs.firefox = {
  	enable = true;
  	languagePacks = [ "en-US"];
  	preferences = {
  		"privacy.resistFingerprinting" = true;
  	};
  	policies = {
  		DisableTelemetry = true;
  		DisableProfileImport = true;
  		DisableFirefoxAccounts = true;
  		DisableFirefoxStudies = true;
  		DisableMasterPasswordCreation = true;
  		DisableProfileRefresh = true;
  		BlockAboutProfiles = true;
  		BlockAboutSupport = true;
  		DontCheckDefaultBrowser = true;
  		DisablePrivateBrowsing = true;
  		profiles.default.search = {
  		    force = true;
  		    default = "ddg";
    	};
    };
  };
  services.flatpak.enable = true;
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;
}
