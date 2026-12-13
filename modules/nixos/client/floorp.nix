{...}: {
  # Floorp from Flathub (published by upstream Ablaze); floorp-bin was removed from nixpkgs.
  # Kept up to date by the daily auto-update in flatpak.nix.
  services.flatpak.packages = [
    { appId = "one.ablaze.floorp"; origin = "flathub"; }
  ];
}
