{
  description = "Nostr SSR tools";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    zig = {
      url = "github:mitchellh/zig-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, flake-utils, zig }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        overlays = [ zig.overlays.default ];
        pkgs = import nixpkgs {
          inherit system overlays;
        };
        zigPkg = pkgs.zigpkgs."0.15.1";
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = [ zigPkg pkgs.pkg-config ];
        };

        packages.default = pkgs.stdenv.mkDerivation {
          pname = "nostr-ssr";
          version = "0.1.0";
          src = ./.;
          nativeBuildInputs = [ zigPkg pkgs.pkg-config pkgs.cacert ];
          dontConfigure = true;
          buildPhase = ''
            export ZIG_GLOBAL_CACHE_DIR=$TMPDIR/zig-global-cache
            export ZIG_LOCAL_CACHE_DIR=$TMPDIR/zig-cache
            ${zigPkg}/bin/zig build install --prefix $out -Doptimize=ReleaseSafe
          '';
          installPhase = "true";
        };
      });
}
