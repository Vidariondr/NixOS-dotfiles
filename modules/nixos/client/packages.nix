{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    libnotify
    claude-code
  ];
  services.bootvine.enable = true;
}
