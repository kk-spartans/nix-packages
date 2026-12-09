{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.27.0-unstable-2026-12-09";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "8806b60fe647772bc863d691bb1ff60cfd0df66f";
    hash = "sha256-8E0wy/4bZoFLdPIAGk0Dzd/+7naMh+IZbYZMMKZuXjY=";
  };

  subPackages = [ "cmd/wacli" ];
  vendorHash = "sha256-XmdODnmfU3u9BiwI4irRwVBKeNjQF5TJmA1PfLBK280=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/wacli completion fish > wacli.fish
    installShellCompletion --fish --name wacli.fish wacli.fish
  '';

  meta.mainProgram = "wacli";
}
