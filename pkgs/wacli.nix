{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.28.0-unstable-2026-12-21";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "8d7038b659e7036decae7746cc225f9a8e0cd671";
    hash = "sha256-VVklZBNEycQ3FtE902jqBsEqzYEjY2gDKWqSdKhE7Eo=";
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
