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
  version = "0.25.2-unstable-2026-12-26";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "discrawl";
    rev = "54fcdb7fd0eb64e789f58ca1c7265df7c05be889";
    hash = "sha256-WZRsBStHgjz+ccRQ3MKDjI+2UTupHYj/+FukSjEj944=";
  };

  subPackages = [ "cmd/discrawl" ];
  vendorHash = "sha256-2WXwMiOdKAVmHRq3Il81oCFNM9a6akdo0quoQLYJv7g=";

  # Upstream resolves the version from this linker var and falls back to
  # "devel"; without it `discrawl --version` prints "devel".
  ldflags = [
    "-X github.com/openclaw/discrawl/internal/cli.version=${version}"
  ];
}
