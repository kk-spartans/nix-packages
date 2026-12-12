{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.49.0-unstable-2026-12-12";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "69945e765ffc72d80b8914eecd1549384e31aabc";
    hash = "sha256-U0NSYlmt2h/Q/qhMsBycQmu+IIH3PvgiZ/8+Tds7DCY=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-QWizXS8qO5hvIgPf+k+4V9vxQJ0GQbz4Xkah03Xrbug=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
