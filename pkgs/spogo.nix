{ pkgs }:
pkgs.buildGoModule rec {
  pname = "spogo";
  version = "0.13.3-unstable-2026-12-15";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "spogo";
    rev = "ad25137c9c1b12eeef632b06cfd599c77b0fb618";
    hash = "sha256-uTBs8p6gXJO18sy968hLGxMj5V4QWCtA5mqx5jxqKRo=";
  };

  subPackages = [ "cmd/spogo" ];
  vendorHash = "sha256-gjQeVwf+A+degVT+GnMm6v9zjU15yU/YUJmSKw/tXfY=";

  # Upstream defaults `version` to "dev"; without this `--version` prints
  # "dev" regardless of the pinned rev.
  ldflags = [ "-X github.com/steipete/spogo/internal/cli.version=${version}" ];

  meta.mainProgram = "spogo";
}
