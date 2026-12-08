{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.27.0-unstable-2026-12-07";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "8d849279910eda1aca6c0e3c76a27f59449cd385";
    hash = "sha256-lI0iRzisAU32oqishKTgsZiPGqRCy77xhaol1hoMXnA=";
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
