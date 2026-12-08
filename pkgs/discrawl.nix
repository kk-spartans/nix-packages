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
  version = "0.22.0-unstable-2026-12-07";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "discrawl";
    rev = "cb39e95d4732bb0368f7afc88293455395c04ffe";
    hash = "sha256-6JUOSYdq4kaXND8Ae0crL1N7zxMyW8TNblLKejoA2ds=";
  };

  subPackages = [ "cmd/discrawl" ];
  vendorHash = "sha256-0YF2Du2DQYYeqIYL/NbZiqQ5A+wwCUiobn0uF7VQgNU=";

  # Upstream resolves the version from this linker var and falls back to
  # "devel"; without it `discrawl --version` prints "devel".
  ldflags = [
    "-X github.com/openclaw/discrawl/internal/cli.version=${version}"
  ];
}
