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
    rev = "15555fba5e0418aa4caf863e4533aaf9141e7276";
    hash = "sha256-RY5+2eyFb7cyoUg7bYo5HEyES+ctVZYRF4yX8BopBc4=";
  };

  subPackages = [ "cmd/discrawl" ];
  vendorHash = "sha256-ve4QdTDS+wWSNOhQSvPh9Cp6KTpnY/hm6+GZvdFI9vM=";

  # Upstream resolves the version from this linker var and falls back to
  # "devel"; without it `discrawl --version` prints "devel".
  ldflags = [
    "-X github.com/openclaw/discrawl/internal/cli.version=${version}"
  ];
}
