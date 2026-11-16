{ pkgs, ... }:

{  
  programs.caelestia = {
    enable = true;
    systemd.enable = false;
    cli.enable = true;
  };
  
  programs.java = {
    enable = true;
    package = pkgs.jdk21;
  };

  programs.git = {
    enable = true;
    settings.user.name = "iodis";
    settings.user.email = "iodis@example.com";
  };

  programs.mpv = {
    enable = true;
    scripts = [ pkgs.mpvScripts.mpris ];
  };

  xdg.desktopEntries = {
    micro-kitty = {
      name = "Micro (kitty)";
      genericName = "Text Editor";
      exec = "kitty --title micro -e micro %F";
      terminal = false;
      categories = [ "Utility" "TextEditor" ];
      mimeType = [ "text/plain" ];
    };
    prismlauncher = {
      name = "Prism Launcher";
      genericName = "Minecraft";
      exec = "appimage-run /home/iodis/Downloads/PrismLauncher.AppImage";
      terminal = false;
      categories = [ "Game" ];
    };
    vi-ime = {
      name = "Vi-ime";
      genericName = "Vietnamese Input Method";
      exec = "appimage-run /home/iodis/Downloads/vi-ime.AppImage";
      terminal = false;
      categories = [ "Utility" ];
    };
    concat = {
          name = "Con mèo";
          genericName = "Video Editor";
          exec = "appimage-run /home/iodis/Downloads/Concat.AppImage";
          terminal = false;
          categories = [ "Utility" ];
        };
  };
  home.packages = [ pkgs.libayatana-appindicator ];
  home.sessionVariables.LD_LIBRARY_PATH =
    "${pkgs.libayatana-appindicator}/lib:$LD_LIBRARY_PATH";

  xdg.mimeApps = {
    enable = true;
    defaultApplications."text/plain" = "micro-kitty.desktop";
  };
}
