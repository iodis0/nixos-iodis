{ pkgs, ... }:
{
  stylix = {
    enable = true;
    polarity = "dark";
    opacity.terminal = 0.75;
    targets.grub.enable = false;
    base16Scheme = {
      base00 = "0D0015";
      base01 = "1A002B";
      base02 = "320A4D";
      base03 = "633980";
      base04 = "E340C2"; 
      base05 = "FF10F0"; 
      base06 = "FF6EF9"; 
      base07 = "FFFFFF"; 
      base08 = "FF48C4"; 
      base09 = "FFB3D9"; 
      base0A = "7A1CAC"; 
      base0B = "D932D2";
      base0C = "C77DFF";
      base0D = "9D00FF";
      base0E = "FF007F"; 
      base0F = "FF00AA";
    };
    cursor = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
      size = 15;
    };
  };
}
