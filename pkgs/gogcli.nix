{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.52.0-unstable-2026-12-29";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "611c16a88792ec8fdef6d3ed65200a2fd1b46f5b";
    hash = "sha256-dVfrbz13DSJbzYFiA44DO/MS9NqIqiQUXDKz09a2KUc=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-pblU8zapOhKzlFsUgPxp/WB2+ixny1CjS2pX3OVmrlw=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
