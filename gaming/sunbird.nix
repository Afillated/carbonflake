{ pkgs, inputs, ... }:
{
  hjem.extraModules = [ inputs.nixcord.hjemModules.nixcord ];

  hjem.users.carbon.programs.nixcord = {
    enable = true;
    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
      sunbird = {
        themes = {
          midnight = {
            file = ./vesktop-themes/sunbird-midnight.theme.css;
          };
        };
      };
    };
    config.plugins.sunbird = {
      desktop-themes = {
        enable = true;
      };
      clear-urls = {
        enable = true;
      };
      fakenitro = {
        enable = true;
      };
      fix-embeds = {
        enable = true;
      };
      horizontal-server-list = {
        enable = true;
        alignment = "center";
        position = "bottom";
      };
      native-titlebar = {
        enable = true;
      };
      no-ads = {
        enable = true;
      };
      no-f1 = {
        enable = true;
      };
      scroll-speed-fix = {
        enable = true;
      };
    };
  };
}
