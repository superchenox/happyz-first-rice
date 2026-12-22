{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    iosevka
    (google-fonts.override {
      fonts = [
        "SpaceGrotesk"
        "Sono"
      ];
    })
  ];
}
