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
  version = "0.23.0-unstable-2026-12-09";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "discrawl";
    rev = "cf461e5a7bfb9c28e06767295263bf48f4cd18b9";
    hash = "sha256-AeAqXtzjgALUjUx20lSh0y88RiM4G8/iSTmzTtczeqE=";
  };

  subPackages = [ "cmd/discrawl" ];
  vendorHash = "sha256-0YF2Du2DQYYeqIYL/NbZiqQ5A+wwCUiobn0uF7VQgNU=";

  # Upstream resolves the version from this linker var and falls back to
  # "devel"; without it `discrawl --version` prints "devel".
  ldflags = [
    "-X github.com/openclaw/discrawl/internal/cli.version=${version}"
  ];
}
