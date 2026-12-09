{ radojevich, ... }:
{
  radojevich.everywhere.includes = [ radojevich.tiling ];
  radojevich.tiling = {
    darwin =
      { pkgs, ... }:
      {
        services.aerospace = {
          enable = false;

          settings = builtins.fromTOML (builtins.readFile ./aerospace.toml);
        };
      };
  };
}
