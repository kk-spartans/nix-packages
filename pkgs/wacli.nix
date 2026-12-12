{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.28.0-unstable-2026-12-12";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "78c5713a5283f366122e1a1aa810e72eb99b05b2";
    hash = "sha256-L98L8xVse4Sp5S7faxHSVfWSttkzj/zo20qFY8NMvEo=";
  };

  subPackages = [ "cmd/wacli" ];
  vendorHash = "sha256-3YogpfapXZu/175W5CRtqw4rNzAPbsRUD7QetqwY7WE=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/wacli completion fish > wacli.fish
    installShellCompletion --fish --name wacli.fish wacli.fish
  '';

  meta.mainProgram = "wacli";
}
