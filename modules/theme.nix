{ config, pkgs, ... }:
{
  gtk = {
    enable = true; # Bắt buộc bật GTK module trong Home Manager
    iconTheme.name = "besgnulinux-mono-pink";
    gtk3.extraCss = ''
      @define-color theme_selected_bg_color #FF10F0;
      @define-color theme_selected_fg_color #FFFFFF;
      @define-color accent_bg_color #FF10F0;
      @define-color accent_color #FF10F0;

      *::selection {
        background-color: #FF10F0 !important;
        color: #FFFFFF !important;
      }
    '';
    gtk4.extraCss = ''
      @define-color theme_selected_bg_color #FF10F0;
      @define-color theme_selected_fg_color #FFFFFF;
      @define-color accent_bg_color #FF10F0;
      @define-color accent_color #FF10F0;

      *::selection {
        background-color: #FF10F0 !important;
        color: #FFFFFF !important;
      }
    '';
  };
  xdg.dataFile."icons/besgnulinux-mono-pink".source =
    config.lib.file.mkOutOfStoreSymlink "/etc/nixos/assets/besgnulinux-mono-pink";
}
