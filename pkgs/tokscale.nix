{ pkgs }:
pkgs.rustPlatform.buildRustPackage rec {
  pname = "tokscale";
  version = "4.24.0";

  src = pkgs.fetchurl {
    url = "https://github.com/junhoyeo/tokscale/archive/v${version}.tar.gz";
    hash = "sha256-K5rqVU9aFcMU1ttjNyfTkB8+iwxDrJPk7UU635fOeeE=";
  };

  cargoHash = "sha256-NLJabMhve2L7vX4bYFmZci9Z1hSTf1+em+eEXCEV6BQ=";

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
