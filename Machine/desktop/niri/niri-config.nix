{ config, lib, pkgs, ... }: {
  config = {
    programs.niri.enable = true;
    services.sharkshell.enable = true;

    environment.systemPackages = with pkgs; [
      wl-clipboard
      xwayland-satellite
      satty
      libnotify
      cliphist
      hyprpicker
      snixembed
    ];

    systemd.tmpfiles.rules = [
      "d ${config.users.users.matko.home}/.config 0755 ${config.users.users.matko.name} users -"
      "L+ ${config.users.users.matko.home}/.config/niri - - - - ${./config}"
    ];
  };
}
