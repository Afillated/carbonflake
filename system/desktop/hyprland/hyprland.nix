{ pkgs, inputs, ... }:
let
  grimblast = inputs.hyprland-contrib.packages.${pkgs.stdenv.hostPlatform.system}.grimblast;
  # for hyprland-git
  hyprland = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
  hypr-xdg = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
in

{

  programs.hyprland = {
    enable = true;
    # for hyprland-git
    package = hyprland;
    portalPackage = hypr-xdg;
    xwayland.enable = true;
  };

  environment.systemPackages = with pkgs; [
    hyprpicker
    hyprland-qt-support
    hyprcursor
    hyprshot
    grimblast
    hypridle
    hyprtoolkit
    hyprshutdown
  ];

  environment.sessionVariables = {
    HYPRCURSOR_THEME = "Bibata-Modern-Classic";
    HYPRCURSOR_SIZE = "32";
  };

  hjem.users.carbon.files = {
    ".config/hypr/hyprland.lua".source = ./hyprland.lua;
    ".config/hypr/rules.lua".source = ./rules.lua;
    ".config/hypr/binds.lua".source = ./binds.lua;
    ".config/hypr/hypridle.conf".source = ./hypridle.conf;
  };
}
