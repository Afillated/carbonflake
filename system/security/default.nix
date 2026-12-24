{ pkgs, ... }: {
  imports = [
    ./greetd.nix
    # ./howdy.nix
  ];

  environment.systemPackages = with pkgs; [
    seahorse
  ];
  services.gnome.gnome-keyring.enable = true;

  security.pam.services = {
    greetd.enableGnomeKeyring = true;
    login.enableGnomeKeyring = true;
  };
}
