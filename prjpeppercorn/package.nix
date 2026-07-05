{
  lib,
  fetchFromGitHub,
  stdenv,
  boost,
  pkg-config,
  cmake
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "prjpeppercorn";
  version = "v1.13";

  src = fetchFromGitHub {
    owner = "YosysHQ";
    repo = "prjpeppercorn";
    tag = finalAttrs.version;
    hash = "sha256-vlwb/lWVUUdI95GPE887jque7WmNWtBSxSIRcK6k7cU=";
  };

  sourceRoot = "${finalAttrs.src.name}/libgm";

  nativeBuildInputs = [ cmake ];

  buildInputs = [ boost ];

  cmakeFlags = [
    (lib.cmakeBool "STATIC_BUILD" false)
  ];

  doCheck = true;

  strictDeps = true;

  meta = {
    description = "Documentation and tools for Gatemate FPGA parts";
    longDescription = ''
      Project Peppercorn aims to integrate Gatemate FPGA parts into
      the nextpnr workflow.
    '';
    homepage = "https://github.com/YosysHQ/prjpeppercorn";
    license = lib.licenses.isc;
    mainProgram = "gmpack";
    maintainers = with lib.maintainers; [ gitRaiku ];
    platforms = lib.platforms.all;
  };
})
