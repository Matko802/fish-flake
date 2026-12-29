{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    nautilus
    file-roller
    sushi
    ffmpegthumbnailer
    bubblewrap
    libmtp
    rar
    _7zz
  ];

  services.gvfs.enable = true;
}
