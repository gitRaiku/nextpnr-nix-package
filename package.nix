{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  boost,
  python3,
  eigen,
  python3Packages,
  icestorm,
  trellis,
  llvmPackages,
  prjoxide,

  enableGui ? false,
  wrapQtAppsHook ? null,
  qtbase ? null,
  architectures ? ["generic"]
#    ["ice40"
#     "ecp5"
#     "nexus"
#     "mistral"
#     "generic"
#
## The following are under the himbaechel architecture
## xilinx excluded due to needing vivado https://github.com/f4pga/prjxray?tab=readme-ov-file#step-1
#     "gowin"
#     "ng-ultra"
#     "gatemate"
#     "example"
#     ],
}:

let
  boostPython = boost.override {
    python = python3;
    enablePython = true;
  };

  prjbeyond_src = fetchFromGitHub {
    owner = "YosysHQ-GmbH";
    repo = "prjbeyond-db";
    rev = "f49f66be674d9857c657930353b867ba94bcbdd7";
    hash = "sha256-B/VmKgMu6f2Y8umE+NgGD5W0FYBIfDcMVwgHocFzreA=";
  };

  prjpeppercorn_src = fetchFromGitHub {
    owner = "YosysHQ";
    repo = "prjpeppercorn";
    tag = "v1.13";
    hash = "sha256-vlwb/lWVUUdI95GPE887jque7WmNWtBSxSIRcK6k7cU=";
  };

in

stdenv.mkDerivation (finalAttrs: {
  pname = "nextpnr";
  version = "0.10";

  src = fetchFromGitHub {
    owner = "gitraiku";
    repo = "nextpnr";
    fetchSubmodules = true;
    rev = "517afc577655e892e942ef4ef9b47abae9c0081d";
    hash = "sha256-32jpIW/EI109WJY13ZmNxxKldVxvQB3aE2OTOF7EJnY=";
  };

#  src = fetchFromGitHub {
#    owner = "YosysHQ";
#    repo = "nextpnr";
#    tag = "nextpnr-${finalAttrs.version}";
#    fetchSubmodules = true;
#    hash = "sha256-goHHEvkBw+9s3RHGfQtRaueXRBnoI14TmfGmb+1WPAY=";
#  };

  nativeBuildInputs = [
    cmake
    python3
  ]
  ++ lib.optionals enableGui [
    wrapQtAppsHook
  ];

  buildInputs = [
    boostPython
    eigen
    python3Packages.apycula
  ]
  ++ lib.optionals enableGui [
    qtbase
  ]
  ++ lib.optionals stdenv.cc.isClang [
    llvmPackages.openmp
  ];

  himbaechelArches = ["gowin" "ng-ultra" "gatemate" "example"];
  selectedHimbaechelArches = lib.intersectLists finalAttrs.himbaechelArches architectures;

  majorArches = ["ice40" "ecp5" "nexus" "mistral" "generic" "himbaechel"];
  selectedArches = lib.intersectLists finalAttrs.majorArches (architectures ++ lib.optional (finalAttrs.selectedHimbaechelArches != []) "himbaechel");

  cmakeFlags = [
    # TODO: ADD AGAIN ===========================================================
    # TODO: ADD AGAIN ===========================================================
    # TODO: ADD AGAIN ===========================================================
    # (lib.cmakeFeature "CURRENT_GIT_VERSION" finalAttrs.src.tag)
    (lib.cmakeFeature "CURRENT_GIT_VERSION" "nextpnr-0.10")
    (lib.cmakeFeature "ARCH" (lib.strings.concatStringsSep ";" finalAttrs.selectedArches))
    # TODO: ADD AGAIN ===========================================================
    # TODO: ADD AGAIN ===========================================================
    # TODO: ADD AGAIN ===========================================================
    # (lib.cmakeBool "BUILD_TESTS" true)
    (lib.cmakeBool "BUILD_TESTS" false)
    (lib.cmakeBool "USE_OPENMP" true)

    (lib.cmakeBool "BUILD_GUI" enableGui)
  ]
  ++ lib.optionals (builtins.elem "ice40" finalAttrs.selectedArches) [
    (lib.cmakeFeature "ICESTORM_INSTALL_PREFIX" icestorm.outPath)
  ]
  ++ lib.optionals (builtins.elem "ecp5" finalAttrs.selectedArches) [
    (lib.cmakeFeature "TRELLIS_INSTALL_PREFIX" trellis.outPath)
    (lib.cmakeFeature "TRELLIS_LIBDIR" "${lib.getLib trellis}/lib/trellis")
  ]
  ++ lib.optionals (builtins.elem "nexus" finalAttrs.selectedArches) [
    (lib.cmakeFeature "OXIDE_INSTALL_PREFIX" prjoxide.outPath)
  ]
  ++ lib.optionals (builtins.elem "himbaechel" finalAttrs.selectedArches) [
    (lib.cmakeFeature "HIMBAECHEL_UARCH" (lib.strings.concatStringsSep ";" finalAttrs.selectedArches))
  ]
  ++ lib.optionals (builtins.elem "gowin" finalAttrs.selectedHimbaechelArches) [
    (lib.cmakeFeature "HIMBAECHEL_GOWIN_DEVICES" "all")
  ]
  ++ lib.optionals (builtins.elem "ng-ultra" finalAttrs.selectedHimbaechelArches) [
    (lib.cmakeFeature "HIMBAECHEL_PRJBEYOND_DB" prjbeyond_src.outPath)
  ]
  ++ lib.optionals (builtins.elem "gatemate" finalAttrs.selectedHimbaechelArches) [
    (lib.cmakeFeature "HIMBAECHEL_PEPPERCORN_PATH" prjpeppercorn_src.outPath)
  ];

  doCheck = true;

  # TODO: ADD AGAIN ===========================================================
  # TODO: ADD AGAIN ===========================================================
  # TODO: ADD AGAIN ===========================================================
  postFixup = lib.optionalString enableGui ''
    wrapQtApp $out/bin/nextpnr-generic
    wrapQtApp $out/bin/nextpnr-ice40
    wrapQtApp $out/bin/nextpnr-ecp5
    wrapQtApp $out/bin/nextpnr-himbaechel
  '';

  strictDeps = true;

  meta = {
    description = "Place and route tool for FPGAs";
    homepage = "https://github.com/yosyshq/nextpnr";
    # TODO: ADD AGAIN ===========================================================
    # TODO: ADD AGAIN ===========================================================
    # TODO: ADD AGAIN ===========================================================
    # changelog = "https://github.com/YosysHQ/nextpnr/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.isc;
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [ thoughtpolice ];
  };
})
