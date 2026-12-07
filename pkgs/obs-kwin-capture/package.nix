{
  lib,
  stdenv,
  fetchFromCodeberg,
  cmake,
  ninja,
  pkg-config,
  wayland-scanner,
  obs-studio,
  pipewire,
  wayland,
  nix-update-script,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "obs-kwin-capture";
  version = "0.1.0";

  src = fetchFromCodeberg {
    owner = "marvin1099";
    repo = "kwin-screen-capture";
    tag = "v${finalAttrs.version}";
    hash = "sha256-IQpVIUFljcg6/XChHtv7vHNezoM4MlXpeMpdKHMqZp8=";
  };

  nativeBuildInputs = [
    cmake
    ninja
    pkg-config
    wayland-scanner
  ];

  buildInputs = [
    obs-studio
    pipewire
    wayland
  ];

  cmakeFlags = [(lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")];

  # upstream installs the ~/.config/obs-studio/plugins layout. wrapOBS reads
  # lib/obs-plugins and share/obs/obs-plugins/<module>, and the plugin looks
  # for its helper next to the .so
  postInstall = ''
    mkdir -p $out/lib/obs-plugins $out/share/obs/obs-plugins/obs-kwin-capture
    mv $out/bin/64bit/* $out/lib/obs-plugins/
    mv $out/data/locale $out/share/obs/obs-plugins/obs-kwin-capture/
    rm -r $out/bin $out/data
  '';

  passthru.updateScript = nix-update-script {
    extraArgs = ["--flake"];
  };

  meta = {
    description = "OBS source capturing KWin outputs over zkde-screencast, without the portal";
    homepage = "https://codeberg.org/marvin1099/kwin-screen-capture";
    changelog = "https://codeberg.org/marvin1099/kwin-screen-capture/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.agpl3Only;
    platforms = lib.platforms.linux;
  };
})
