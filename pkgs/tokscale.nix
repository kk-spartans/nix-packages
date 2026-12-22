{ pkgs }:
pkgs.rustPlatform.buildRustPackage rec {
  pname = "tokscale";
  version = "4.27.1";

  src = pkgs.fetchurl {
    url = "https://github.com/junhoyeo/tokscale/archive/v${version}.tar.gz";
    hash = "sha256-SWpBa30bHm1p0Efo75HRbmZkCkIGTHXAH0iB3WtQeYE=";
  };

  cargoHash = "sha256-P+cydCTR7lMr2f/4ZvtgS6w5p8NbnhbzXK5al8TDJSk=";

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
