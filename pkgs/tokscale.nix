{ pkgs }:
pkgs.rustPlatform.buildRustPackage rec {
  pname = "tokscale";
  version = "4.27.2";

  src = pkgs.fetchurl {
    url = "https://github.com/junhoyeo/tokscale/archive/v${version}.tar.gz";
    hash = "sha256-dYzMvMZ94SIQSyA1q1V0s8FL+VU4bF2rg65DcAo8EA0=";
  };

  cargoHash = "sha256-l0BbJUB4HJi5ugQWN+CBlJwRutQqUc1KdP9o87iDFUQ=";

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
