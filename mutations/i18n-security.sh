# shellcheck shell=bash disable=SC2034  # sourced by pr-gates.sh, which reads the MUT_* variables
# G5 mutations for the security/MCP clients i18n branch (i18n-security): sourced by pr-gates.sh.
# Each mutation changes a catalog English value, drops a tag from a markup message, drops a
# snippet the page passes, or wires a call site to the wrong key; the new/tightened tests must fail.
# Every sed is followed by a grep so a non-matching sed fails.
MUT_FILES="messages/en.json src/routes/profile/security/+page.svelte src/routes/profile/security/+page.server.ts"
MUT_TESTS="src/routes/profile/security/security-catalog.test.ts src/routes/profile/security/security.test.ts src/routes/profile/security/security-page.test.ts"
MUT_PREP="npx paraglide-js compile --project ./project.inlang"
mutate plural-text "sed -i 's#\"countPlural=one\": \"{count} backup code remaining.\"#\"countPlural=one\": \"{count} backup codes remaining.\"#' messages/en.json && grep -q '\"countPlural=one\": \"{count} backup codes remaining.\"' messages/en.json"
mutate reauth-text "sed -i 's#Needs re-authorization: Roamarr#Needs reauthorization: Roamarr#' messages/en.json && grep -q 'Needs reauthorization' messages/en.json"
mutate mismatch-text "sed -i 's#\"security_password_error_mismatch\": \"Passwords do not match.\"#\"security_password_error_mismatch\": \"Passwords differ.\"#' messages/en.json && grep -q 'Passwords differ.' messages/en.json"
mutate step-drops-tag "sed -i 's#{\\#strong}Add custom connector{/strong}#Add custom connector#' messages/en.json && ! grep -q '{#strong}Add custom connector' messages/en.json"
mutate page-drops-snippet "sed -i 's#message={m.security_mcp_openwebui_note} {code}#message={m.security_mcp_openwebui_note}#' src/routes/profile/security/+page.svelte && ! grep -q 'security_mcp_openwebui_note} {code}' src/routes/profile/security/+page.svelte"
mutate page-wrong-key "sed -i 's#{pk.name ?? m.security_passkey_unnamed()}#{pk.name ?? m.security_passkey_unknown_device()}#' src/routes/profile/security/+page.svelte && ! grep -q 'm.security_passkey_unnamed()' src/routes/profile/security/+page.svelte"
mutate server-wrong-key "sed -i 's#errors.newPassword = m.security_password_error_too_short()#errors.newPassword = m.security_password_error_too_long()#' src/routes/profile/security/+page.server.ts && ! grep -q 'm.security_password_error_too_short()' src/routes/profile/security/+page.server.ts"
mutate flash-wrong-key "sed -i 's#setFlash(cookies, m.security_password_flash_changed())#setFlash(cookies, m.security_mcp_flash_token_revoked())#' src/routes/profile/security/+page.server.ts && ! grep -q 'm.security_password_flash_changed()' src/routes/profile/security/+page.server.ts"
