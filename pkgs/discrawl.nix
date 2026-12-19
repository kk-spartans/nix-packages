{ pkgs }:
let
  go = pkgs.go_1_27.overrideAttrs (
    finalAttrs: _: {
      version = "1.27.3";
      src = pkgs.fetchurl {
        url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
        hash = "sha256-bndJA1zzYPBrJXXRYup535/ajvZxiJ5cN1+OUHd/Jrs=";
      };
    }
  );
in
(pkgs.buildGoModule.override { inherit go; }) rec {
  pname = "discrawl";
  version = "0.23.0-unstable-2026-12-19";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "discrawl";
    rev = "22ffbef30f18318a33bdb5b5e465b47295e6dedf";
    hash = "sha256-6hRXDKKdYtPDV2IoC1RLzfhJqvLtKeXZ4uCRphdnubA=";
  };

  subPackages = [ "cmd/discrawl" ];
  vendorHash = "sha256-48eM+BMfMutH9V/U9VgqVg55uWoVqsrT8QcVWFo192I=";

  # Upstream resolves the version from this linker var and falls back to
  # "devel"; without it `discrawl --version` prints "devel".
  ldflags = [
    "-X github.com/openclaw/discrawl/internal/cli.version=${version}"
  ];
}
