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
  version = "0.23.0-unstable-2026-12-13";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "discrawl";
    rev = "3c511b556f1a86810b96ec74e201e0c0b2cf6dfa";
    hash = "sha256-vCwgJRmV8IGgwsL/iH5KA5NsEZefCXYpNje65qgIQdk=";
  };

  subPackages = [ "cmd/discrawl" ];
  vendorHash = "sha256-ve4QdTDS+wWSNOhQSvPh9Cp6KTpnY/hm6+GZvdFI9vM=";

  # Upstream resolves the version from this linker var and falls back to
  # "devel"; without it `discrawl --version` prints "devel".
  ldflags = [
    "-X github.com/openclaw/discrawl/internal/cli.version=${version}"
  ];
}
