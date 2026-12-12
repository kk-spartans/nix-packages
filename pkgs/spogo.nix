{ pkgs }:
pkgs.buildGoModule rec {
  pname = "spogo";
  version = "0.13.3-unstable-2026-12-12";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "spogo";
    rev = "02583a37b5148f8c9ab63b653c2dd182348c88bd";
    hash = "sha256-V5YIYtCyjSShtEjiIYn2Ccthgfl5shIM6lT3X4uf2kI=";
  };

  subPackages = [ "cmd/spogo" ];
  vendorHash = "sha256-gjQeVwf+A+degVT+GnMm6v9zjU15yU/YUJmSKw/tXfY=";

  # Upstream defaults `version` to "dev"; without this `--version` prints
  # "dev" regardless of the pinned rev.
  ldflags = [ "-X github.com/steipete/spogo/internal/cli.version=${version}" ];

  meta.mainProgram = "spogo";
}
