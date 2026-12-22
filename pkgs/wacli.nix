{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.30.1-unstable-2026-12-22";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "7f644d3ef09eee355c09a32fb6b7d3a51f08f3d2";
    hash = "sha256-8at9OaI15AagtjSJoaFJMx76HRE3mOZomWFPTCVa7Mg=";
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
