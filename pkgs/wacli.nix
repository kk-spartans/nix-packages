{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.31.0-unstable-2026-12-31";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "c3a2930b83bdfcc614f34e922f0afce5559cc304";
    hash = "sha256-1Dc/KIcksqwowztkvOlZVu7ddwOJR4S7idPjUHog75E=";
  };

  subPackages = [ "cmd/wacli" ];
  vendorHash = "sha256-18wc+/SWIjDlxkfdWjLS61s/h13xaiss9+IFhmZBDik=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/wacli completion fish > wacli.fish
    installShellCompletion --fish --name wacli.fish wacli.fish
  '';

  meta.mainProgram = "wacli";
}
