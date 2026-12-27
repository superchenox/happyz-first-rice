{ config, pkgs, ... }:

{
	home.username = "chenz";
	home.homeDirectory = "/home/chenz";
	home.stateVersion = "26.11";
	programs.home-manager.enable = true;
}
