# shellcheck shell=bash disable=SC2034  # sourced by pr-gates.sh, which reads the MUT_* variables
# G5 mutations for the map-hero scrim fix (scrim inside the map layer, after the map).
# Run by `sh -c` in a container without python3: perl only. Each asserts it changed the file.
MUT_FILES="src/routes/trips/[[]id]/+page.svelte"
MUT_TESTS="src/lib/components/TripMap.test.ts"
MUT_PREP=""
# Scrim back outside the layer as a later sibling: the original bug.
mutate sibling-again "perl -0pi -e 's#\t\t\t\t<!--[^\n]*-->\n\t\t\t\t<div class=\"trip-hero-map-scrim\"></div>\n\t\t\t</div>\n#\t\t\t</div>\n\t\t\t<div class=\"trip-hero-map-scrim\"></div>\n#' 'src/routes/trips/[id]/+page.svelte' && grep -Pzq '\t\t\t</div>\n\t\t\t<div class=\"trip-hero-map-scrim\"' 'src/routes/trips/[id]/+page.svelte'"
# Inside the layer but BEFORE the map (painted under the map: no darkening).
mutate before-map "perl -0pi -e 's#(\t\t\t\t<!--[^\n]*-->\n)?\t\t\t\t<div class=\"trip-hero-map-scrim\"></div>\n##; s#(\t\t\t<div class=\"trip-hero-map-layer\">\n)#\$1\t\t\t\t<div class=\"trip-hero-map-scrim\"></div>\n#' 'src/routes/trips/[id]/+page.svelte' && grep -Pzq 'map-layer\">\n\t\t\t\t<div class=\"trip-hero-map-scrim' 'src/routes/trips/[id]/+page.svelte'"
# Kept inside AND re-added outside (two scrims).
mutate duplicated "perl -0pi -e 's#(\t\t\t</div>\n)(\t\t\\{/if\\}\n\t\t<div class=\"trip-hero-scrim\">)#\$1\t\t\t<div class=\"trip-hero-map-scrim\"></div>\n\$2#' 'src/routes/trips/[id]/+page.svelte' && [ \$(grep -c 'trip-hero-map-scrim\"' 'src/routes/trips/[id]/+page.svelte') -eq 2 ]"
