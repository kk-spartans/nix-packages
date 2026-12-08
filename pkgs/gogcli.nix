{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.48.3-unstable-2026-12-07";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "d88e8ffe1a697d6b9807741ef46bb42453c8802b";
    hash = "sha256-Jl03hSbjQKyXmp2Tl+bmqxcjykjNwwCuVDj+QAAUxfo=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-lEBAVLdjfEqE9s/E2rVxtnFaptO7+wwiPHxhR8ltO+8=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
