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
  version = "0.25.2-unstable-2026-12-23";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "discrawl";
    rev = "bf6c21f0267d0842db1f913c46411b203959cdd7";
    hash = "sha256-OMAVdOsfKvdOM6LUnkfQYzXe1nLWdauB5lRv8G7NKyY=";
  };

  subPackages = [ "cmd/discrawl" ];
  vendorHash = "sha256-2WXwMiOdKAVmHRq3Il81oCFNM9a6akdo0quoQLYJv7g=";

  # Upstream resolves the version from this linker var and falls back to
  # "devel"; without it `discrawl --version` prints "devel".
  ldflags = [
    "-X github.com/openclaw/discrawl/internal/cli.version=${version}"
  ];
}
