{...}: {
  services.flatpak.packages = [
    { appId = "com.prusa3d.PrusaSlicer"; origin = "flathub-beta"; }
  ];
}
