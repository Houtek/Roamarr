# shellcheck shell=bash disable=SC2034  # sourced by pr-gates.sh, which reads the MUT_* variables
# G5 mutations for the {#if} leading-space fix (maps texture line, security 2FA line).
# Each asserts it changed the file; the render tests must FAIL on every one.
MUT_FILES="src/routes/general/+page.svelte src/routes/profile/security/+page.svelte"
MUT_TESTS="src/routes/general/general.test.ts src/routes/profile/security/security-page.test.ts"
MUT_PREP=""
# The original bug, maps page only.
mutate texture-space-gone "sed -i \"s/ready{#if m.textureImportedAt}{' '}(downloaded/ready{#if m.textureImportedAt} (downloaded/\" src/routes/general/+page.svelte && grep -q 'ready{#if m.textureImportedAt} (downloaded' src/routes/general/+page.svelte"
# The original bug, security page only.
mutate since-space-gone "sed -i \"s/Enabled{#if tfa.enabledAt}{' '}since/Enabled{#if tfa.enabledAt} since/\" src/routes/profile/security/+page.svelte && grep -q 'Enabled{#if tfa.enabledAt} since' src/routes/profile/security/+page.svelte"
# An empty expression instead of the space: still trimmed.
mutate empty-expression "sed -i \"s/{' '}since/{''}since/\" src/routes/profile/security/+page.svelte && grep -q \"{''}since\" src/routes/profile/security/+page.svelte"
