{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.31.0-unstable-2026-12-24";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "4172f544a0fc2e9308c18b1bf44a4c82eb370be8";
    hash = "sha256-PI5CiMuNWUxo+JEEWKcKjdcWweBqgjUc4THsj5ru7WU=";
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
