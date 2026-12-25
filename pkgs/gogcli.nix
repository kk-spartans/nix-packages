{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.52.0-unstable-2026-12-24";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "b18a0cdf7bd81bcc81cb665f9c9f31ab87ec69f8";
    hash = "sha256-EaaGP1899VmHIqxQj4tUS4foPrFjQYrOjW1AOzbgOrc=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-pblU8zapOhKzlFsUgPxp/WB2+ixny1CjS2pX3OVmrlw=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
