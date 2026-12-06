{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.27.0-unstable-2026-12-06";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "7af3255508e80170921dbebceda6eb3b4d0197cc";
    hash = "sha256-0aiiwmHnCv46B5jBzDccBC6XOvNy3h7N4NF7RgQIZwY=";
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
