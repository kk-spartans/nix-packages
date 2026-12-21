{ pkgs }:
(pkgs.buildGoModule.override { go = pkgs.go_1_27; }) {
  pname = "wacli";
  version = "0.28.0-unstable-2026-12-21";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "wacli";
    rev = "b27e9184c8b2c068d2bd7cb5689079eb73a76b20";
    hash = "sha256-XH6vp1nzHRkn+f2Nps0og23oKv54WYY6E5ZUFD7tlG4=";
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
