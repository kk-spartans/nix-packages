{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.30.1-unstable-2026-12-22";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "bb68f8d973520b98f043f84a475a07e72f6019f9";
    hash = "sha256-A8+J4pz3IlCM1LMzP7HeHToMFeA+6YNbk4+OxHr8Z2s=";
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
