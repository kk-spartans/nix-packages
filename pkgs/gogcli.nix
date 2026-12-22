{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.50.0-unstable-2026-12-21";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "fc0d3b84550bbd46d1d7fdf8f86a8a4371ee2c80";
    hash = "sha256-UKEhISeDpwoVkONw1LsqJk1wO12OW7vCv1985ZGAJKQ=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-S+D8/tT0R31gw5v7OCCyFdCX7TMDWnq2VOuQCGQvvwU=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
