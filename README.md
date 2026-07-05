# Temporary nextpnr package
This is my temporary nextpnr package that I made while
waiting for this issue to get resolved: https://github.com/YosysHQ/nextpnr/issues/1676. 
And for this change to get merged https://github.com/YosysHQ/nextpnr/pull/1743.

# Implementation
I had to split off prjoxide and prjpeppercorn into separate packages so their binaries could be built and depended on correctly.

However, nextpnr depends on the source of prjpeppercorn and not the binary, meaning the versions used for nextpnr and prjpeppercorn could become out of sync. I do not yet know how to deal with this

Also, to have all of the architectures truly supported on nix I still need to package https://github.com/YosysHQ/apicula
