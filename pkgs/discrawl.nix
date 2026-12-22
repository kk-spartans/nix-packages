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
  version = "0.25.0-unstable-2026-12-22";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "discrawl";
    rev = "52d16de2916fc57aa44fdfbdedde38869986f59f";
    hash = "sha256-dQGeocaYsKZRQ6fYI2j0uAik8hhsJwKGlRqPOes2tSo=";
  };

  subPackages = [ "cmd/discrawl" ];
  vendorHash = "sha256-IDKHHd8uxkHCSBIZ3exdyhdc0peWma6LHTkheFmMoj8=";

  # Upstream resolves the version from this linker var and falls back to
  # "devel"; without it `discrawl --version` prints "devel".
  ldflags = [
    "-X github.com/openclaw/discrawl/internal/cli.version=${version}"
  ];
}
