{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.28.0-unstable-2026-12-09";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "60ba4e5dcc70c884b970ff3d0661cfd1553c0163";
    hash = "sha256-Jqe0z1Q9/WjyqmZPXhuurf5NP4oaBCBTf82OJXADSog=";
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
