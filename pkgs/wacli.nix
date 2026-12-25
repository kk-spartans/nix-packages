{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.31.0-unstable-2026-12-24";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "89c53c4c37f15d5fd8ca99ee013b52cb4f8e9e70";
    hash = "sha256-Lc6qM9IEr/zRBgR4kUv2fRe2c0Jmh3As+8UEPxXHu8g=";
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
