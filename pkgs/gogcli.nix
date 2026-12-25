{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.52.0-unstable-2026-12-25";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "d6a59ffe6261181dddd67425e201f2ecc9cf81f4";
    hash = "sha256-yxeQCouexRVShfseWZIbKNO6HFH78vmzuGvT6eFNzS4=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-pblU8zapOhKzlFsUgPxp/WB2+ixny1CjS2pX3OVmrlw=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
