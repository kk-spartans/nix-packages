{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.48.3-unstable-2026-12-09";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "4b3d0bc99a3448d3307b8cae2d751f4092b8bd48";
    hash = "sha256-T0wR6shps7ucxevj3KUClbjIyCOWfLPxFCPhIY9AG0w=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-lEBAVLdjfEqE9s/E2rVxtnFaptO7+wwiPHxhR8ltO+8=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
