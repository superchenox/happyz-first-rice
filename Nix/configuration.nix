{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Grub Bootloader,not systemd-boot
  boot.loader.systemd-boot.enable = false;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.consoleLogLevel = 3;
  boot.kernelParams = [ "quiet" "rd.udev.log_level=3" "rd.systemd.show_status=auto" ]; 
  boot.kernelPackages = pkgs.linuxPackages_7_3;

  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
  };

  # Network
  networking.hostName = "nixos-btw"; # Define your hostname.
  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false;

  # User
  users.users.chenz = {
    isNormalUser = true;
    description = "ChenZ";
    extraGroups = [ "wheel" "networkmanager" ];
  };
  users.users.chenz.shell = pkgs.zsh;
  security.doas = {
  	enable = true;
  	extraRules = [{
  		users = [ "chenz"];
  		keepEnv = true;
  		persist = true;
  	}];
  };
  security.sudo.enable = false;
  # Locales,keyboard,time zones and etc.
  # Time.
  time.timeZone = "America/Sao_Paulo";
  # Locales
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };
  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "br";
    variant = "abnt2";
  };
  console.keyMap = "br-abnt2";

  # Essential Apps
  environment.systemPackages = with pkgs; [
    git
    btop-cuda
    curl
    wget
    file
    unzip
    kitty
    alacritty
    yazi
    bluetui
    xarchiver
    p7zip
    unrar
    busybox
    yt-dlp
    hyfetch
    xclicker
    lz4
    android-tools
    micro
    neovim
  ];
  # Bluetooth
  hardware.bluetooth.enable = true;
  # Hardware and unfree packages
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  nixpkgs.config.allowUnfree = true;
  # DO NOT DELETE!!!!
  zramSwap = {
  	enable = true;
  	algorithm = "zstd";
  	memoryPercent = 100;
  };
  programs.zsh = {
  	enable = true;
  	autosuggestions.enable = true;
  	syntaxHighlighting.enable = true;
  	ohMyZsh = {
  		enable = true;
  		plugins = [ "git" "sudo"];
  		theme = "powerlevel10k/powerlevel10k";
  		customPkgs = [pkgs.zsh-powerlevel10k];
  	};
  	shellAliases = {
  		nix-update =  "doas nixos-rebuild switch";
  		nix-upgrade = "doas nixos-rebuild switch --upgrade";
  		sudo = "doas";
  		edit = "micro";
  	};
  	interactiveShellInit = ''
  	  neowofetch
  	  [[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh
  	'';
  };
  system.stateVersion = "26.11";
}
