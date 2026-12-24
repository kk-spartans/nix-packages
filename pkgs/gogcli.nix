{ pkgs }:
pkgs.buildGoModule rec {
  pname = "gogcli";
  version = "0.51.0-unstable-2026-12-24";

  src = pkgs.fetchFromGitHub {
    owner = "openclaw";
    repo = "gogcli";
    rev = "237e12fd70f6e794a1375e62ca3c64452922d18a";
    hash = "sha256-fyhUGHIa+e1ZO+W91AWLWjWZVpP0EehcXPqfvIqpZAg=";
  };

  subPackages = [ "cmd/gog" ];
  vendorHash = "sha256-pblU8zapOhKzlFsUgPxp/WB2+ixny1CjS2pX3OVmrlw=";

  nativeBuildInputs = [ pkgs.installShellFiles ];

  postInstall = ''
    $out/bin/gog completion fish > gog.fish
    installShellCompletion --fish --name gog.fish gog.fish
  '';
}
