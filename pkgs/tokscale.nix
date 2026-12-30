{ pkgs }:
pkgs.rustPlatform.buildRustPackage rec {
  pname = "tokscale";
  version = "4.30.0";

  src = pkgs.fetchurl {
    url = "https://github.com/junhoyeo/tokscale/archive/v${version}.tar.gz";
    hash = "sha256-7uJzjVqvzMiws3VjdDn0GwCytfNJr8KwzQvWzzKrAmg=";
  };

  cargoHash = "sha256-sWSGvaGMjVP0ENGc9IZXW8IiLUA8kvO0Rq5PxJQEqxU=";

  doCheck = false;

  buildInputs =
    with pkgs;
    [
      openssl
      sqlite
      zstd
    ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];

  nativeBuildInputs = with pkgs; [ pkg-config perl ];

  meta.mainProgram = "tokscale";
}
