{ pkgs }:
pkgs.buildGoModule rec {
  pname = "spogo";
  version = "0.14.1-unstable-2026-12-24";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "spogo";
    rev = "fcdda9001b920a7898d9b267dc5a2ab81b782248";
    hash = "sha256-BykQ7Vghl/GiRMy9z/j1/N3KfUCl7KDV3uzZX9EH7Cw=";
  };

  subPackages = [ "cmd/spogo" ];
  vendorHash = "sha256-YNg+PUSiOR83F8VWgTZi5VqUaFSvD2GjaP9pNpGJ3pI=";

  # Upstream defaults `version` to "dev"; without this `--version` prints
  # "dev" regardless of the pinned rev.
  ldflags = [ "-X github.com/steipete/spogo/internal/cli.version=${version}" ];

  meta.mainProgram = "spogo";
}
