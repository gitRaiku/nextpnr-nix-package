{
  lib,
  fetchFromGitHub,
  rustPlatform,
  python3,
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

  sourceRoot = "${finalAttrs.src.name}/libprjoxide";

  cargoPatches = [ ./fix-cargo-lock.patch ];

  cargoHash = "sha256-dS4oJSpdORuXUhgKi3XTvkhqCIODPv1APxNUMqrG3GA=";

  # The cargo build fails during the check phase due to not
  # Being able to find python symbols. This fixes it
  RUSTFLAGS="-l python${python3.pythonVersion}";

  nativeBuildInputs = [ python3 ];

  buildInputs = [ python3 ];

  doCheck = true;

  strictDeps = true;

  meta = {
    description = "Documentation and tools for Lattice 28nm FPGA parts";
    longDescription = ''
      Project Oxide aims at creating a framework to place 
      parse and fuzz bitstreams for Lattice 28nm FPGA parts.
    '';
    homepage = "https://github.com/gatecat/prjoxide";
    license = lib.licenses.isc;
    mainProgram = "prjoxide";
    maintainers = with lib.maintainers; [ gitRaiku ];
    platforms = lib.platforms.all;
  };
})
