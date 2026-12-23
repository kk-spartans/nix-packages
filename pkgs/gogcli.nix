{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.50.1-unstable-2026-12-23";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "9df9c379013277c0ad72b716f6c0a0fd4776ec9f";
    hash = "sha256-YordBIHQw8y3UuOQfcujShboaOzbVHivTKgVMPz0DTQ=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-pblU8zapOhKzlFsUgPxp/WB2+ixny1CjS2pX3OVmrlw=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
