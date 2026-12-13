{lib, ...}: {
  # Shared Flatpak setup (apps are declared in their own modules, e.g. floorp.nix, prusaslicer.nix)
  services.flatpak = {
    enable = true;
    remotes = lib.mkOptionDefault [{
      name = "flathub-beta"; location = "https://flathub.org/beta-repo/flathub-beta.flatpakrepo";
    }];
    update.onActivation = true;
    update.auto = {
      enable = true;
      onCalendar = "daily";
    };
  };

  systemd.services.flatpak-managed-install-timer = {
    wants = ["network-online.target"];
    after = ["network-online.target"];
  };
}
