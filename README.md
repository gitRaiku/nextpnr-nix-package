# Temporary nextpnr package
This is my temporary nextpnr package that I made while
waiting for this issue to get resolved: https://github.com/YosysHQ/nextpnr/issues/1676. 
And for this change to get merged https://github.com/YosysHQ/nextpnr/pull/1743.

# Implementation
I had to split off prjoxide, prjpeppercorn and apicula into separate packages so their binaries could be built and depended on correctly.

However, nextpnr depends on the source of prjpeppercorn and not the binary, meaning the versions used for nextpnr and prjpeppercorn could become out of sync. I do not yet know how to deal with this

# Notes
Also, i thought about making every accompanying project be a downstream dependency for nextpnr built with it, but i am not sure i like the idea. It would look something like this
```nix
downstreamBuildInputs = []
++ hasArch "ice40" [ icestorm ]
++ hasArch "ecp5" [ trellis ]
...
```
