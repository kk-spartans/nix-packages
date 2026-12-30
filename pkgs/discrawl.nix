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
  version = "0.25.2-unstable-2026-12-30";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "discrawl";
    rev = "c5b1f75eb2b2e9d68cee76ac8c6fc8a3fc0c840b";
    hash = "sha256-DpzCfVuXeJwck3VdECeHKw8CYnrfidZATaahWRP6Y34=";
  };

  subPackages = [ "cmd/discrawl" ];
  vendorHash = "sha256-2WXwMiOdKAVmHRq3Il81oCFNM9a6akdo0quoQLYJv7g=";

  # Upstream resolves the version from this linker var and falls back to
  # "devel"; without it `discrawl --version` prints "devel".
  ldflags = [
    "-X github.com/openclaw/discrawl/internal/cli.version=${version}"
  ];
}
