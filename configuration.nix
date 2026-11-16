{ config, lib, pkgs, inputs, ... }:

{
  # Imports
  imports = [
    ./hardware-configuration.nix
    ./modules/sddm.nix
  ];

  # Boot and kernel
  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      timeout = 5;

      grub = {
        enable = true;
        device = "nodev";
        efiSupport = true;
        efiInstallAsRemovable = false;
        useOSProber = true;

        theme = pkgs.catppuccin-grub.overrideAttrs (old: {
          postInstall = ''
            ${old.postInstall or ""}
            find $out -type f -name "background.png" -exec cp ${./assets/background.png} {} \;
            find $out -type f -name "logo.png" -delete
            find $out -type f -name "theme.txt" -exec sed -i '/logo/Id' {} \;
          '';
        });
      };
    };

    supportedFilesystems = [ "ntfs" ];
    kernelModules = [ "tcp_bbr" ];

    kernel.sysctl = {
      "net.core.default_qdisc" = "fq";
      "net.ipv4.tcp_congestion_control" = "bbr";
    };
  };

  # Hardware, graphics and Bluetooth
  hardware = {
    bluetooth = {
      enable = true;
      powerOnBoot = false;
    };

    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        intel-media-driver
        vpl-gpu-rt
      ];
    };
  };

  # Network and localization
  networking = {
    hostName = "iodis-nix";
    networkmanager.enable = true;
  };

  time.timeZone = "Asia/Ho_Chi_Minh";

  # User accounts
  users.users.iodis = {
    isNormalUser = true;
    extraGroups = [ "wheel" "gamemode" "libvirtd" ];
    shell = pkgs.fish;
  };

  # Desktop, shell and user applications
  programs = {
    fish.enable = true;

    hyprland = {
      enable = true;
      withUWSM = true;
    };

    niri.enable = true;
    gamemode.enable = true;
    virt-manager.enable = true;

    thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
      ];
    };
  };

  # Input method and fonts
  i18n.inputMethod = {
    enable = false;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      qt6Packages.fcitx5-unikey
      fcitx5-gtk
      kdePackages.fcitx5-qt
    ];
  };

  # Uncomment these variables if you enable fcitx5 and need the environment setup.
  # environment.sessionVariables = {
  #   QT_IM_MODULE = "fcitx";
  #   XMODIFIERS = "@im=fcitx";
  # };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # System services
  services = {
    # Login and desktop integration
    getty.autologinUser = "iodis";
    udisks2.enable = true;
    gvfs.enable = true;
    flatpak.enable = true;
    cloudflare-warp.enable = true;
    xserver.enable = lib.mkForce false;

    # Power management
    power-profiles-daemon.enable = true;
    thermald.enable = true;

    upower = {
      enable = true;
      percentageLow = 25;
      percentageCritical = 5;
      percentageAction = 3;
      criticalPowerAction = "PowerOff";
    };

    # Audio
    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };

    # Virtual devices and session handling
    logind.settings.Login.KillUserProcesses = true;
  };

  systemd.services = {
    ModemManager.enable = false;
    cloudflare-warp.wantedBy = lib.mkForce [ ];
    libvirtd.wantedBy = lib.mkForce [ ];
  };

  security = {
    rtkit.enable = true;
    polkit.enable = true;
  };

  # Virtualization
  virtualisation = {
    libvirtd = {
      enable = true;
      onBoot = "ignore";
      extraConfig = ''
        auth_unix_ro = "none"
        auth_unix_rw = "none"
      '';
    };

    spiceUSBRedirection.enable = true;
  };

  # System packages
  environment.systemPackages = with pkgs; [
    # Terminal and system tools
    alacritty
    btop
    fastfetch
    ttyper
    cava
    cmatrix
    peaclock
    terminal-toys
    snowmachine
    pipes

    # Editors and development
    micro
    git
    vscodium

    # Browser and file management
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    yazi
    file-roller
    unzip

    # Hyprland and Niri ecosystem
    uwsm
    hyprland-qt-support
    hyprpolkitagent
    noctalia-shell

    # Multimedia, desktop utilities and device support
    wireplumber
    brightnessctl
    ntfs3g
    imv
    mpv
    wl-clipboard
    pom
    libnotify
    upower
    grimblast
    cloudflare-warp
    wl-mirror
    playerctl
    mpvScripts.mpris

    # Gaming
    lutris
  ];

  # Nix configuration and system version
  nixpkgs.config.allowUnfree = true;

  nix = {
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
      persistent = true;
    };
  };

  system.stateVersion = "25.05";
}
