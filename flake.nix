{
  description = "opi-quarto-templates";

  inputs = {
    opi.url = "github:openjusticeok/flakes";
    nixpkgs.follows = "opi/nixpkgs";
    flake-parts.follows = "opi/flake-parts";
  };

  outputs = inputs @ {
    opi,
    flake-parts,
    ...
  }:
    flake-parts.lib.mkFlake {inherit inputs;} {
      # The platforms opi supports, straight from the opi flake.
      inherit (opi.lib) systems;

      imports = [opi.flakeModules.default];

      # The org environment is already in every shell — R, the toolchain,
      # quarto, positron, and the standard R set (dplyr, tidyr, targets, arrow,
      # pointblank, readxl, qs2 and the ojo packages). List only what this
      # project adds, by CRAN name.
      perSystem = {...}: {
        opi.shells.default = {};
      };
    };
}
