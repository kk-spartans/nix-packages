{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.50.1-unstable-2026-12-23";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "5fea7983f7f05f31635c74d56af893034d582710";
    hash = "sha256-gjiSiylJpTQgx4MOH+zZarWIgBC1Bxt92W1VjJ8xmKg=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-S+D8/tT0R31gw5v7OCCyFdCX7TMDWnq2VOuQCGQvvwU=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
