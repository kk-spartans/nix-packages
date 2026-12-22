{ pkgs }:
pkgs.buildGoModule rec {
  pname = "spogo";
  version = "0.14.1-unstable-2026-12-22";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "spogo";
    rev = "9827f919781fa31148f09d6b74cea556bc9db2c0";
    hash = "sha256-zFSRn4XzJXXo0cFRopQffjpv/KvhcmSiK6lPNRlfcig=";
  };

  subPackages = [ "cmd/spogo" ];
  vendorHash = "sha256-YNg+PUSiOR83F8VWgTZi5VqUaFSvD2GjaP9pNpGJ3pI=";

  # Upstream defaults `version` to "dev"; without this `--version` prints
  # "dev" regardless of the pinned rev.
  ldflags = [ "-X github.com/steipete/spogo/internal/cli.version=${version}" ];

  meta.mainProgram = "spogo";
}
