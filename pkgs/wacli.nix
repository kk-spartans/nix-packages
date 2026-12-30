{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.31.0-unstable-2026-12-30";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "496afa1187067a7725215748587d506943e58d23";
    hash = "sha256-FVqzzlZf+5eswgUjJCoc/yCpD+O1rHLtK0rbBsDhvQM=";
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
