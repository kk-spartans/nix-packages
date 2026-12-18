{ pkgs }:
pkgs.buildGoModule rec {
  pname = "spogo";
  version = "0.13.3-unstable-2026-12-18";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "spogo";
    rev = "cd500fdcd5a5f2554af3302812f7d4132ba03323";
    hash = "sha256-+AoV0sH6ltqJW75yNGoSnP2/qUcLyIqsPps7ZfmnYnQ=";
  };

  subPackages = [ "cmd/spogo" ];
  vendorHash = "sha256-gjQeVwf+A+degVT+GnMm6v9zjU15yU/YUJmSKw/tXfY=";

  # Upstream defaults `version` to "dev"; without this `--version` prints
  # "dev" regardless of the pinned rev.
  ldflags = [ "-X github.com/steipete/spogo/internal/cli.version=${version}" ];

  meta.mainProgram = "spogo";
}
