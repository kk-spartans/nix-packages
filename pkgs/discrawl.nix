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
  version = "0.22.0-unstable-2026-12-08";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "discrawl";
    rev = "ed6da5e6f9c87cfb220eb39b0a4199a253ef4959";
    hash = "sha256-6+0c2xy1NG8/wDLX4W4Hpd6QxNA3H6Cqou4XCrJpBxU=";
  };

  subPackages = [ "cmd/discrawl" ];
  vendorHash = "sha256-0YF2Du2DQYYeqIYL/NbZiqQ5A+wwCUiobn0uF7VQgNU=";

  # Upstream resolves the version from this linker var and falls back to
  # "devel"; without it `discrawl --version` prints "devel".
  ldflags = [
    "-X github.com/openclaw/discrawl/internal/cli.version=${version}"
  ];
}
