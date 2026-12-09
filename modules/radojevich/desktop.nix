{ radojevich, ... }:
{
  radojevich.everywhere.includes = [ radojevich.desktop ];

  radojevich.desktop.darwin =
    { pkgs, ... }:
    {
      system.defaults.dock.persistent-apps = [
        {
          app = "/Applications/Safari.app";
        }
        {
          app = "/System/Applications/Messages.app";
        }
        {
          app = "/System/Applications/FaceTime.app";
        }
        {
          app = "/System/Applications/Mail.app";
        }
      ];

      system.defaults.dock.show-recents = false;
      system.defaults.dock.show-process-indicators = true;
      system.defaults.dock.tilesize = 40;

      homebrew = {
        enable = true;

        taps = [
          "rive-app/tap"
        ];

        casks = [
          "actual"
          "backblaze"
          "claude"
          "codex"
          "docker-desktop"
          "drawio"
          "firefox"
          "istat-menus"
          "microsoft-excel"
          "microsoft-word"
          "mochi"
          "notion"
          "orbstack"
          "parallels"
          "rive-app/tap/rive-cli"
          "texifier"
          "yubico-authenticator"
        ];
      };
    };
}
