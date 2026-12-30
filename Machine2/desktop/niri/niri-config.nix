{ config, lib, pkgs, ... }: {
  config = {
    programs.niri.enable = true;
    programs.sharkshell.enable = true;

    environment.systemPackages = with pkgs; [
      xwayland-satellite
      satty
    ];

    systemd.user.services.niri = {
      overrideStrategy = "asDropin";
      serviceConfig.OOMPolicy = "continue";
    };

    systemd.tmpfiles.rules = [
      "d ${config.users.users.matko.home}/.config 0755 ${config.users.users.matko.name} users -"
      "L+ ${config.users.users.matko.home}/.config/niri - - - - ${./config}"
    ];
  };
}
