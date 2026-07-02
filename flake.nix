{
  description = "Build my package";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";

    overlay = final: prev: {
      ccacheWrapper = prev.ccacheWrapper.override {
        extraConfig = ''
          export CCACHE_COMPRESS=1
          export CCACHE_DIR="/nix/var/cache/ccache"
          export CCACHE_UMASK=007
          export CCACHE_SLOPPINESS=random_seed
        '';
      };
    };

    pkgs = import nixpkgs {
      inherit system;
    };

    prjoxide = pkgs.callPackage ./prjoxide/prjoxide.nix {};
  in
  {
    packages.${system}.default = prjoxide;
    # packages.${system}.default = pkgs.callPackage ./package.nix {
    #     prjoxide = prjoxide;
    #     architectures = [
    #       "nexus"
    #     ];
    #   };
  };
}
