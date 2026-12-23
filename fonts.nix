{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    nerd-fonts.iosevka
    (google-fonts.override {
      fonts = [
        "SpaceGrotesk"
        "Sono"
      ];
    })
  ];
}
