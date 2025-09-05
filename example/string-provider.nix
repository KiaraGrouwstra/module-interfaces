# SPDX-License-Identifier: EUPL-1.2
/**
  A sample provider for the interface for generated strings
*/
{
  lib,
  pkgs,
  config,
  ...
}:
let
  inherit (lib) mkOption types;
in
{
  options.string-provider = mkOption {
    type = config.interfaces.repeat-character.provider;
    default = input: provider: {
      inherit input; # sorry, boilerplate (for type safety)
      output.string =
        with lib;
        concatStringsSep "" (genList (_: provider.config.input.character) provider.config.input.length);
      files.hello =
        let
          drv = pkgs.writeText "hello world" "i hereby exist!";
          # evaluating `pathExists` on the derivation actually makes it exist!
          status = if (builtins.pathExists drv) then "done" else "failed";
        in
        builtins.trace "manifesting file ${drv.outPath}: ${status}" drv;
    };
  };
}
