{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.49.0-unstable-2026-12-21";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "3009faa6802889af11abf6c6e7158c18b76ee0d1";
    hash = "sha256-Zo6nzE817thPaD3RgKbMdKk3PfAlQqlKQgvtTAi1xJA=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-S+D8/tT0R31gw5v7OCCyFdCX7TMDWnq2VOuQCGQvvwU=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
