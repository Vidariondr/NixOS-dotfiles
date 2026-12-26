{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    libnotify
  ];
  services.bootvine.enable = true;
}
