{
  description = "atlas621, a t-SNE map of e621's tags";

  inputs.ci.url = "github:tetra-fox/ci";

  outputs = {ci, ...}: {
    devShells = ci.lib.eachSystem ci.lib.systems (pkgs: let
      web = with pkgs; [
        nodejs_26
        pnpm
      ];
    in {
      default = pkgs.mkShell {
        packages =
          web
          ++ [
            (ci.lib.toolchain pkgs ./rust-toolchain.toml)
            pkgs.just
            pkgs.git
          ];
      };

      # what a deploy builds the site with, without the rust toolchain
      web = pkgs.mkShellNoCC {packages = web;};
    });

    formatter = ci.formatter;
  };
}
