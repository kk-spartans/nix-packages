{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.50.0-unstable-2026-12-22";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "18f0d5d9cb25e3518051a61e2e17e00eae1fcf30";
    hash = "sha256-3OasS1YCB5F7YEYDu1ZZLWEccM4ASy3do8zLs9GbDjE=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-S+D8/tT0R31gw5v7OCCyFdCX7TMDWnq2VOuQCGQvvwU=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
