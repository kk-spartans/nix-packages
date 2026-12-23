{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.30.2-unstable-2026-12-22";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "9ea2306036d44679a6b5f7ebb9c0b832d2cb048d";
    hash = "sha256-3ht36ZVSawyoxA2Fb/AhcBuTb2Zi1ryhNhYeqKOrocU=";
  };

  subPackages = [ "cmd/wacli" ];
  vendorHash = "sha256-wWlOFB/bnKZkPE8pWn6pmwEdS5dw0jYWfcyPVLWQSfQ=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/wacli completion fish > wacli.fish
    installShellCompletion --fish --name wacli.fish wacli.fish
  '';

  meta.mainProgram = "wacli";
}
