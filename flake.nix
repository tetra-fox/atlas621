{
  description = "atlas621, a t-SNE map of e621's tags";

  inputs.devkit.url = "github:tetra-fox/devkit";

  outputs = {devkit, ...}: {
    devShells = devkit.lib.eachSystem devkit.lib.systems (pkgs: let
      web = with pkgs; [
        nodejs_26
        pnpm
      ];
    in {
      default = pkgs.mkShell {
        packages =
          web
          ++ [
            (devkit.lib.toolchain pkgs ./rust-toolchain.toml)
            pkgs.just
            pkgs.git
          ];
      };

      # what a deploy builds the site with, without the rust toolchain
      web = pkgs.mkShellNoCC {packages = web;};
    });

    formatter = devkit.formatter;
  };
}
