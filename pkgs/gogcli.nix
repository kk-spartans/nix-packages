{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.48.3-unstable-2026-12-06";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "31cc79b03b86e9f1fe9d403cd43a0e83356cd88c";
    hash = "sha256-Esrczc4TC9Ro4/VXzoHVbaRVhz9iz2fIJDKPfw/+AWQ=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-lEBAVLdjfEqE9s/E2rVxtnFaptO7+wwiPHxhR8ltO+8=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
