# shellcheck shell=bash disable=SC2034  # sourced by pr-gates.sh, which reads the MUT_* variables
# G5 mutations for the map-hero actions button fix (opaque tint tokens on .app-user-summary).
MUT_FILES="src/app.css"
MUT_TESTS="src/lib/themeScheme.test.ts"
MUT_PREP=""
# Rule gone: the original bug.
mutate rule-removed "sed -i 's#\.trip-hero--map \.app-user-summary {#.trip-hero--map .app-user-summary-gone {#' src/app.css && grep -q 'app-user-summary-gone {' src/app.css"
# Tint still over transparent (only the shadow fixed).
mutate still-transparent "sed -i '/\.trip-hero--map \.app-user-summary {/,/}/s#var(--theme-panel-solid))#transparent)#' src/app.css && sed -n '/\.trip-hero--map \.app-user-summary {/,/}/p' src/app.css | grep -q '18%, transparent)'"
# Hover token not overridden.
mutate hover-missing "sed -i '/\.trip-hero--map \.app-user-summary {/,/}/{/--theme-active-strong:/d}' src/app.css && ! sed -n '/\.trip-hero--map \.app-user-summary {/,/}/p' src/app.css | grep -q 'theme-active-strong'"
# Percentage drifts from the root token.
mutate wrong-percent "sed -i '/\.trip-hero--map \.app-user-summary {/,/}/s#var(--theme-brand) 18%#var(--theme-brand) 30%#' src/app.css && sed -n '/\.trip-hero--map \.app-user-summary {/,/}/p' src/app.css | grep -q 'brand) 30%'"
# Hero text shadow kept.
mutate shadow-kept "sed -i '/\.trip-hero--map \.app-user-summary {/,/}/{/text-shadow: none;/d}' src/app.css && ! sed -n '/\.trip-hero--map \.app-user-summary {/,/}/p' src/app.css | grep -q 'text-shadow'"
