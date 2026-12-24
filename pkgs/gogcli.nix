{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.52.0-unstable-2026-12-24";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "07f66625cd3ccf2b7e924e5674e194c896e04e9e";
    hash = "sha256-JPS8BlujY1W4waunbfUsjQNYk1nUHb9pLR+qlh4hAlQ=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-pblU8zapOhKzlFsUgPxp/WB2+ixny1CjS2pX3OVmrlw=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
