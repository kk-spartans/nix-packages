{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.49.0-unstable-2026-12-09";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "0dde466ef1f1b236edd331a162cefcd0bc452437";
    hash = "sha256-8dBjijySq0ov9Fm5WF4M3sPxLnbyurpKkblBAGdEw74=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-lEBAVLdjfEqE9s/E2rVxtnFaptO7+wwiPHxhR8ltO+8=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
