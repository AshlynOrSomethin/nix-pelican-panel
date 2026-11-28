{
  buildGo127Module,
  lib,
  fetchFromGitHub,
}:

let
  version = "1.0.0-rc.3";
in

# Wings releases require Go 1.27.4; nixos-26.05's default builder uses Go 1.26.
buildGo127Module {
  pname = "wings";
  inherit version;

  src = fetchFromGitHub {
    owner = "pelican";
    repo = "wings";
    rev = "v${version}";
    sha256 = "sha256-ycTb0LgwRHTEfo9sCiriYL4XoyGtDWa7bs2VgCZdp0g=";
  };

  vendorHash = "sha256-q5VAvf2jRew7wHSoGSI4t7hUrHJ/o0NbQ5c0JFybgCo=";

  patches = [ ./wings-sandbox-tests.patch ];

  meta = {
    description = "Wings";
    homepage = "https://pelican.dev/";
    license = lib.licenses.agpl3Only;
    platforms = lib.platforms.linux;
  };
}
