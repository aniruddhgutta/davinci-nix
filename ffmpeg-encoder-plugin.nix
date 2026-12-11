{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  ffmpeg-full,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "ffmpeg-encoder-plugin";
  version = "1.4.0";

  src = fetchFromGitHub {
    owner = "EdvinNilsson";
    repo = "ffmpeg_encoder_plugin";
    tag = "v${finalAttrs.version}";
    hash = "sha256-q37cA1GR2+qPzrJVrAN9uOqEmQ6ehPrmZWt+v4W94OE=";
  };

  nativeBuildInputs = [ cmake ];
  buildInputs = [ ffmpeg-full ];

  installPhase = ''
    runHook preInstall
    install -Dm755 ffmpeg_encoder_plugin.dvcp -t $out
    runHook postInstall
  '';

  meta = {
    description = "FFmpeg Encoder Plugin for DaVinci Resolve Studio";
    homepage = "https://github.com/EdvinNilsson/ffmpeg_encoder_plugin";
    license = lib.licenses.gpl3Only;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ fromSource ];
  };
})
