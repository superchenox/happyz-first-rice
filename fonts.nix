{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    space-grotesk
    iosevka
    sono
  ];
}
