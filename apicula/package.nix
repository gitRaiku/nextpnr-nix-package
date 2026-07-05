{
  lib,
  python3Packages,
  fetchFromGitHub,
}:

python3Packages.buildPythonApplication (finalAttrs: {
  pname = "apicula";
  version = "0.32";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "YosysHQ";
    repo = "apicula";
    tag = finalAttrs.version;
    hash = "sha256-yxU9QzOaJnrrusOPYEU5mBLFQ1ff7+v1r2bkwRPdGxE=";
  };

  build-system = with python3Packages; [ setuptools ];

  dependencies = with python3Packages; [
    setuptools-scm
    msgspec
    numpy
    fastcrc
  ];

  doCheck = true;

  strictDeps = true;

  meta = {
    homepage = "https://github.com/YosysHQ/apicula";
    description = "Project Apicula 🐝: bitstream documentation for Gowin FPGAs";
    mainProgram = "gowin_pack";
    changelog = "https://github.com/YosysHQ/apicula/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      gitRaiku
    ];
  };
})
