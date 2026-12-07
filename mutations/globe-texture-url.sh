# shellcheck shell=bash disable=SC2034  # sourced by pr-gates.sh, which reads the MUT_* variables
# G5 mutations for the globe texture URL fix. Each asserts it changed the file.
MUT_FILES="src/lib/server/mapsAssets.ts"
MUT_TESTS="src/lib/server/mapsAssets.test.ts"
MUT_PREP=""
# Back to the dead host: the original bug.
mutate old-host "sed -i 's#https://assets.science.nasa.gov/content/dam/science/esd/eo/images/bmng/bmng-topography-bathymetry/december/#https://eoimages.gsfc.nasa.gov/images/imagerecords/73000/73909/#' src/lib/server/mapsAssets.ts && grep -q 'eoimages.gsfc.nasa.gov' src/lib/server/mapsAssets.ts"
# Right host, wrong file.
mutate wrong-file "sed -i 's#world.topo.bathy.200412.3x5400x2700.jpg#world.topo.200412.3x5400x2700.jpg#' src/lib/server/mapsAssets.ts && grep -q 'world.topo.200412' src/lib/server/mapsAssets.ts"
