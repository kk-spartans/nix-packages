{ pkgs }:
pkgs.buildGoModule rec {
  pname = "spogo";
  version = "0.13.3-unstable-2026-12-21";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "spogo";
    rev = "0bf4c4e3cd97abf19d3b30f26d9dc660afc610d7";
    hash = "sha256-AmVXbqq9hdspivV7gNm+ujrb35wYpve63Pj+1TGOopA=";
  };

  subPackages = [ "cmd/spogo" ];
  vendorHash = "sha256-YNg+PUSiOR83F8VWgTZi5VqUaFSvD2GjaP9pNpGJ3pI=";

  # Upstream defaults `version` to "dev"; without this `--version` prints
  # "dev" regardless of the pinned rev.
  ldflags = [ "-X github.com/steipete/spogo/internal/cli.version=${version}" ];

  meta.mainProgram = "spogo";
}
