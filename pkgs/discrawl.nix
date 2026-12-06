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
  version = "0.22.0-unstable-2026-12-06";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "discrawl";
    rev = "a6be5472dbbb5c9220552157fba8ea51394a451f";
    hash = "sha256-R6cesDFzCHDxfO6HUI5qbXzKrYErGIY5YFugz0O0XUA=";
  };

  subPackages = [ "cmd/discrawl" ];
  vendorHash = "sha256-0YF2Du2DQYYeqIYL/NbZiqQ5A+wwCUiobn0uF7VQgNU=";

  # Upstream resolves the version from this linker var and falls back to
  # "devel"; without it `discrawl --version` prints "devel".
  ldflags = [
    "-X github.com/openclaw/discrawl/internal/cli.version=${version}"
  ];
}
