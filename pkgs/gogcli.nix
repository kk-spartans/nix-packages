{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.50.0-unstable-2026-12-22";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "13556ad4c046f6eb81cf697766a5385f832752fd";
    hash = "sha256-U9fTQFMV/CJudRCECM5g5XNBGC2sxK6X9rfeM2bJnwg=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-S+D8/tT0R31gw5v7OCCyFdCX7TMDWnq2VOuQCGQvvwU=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
