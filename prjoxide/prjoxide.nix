{
  lib,
  fetchFromGitHub,
  rustPlatform,
}:

rustPlatform.buildRustPackage(finalAttrs: {
  pname = "prjoxide";
  version = "9ab3b4ee3b9c5c1d210243c667b1f39ee7c01496";

  src = fetchFromGitHub {
    owner = "gatecat";
    repo = "prjoxide";
    fetchSubmodules = true;
    rev = finalAttrs.version;
    hash = "sha256-hG55uS0UuZ4QxfmgkThl5vD42o+vunIX5EKEkCttol4=";
  };

  sourceRoot = "${finalAttrs.src.outPath}/libprjoxide";

  cargoPatches = [
    ./fix-cargo-lock.patch
  ];

  cargoHash = "sha256-WSbo2OjxPwGfppWTehxOEg4BvUwzQR2pg0/DSF7jTiM=";

  nativeBuildInputs = [
    
  ];

  buildInputs = [

  ];
})
