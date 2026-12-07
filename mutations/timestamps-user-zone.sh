# shellcheck shell=bash disable=SC2034  # sourced by pr-gates.sh, which reads the MUT_* variables
# G5 mutations for the timestamps-in-user-zone fix (context zone as formatDateTime fallback).
MUT_FILES="src/lib/dateFormatContext.svelte.ts"
MUT_TESTS="src/lib/dateFormatContext.test.ts"
MUT_PREP=""
# Context zone ignored: the original bug.
mutate zone-ignored "sed -i 's#timeZone: opts?.timeZone ?? ctx.timeZone#timeZone: opts?.timeZone#' src/lib/dateFormatContext.svelte.ts && grep -q 'timeZone: opts?.timeZone$' src/lib/dateFormatContext.svelte.ts"
# Context zone overrides an explicit one.
mutate ctx-wins "sed -i 's#timeZone: opts?.timeZone ?? ctx.timeZone#timeZone: ctx.timeZone ?? opts?.timeZone#' src/lib/dateFormatContext.svelte.ts && grep -q 'ctx.timeZone ?? opts' src/lib/dateFormatContext.svelte.ts"
