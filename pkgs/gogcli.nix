{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.49.0-unstable-2026-12-21";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "546dfb0fd4ee95a5529c2090cfd9469db20d15a7";
    hash = "sha256-XgadHc4BsU1i8/6hAuIWMpVsGwzagB/4DCLM9uDyOic=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-S+D8/tT0R31gw5v7OCCyFdCX7TMDWnq2VOuQCGQvvwU=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
