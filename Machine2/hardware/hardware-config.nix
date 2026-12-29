{ pkgs, ... }:
{
  hardware.amdgpu.overdrive.enable = true;
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.lact.enable = true;

  environment.systemPackages = with pkgs; [
    lact
  ];
}
