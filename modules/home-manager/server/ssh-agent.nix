{...}: {
  # Headless host: start one persistent ssh-agent and load the key on first
  # login (passphrase asked once per boot), reused by every later shell.
  programs.keychain = {
    enable = true;
    enableZshIntegration = true;
    keys = ["id_ed25519"];
  };
}
