{
  buildGo127Module,
  lib,
  fetchFromGitHub,
}:

let
  version = "1.0.0";
in

# Wings releases require Go 1.27.4; nixos-26.05's default builder uses Go 1.26.
buildGo127Module {
  pname = "wings";
  inherit version;

  src = fetchFromGitHub {
    owner = "pelican";
    repo = "wings";
    rev = "v${version}";
    sha256 = "sha256-jKaeOOVPFRfEAczSiHp/Klqk3rBWp6joxT84n5i36xc=";
  };

  vendorHash = "sha256-DqXKoi8uw5dbpK7tsu2qWq/kFG09SMX0HYhlE5JZng8=";

  patches = [ ./wings-sandbox-tests.patch ];

  meta = {
    description = "Wings";
    homepage = "https://pelican.dev/";
    license = lib.licenses.agpl3Only;
    platforms = lib.platforms.linux;
  };
}
