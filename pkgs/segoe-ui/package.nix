{
  lib,
  stdenvNoCC,
  fetchzip,
}:
# the eula forbids redistribution, so this stays unfree and ci.nix keeps it
# off cachix. every user fetches their own copy from microsoft
stdenvNoCC.mkDerivation {
  pname = "segoe-ui";
  # the zip is unversioned. this is the upright faces' font version, the
  # italics report 5.32
  version = "5.62";
  src = fetchzip {
    # where https://aka.ms/segoeuifont redirects. pinned so the hash can't
    # drift when microsoft repoints the short link
    url = "https://download.microsoft.com/download/d/f/9/df9f25d8-c6c2-47bf-9171-0b91fd3f20fc/Segoe%20UI.zip";
    # the url's basename has a space, which store path names can't hold
    name = "segoe-ui-source";
    hash = "sha256-xGx+FlOHON2+9M89BceTFEXhO/AWGQBCZfDF670lE+Y=";
    stripRoot = false;
  };
  installPhase = ''
    runHook preInstall
    install -Dm644 *.ttf -t $out/share/fonts/truetype
    install -Dm644 EULA.txt -t $out/share/doc/segoe-ui
    runHook postInstall
  '';
  meta = {
    description = "Microsoft's Segoe UI font family";
    homepage = "https://learn.microsoft.com/en-us/windows/apps/design/downloads/";
    license = lib.licenses.unfree;
    platforms = lib.platforms.all;
  };
}
