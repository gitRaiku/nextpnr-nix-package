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

    prjoxide = pkgs.callPackage ./prjoxide/package.nix {};
    prjpeppercorn = pkgs.callPackage ./prjpeppercorn/package.nix {};
    apicula = pkgs.callPackage ./apicula/package.nix {};
  in
  {
    packages.${system}.default = apicula;
    /*
    packages.${system}.default = pkgs.callPackage ./package.nix {
        prjoxide = prjoxide;
        prjpeppercorn = prjpeppercorn;
        # architectures = [ "ice40" "ecp5" "nexus" "generic" "gowin" "ng-ultra" "gatemate" "example" ];
        architectures = [ "gatemate" ];
      };*/
  };
}
