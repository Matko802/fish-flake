{ pkgs, inputs, lib, config, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./disk/disk-config.nix
    ./fonts/fonts-config.nix
    ./nh/nh-config.nix
    ./fish/fish-config.nix
    ./Starship/starship-config.nix
    ./kitty/kitty-config.nix
    ./mpv/mpv-config.nix
    ./helix/helix-config.nix
    ./nautilus/nautilus-config.nix
    ./desktop/niri/niri-config.nix
    ./desktop/theme/gtk/gtk-config.nix
    ./desktop/theme/qtengine/qtengine-config.nix
    ./virtualization/kvm/kvm-config.nix
    ./gpu-screen-recorder/gsr-config.nix
    ./gaming/amd-gaming-config.nix
    ./mchose/mchose-config.nix
    ./udev/udev-config.nix
  ];

  services.sharkshell = {
    enable = true;
  };

  networking.hostName = "fishy";

  boot.loader.limine.enable = true;
  boot.loader.timeout = 2;
  boot.loader.limine.maxGenerations = 25;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelModules = [ "i2c-dev" "i2c-piix4" ];
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-x86_64-v3;

  services.wivrn = {
    enable = true;
    openFirewall = true;
    autoStart = true;
    steam.importOXRRuntimes = true;
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    extraCompatPackages = with pkgs; [ proton-cachyos proton-ge-bin ];
  };

  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  programs.kdeconnect.enable = true;
  services.udisks2.enable = true;
  services.fwupd.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;
  security.pam.services.login.enableGnomeKeyring = true;
  programs.dconf.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.flatpak.enable = true;

  # Fish
  programs.fish.enable = true;

  networking.networkmanager.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false;
  services.journald.settings.Journal = {
    SystemMaxUse = "1G";
    SystemMaxFileSize = "100M";
  };

  # Timezone
  time.timeZone = "Europe/Bratislava";
  i18n.defaultLocale = "sk_SK.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "sk_SK.UTF-8";
    LC_IDENTIFICATION = "sk_SK.UTF-8";
    LC_MEASUREMENT = "sk_SK.UTF-8";
    LC_MONETARY = "sk_SK.UTF-8";
    LC_NAME = "sk_SK.UTF-8";
    LC_NUMERIC = "sk_SK.UTF-8";
    LC_PAPER = "sk_SK.UTF-8";
    LC_TELEPHONE = "sk_SK.UTF-8";
    LC_TIME = "sk_SK.UTF-8";
  };


  # Login screen
  services.displayManager.ly.enable = true;

  # Fuck X11 Stuff
  services.xserver.enable = false;
  services.xserver.xkb = {
    layout = "sk";
    variant = "qwerty";
  };

  # Configure console keymap
  console.keyMap = "sk-qwerty";

  # Printing: CUPS with HP (hplip) drivers
  services.printing = {
    enable = true;
    drivers = with pkgs; [ hplip hplipWithPlugin ];
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.hplipWithPlugin ];
  };

  # Root login
  security.doas = {
      enable = true;
      extraRules = [
        {
          users = [ "matko" ];
          persist = true;
          keepEnv = true;
        }
      ];
    };
  security.sudo.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

  # User account
  users.users."matko" = {
    isNormalUser = true;
    description = "Matko";
    shell = pkgs.fish;
    extraGroups = [ "networkmanager" "wheel" "i2c" ];
    packages = with pkgs; [
      supertuxkart
      audacity
      qbittorrent
      telegram-desktop
      ruwa
      prismlauncher
      helium
      kdePackages.kate
      mpv
      yt-dlp
      sharkvis
      shark-scrp
      jefetch
      fetch
      fastfetch
      pear-desktop
      godot
      baobab
      uv
      ffmpeg-full
      wayvr
      alcom
      unityhub
      mcpelauncher-ui-qt
      obsidian
      krita
      gimp
      inkscape
      blender
      blockbench
      lmms
      lynx-share
      anker-launcher
      pandora-launcher
      rootapp
      g3m
      metrolist-kmp-flake
      horizon-launcher
      onlyoffice-desktopeditors
      itch
      element-desktop
      inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
      seahorse
    ];
  };

  # Allow packages that are not free
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.permittedInsecurePackages = [
    "ventoy-1.1.18"
  ];

  documentation.info.enable = false;

  # List packages installed in system profile. To search, run:
  environment.systemPackages = with pkgs; [
    pkgs.openrgb-with-all-plugins
    quickshell
    opencode-manager
    bun
    dotnet-sdk_8
    mangojuice
    mangohud
    fuse
    git
    nodejs
    python3
    clang-tools
    vesktop
    discord
    usbutils
    p7zip
    appimage-run
    bazaar
    warehouse
    rpi-imager
    steamcmd
    btop
    starship
    wineWow64Packages.stagingFull
    winetricks
    protontricks
    proton-vpn
    lutris
    unzip
    gnome-calculator
    gparted
    umu-launcher
    faugus-launcher
    setxkbmap
    android-tools
    papirus-icon-theme
    adwaita-icon-theme
    sound-theme-freedesktop
    ventoy
    kitty
    zed-editor
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  hardware.i2c.enable = true;

  services.hardware.openrgb = {
    enable = true;
    motherboard = "amd";
    package = pkgs.openrgb-with-all-plugins;
    startupProfile = "case-rgb";
  };

  programs.nix-ld.enable = true;
  systemd.oomd.enable = true;
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "prohibit-password";
      PasswordAuthentication = true;
    };
  };
  programs.mosh = {
      enable = true;
    };
  services.logind.settings.Login = {
    HandlePowerKey = "ignore";
  };
  # Custom DNS
  services.resolved = {
    enable = true;
    settings = {
      Resolve = {
        DNS = "9.9.9.9 149.112.112.112 1.1.1.2 1.0.0.2";
        DNSSEC = "true";
        DNSOverTLS = "true";
        Domains = "~.";
        IgnoreCarrierDNS = "yes";
      };
    };
  };

  system.stateVersion = "26.05";
}
