{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.31.0-unstable-2026-12-30";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "c98160fdf417cd51714f3e0c644b86a82deff848";
    hash = "sha256-XaNKU6Vff10MbhqChBQ5Kq5LJ3ruwbIuXB21BNd8b14=";
  };

  subPackages = [ "cmd/wacli" ];
  vendorHash = "sha256-18wc+/SWIjDlxkfdWjLS61s/h13xaiss9+IFhmZBDik=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/wacli completion fish > wacli.fish
    installShellCompletion --fish --name wacli.fish wacli.fish
  '';

  meta.mainProgram = "wacli";
}
