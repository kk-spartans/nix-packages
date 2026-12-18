{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.49.0-unstable-2026-12-18";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "3360da12919c93be93d77fd6843128e974962702";
    hash = "sha256-R1eQW7davaoict68TcSoSDw/LxL150WgD/tLY4HMmhc=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-QWizXS8qO5hvIgPf+k+4V9vxQJ0GQbz4Xkah03Xrbug=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
