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
  version = "0.23.0-unstable-2026-12-17";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "discrawl";
    rev = "9b08d51085890a3f308ca0ce316a1d70f800a254";
    hash = "sha256-dxJRaWOlHrbIXP6VDp5Ax6Wb0fEaJXmC57JZh3M8r0Q=";
  };

  subPackages = [ "cmd/discrawl" ];
  vendorHash = "sha256-ve4QdTDS+wWSNOhQSvPh9Cp6KTpnY/hm6+GZvdFI9vM=";

  # Upstream resolves the version from this linker var and falls back to
  # "devel"; without it `discrawl --version` prints "devel".
  ldflags = [
    "-X github.com/openclaw/discrawl/internal/cli.version=${version}"
  ];
}
