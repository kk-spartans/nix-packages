{ pkgs }:
pkgs.buildGoModule rec {
  pname = "spogo";
  version = "0.14.0-unstable-2026-12-22";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "spogo";
    rev = "390f461a9178ad48e6e4567ee4ec972cf79f6ce0";
    hash = "sha256-A2ew/vwIpeMZ+wDPu2uENylYmxfGFJXU1nsCrc4OQZQ=";
  };

  subPackages = [ "cmd/spogo" ];
  vendorHash = "sha256-YNg+PUSiOR83F8VWgTZi5VqUaFSvD2GjaP9pNpGJ3pI=";

  # Upstream defaults `version` to "dev"; without this `--version` prints
  # "dev" regardless of the pinned rev.
  ldflags = [ "-X github.com/steipete/spogo/internal/cli.version=${version}" ];

  meta.mainProgram = "spogo";
}
