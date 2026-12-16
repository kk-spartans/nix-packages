{ pkgs }:
pkgs.rustPlatform.buildRustPackage rec {
  pname = "tokscale";
  version = "4.26.1";

  src = pkgs.fetchurl {
    url = "https://github.com/junhoyeo/tokscale/archive/v${version}.tar.gz";
    hash = "sha256-uv/SRnY/GRD8Q30JwJklyZXIrdhjqWs4CEv5yJ1i5Nc=";
  };

  cargoHash = "sha256-M7CINwAAAoP488jxrZAMp7FodClduj0t9Qo4uhWdxdM=";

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
