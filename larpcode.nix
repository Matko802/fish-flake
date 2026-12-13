{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  makeBinaryWrapper,
  curl-impersonate,
  ripgrep,
  tor,
}:
let
  version = "1.0.2";

  sources = {
    x86_64-linux = {
      asset = "larpcode-linux-x64";
      hash = "sha256-u1waVVpZzygNqxGGGmeadx0AxZgclMJaD5W1KzVfJr0=";
    };
    aarch64-linux = {
      asset = "larpcode-linux-arm64";
      hash = "sha256-n1OdG52Q301YeDubBExfRQj+TO96R1E98XbCpRGZqIM=";
    };
  };

  source =
    sources.${stdenv.hostPlatform.system}
      or (throw "larpcode: unsupported system ${stdenv.hostPlatform.system}");
in
stdenv.mkDerivation {
  pname = "larpcode";
  inherit version;

  src = fetchurl {
    url = "https://github.com/Tazmyan/LarpCode/releases/download/v${version}/${source.asset}";
    inherit (source) hash;
  };

  dontUnpack = true;

  nativeBuildInputs = [
    autoPatchelfHook
    makeBinaryWrapper
  ];

  buildInputs = [
    stdenv.cc.cc.lib
  ];

  installPhase = ''
    runHook preInstall

    install -Dm755 $src $out/bin/larpcode

    wrapProgram $out/bin/larpcode \
      --set OPENCODE_DISABLE_AUTOUPDATE true \
      --prefix PATH : ${
        lib.makeBinPath [
          curl-impersonate
          ripgrep
          tor
        ]
      }

    runHook postInstall
  '';

  meta = {
    description = "LarpCode, an AI coding agent for the terminal (opencode fork)";
    homepage = "https://github.com/Tazmyan/LarpCode";
    license = lib.licenses.mit;
    platforms = [
      "aarch64-linux"
      "x86_64-linux"
    ];
    mainProgram = "larpcode";
  };
}
