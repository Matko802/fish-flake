{ pkgs, lib, ... }:
{
  services.wivrn = {
    enable = true;
    openFirewall = true;
    autoStart = false;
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

  users.users."matko".extraGroups = [ "gamemode" ];
  users.users."matko".packages = with pkgs; [
    prismlauncher
    wayvr
    alcom
    unityhub
    mcpelauncher-ui-qt
    itch
    godot
    blockbench
  ];

  environment.systemPackages = with pkgs; [
    mangojuice
    mangohud
    steamcmd
    winetricks
    protontricks
    lutris
    umu-launcher
    faugus-launcher
  ];
}
