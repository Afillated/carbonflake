{ pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [
    (yazi.override {
      _7zz = _7zz-rar; # Support for RAR extraction
    })
    mediainfo
    ffmpegthumbnailer
    trash-cli
  ];

  hjem.users.carbon = {
    rum.programs.yazi = {
      enable = true;
      settings = {
        plugin = {
          prepend_previewers = [
            {
              mime = "{audio,video,image}/*";
              run = "mediainfo";
            }
            {
              mime = "application/subrip";
              run = "mediainfo";
            }
          ];
          prepend_preloaders = [
            {
              mime = "{audio,video,image}/*";
              run = "mediainfo";
            }
            {
              mime = "application/subrip";
              run = "mediainfo";
            }
          ];
        };
      };

      keymap.mgr.prepend_keymap = [
        {
          on = [
            "R"
            "b"
          ];
          run = "plugin recycle-bin";
          desc = "Open recycle bin";
        }
      ];
    };

    xdg.config.files = {
      "yazi/plugins/full-border.yazi".source = pkgs.yaziPlugins.full-border;
      "yazi/plugins/mediainfo.yazi".source = pkgs.yaziPlugins.mediainfo;
      "yazi/plugins/recycle-bin.yazi".source = pkgs.yaziPlugins.recycle-bin;

      "yazi/init.lua".text = ''
        require("full-border"):setup({
          set = ui.Border.ROUNDED,
        })
        require("recycle-bin"):setup()
      '';
    };
  };
}
