{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.52.0-unstable-2026-12-28";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "6c2237579feb0ff77c46245efc4b1434dfb34523";
    hash = "sha256-panat1t9HXbRCD549wYVGrdQxCiCtcUGf+/CHawV9Gc=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-pblU8zapOhKzlFsUgPxp/WB2+ixny1CjS2pX3OVmrlw=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
