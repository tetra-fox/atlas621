{
  description = "atlas621, a t-SNE map of e621's tags";

  inputs.ci.url = "github:tetra-fox/ci";

  outputs = {ci, ...}: {
    devShells = ci.lib.eachSystem ci.lib.systems (pkgs: {
      default = pkgs.mkShell {
        packages = with pkgs; [
          (ci.lib.toolchain pkgs ./rust-toolchain.toml)
          nodejs_24
          pnpm
          just
          git
        ];
      };
    });

    formatter = ci.formatter;
  };
}
