{ pkgs }:
pkgs.buildGoModule rec {
  pname = "spogo";
  version = "0.13.3-unstable-2026-12-05";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "spogo";
    rev = "97e02526e504abd8ac33eaae2a23f0c8af5ae014";
    hash = "sha256-hTdh5URW7q9PBt7zHW2LCrSxQsuFQBGV4J2wnT88UsY=";
  };

  subPackages = [ "cmd/spogo" ];
  vendorHash = "sha256-AuBrz91c1/IgSZHLf0DiGpuLJmDYcOyuVVTfSAtJdZQ=";

  # Upstream defaults `version` to "dev"; without this `--version` prints
  # "dev" regardless of the pinned rev.
  ldflags = [ "-X github.com/steipete/spogo/internal/cli.version=${version}" ];

  meta.mainProgram = "spogo";
}
