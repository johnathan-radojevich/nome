{ radojevich, ... }:
{
  radojevich.everywhere.includes = [ radojevich.hledger ];

  radojevich.hledger.hm =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        hledger
        hledger-ui
        hledger-web
      ];
    };

  # hledger-web (the official web UI) served on localhost at login.
  # Port 5050 because hledger-web's default (5000) collides with macOS AirPlay Receiver.
  radojevich.hledger.hmDarwin =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      journal = "${config.home.homeDirectory}/Downloads/main.journal";
    in
    {
      # hledger-web exits if the journal doesn't exist, so make sure there is one.
      home.activation.hledgerJournal = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        [ -e "${journal}" ] || run touch "${journal}"
      '';

      launchd.agents.hledger-web = {
        enable = true;
        config = {
          ProgramArguments = [
            (lib.getExe' pkgs.hledger-web "hledger-web")
            "--serve"
            "--host=127.0.0.1"
            "--port=5050"
            "--file=${journal}"
          ];
          RunAtLoad = true;
          KeepAlive = true;
          StandardOutPath = "${config.home.homeDirectory}/Library/Logs/hledger-web.log";
          StandardErrorPath = "${config.home.homeDirectory}/Library/Logs/hledger-web.log";
        };
      };
    };
}
