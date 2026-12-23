{ inputs, ... }:

{
  imports = [ inputs.protonvpn-next-flake.nixosModules.default ];

  services.pvpn-next = {
    enable = true;
    users = [ "matko" ];
  };
}
