{ pkgs }:
pkgs.buildGoModule rec {
  pname = "spogo";
  version = "0.13.4-unstable-2026-12-21";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "spogo";
    rev = "7c927e852b286f8eadb4c7fd606de5210aac2c05";
    hash = "sha256-HCnSGw6ph5RFhckcVaGICemzJ7gwmR6iBO3IB6gBnRs=";
  };

  subPackages = [ "cmd/spogo" ];
  vendorHash = "sha256-YNg+PUSiOR83F8VWgTZi5VqUaFSvD2GjaP9pNpGJ3pI=";

  # Upstream defaults `version` to "dev"; without this `--version` prints
  # "dev" regardless of the pinned rev.
  ldflags = [ "-X github.com/steipete/spogo/internal/cli.version=${version}" ];

  meta.mainProgram = "spogo";
}
