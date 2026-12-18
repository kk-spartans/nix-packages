{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.28.0-unstable-2026-12-18";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "770cee06f4e1d5e6bb89847968db7dd1629fb1f9";
    hash = "sha256-rdHJJuwlGdKs3NQItMiyrGmrYpmfkAD5SWR7gktJ+ic=";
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
