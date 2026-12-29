# shellcheck shell=bash disable=SC2034  # sourced by pr-gates.sh, which reads the MUT_* variables
# G5 mutations for the backup i18n branch (i18n-backup): sourced by pr-gates.sh.
# Each mutation either changes a catalog English value or wires a call site to the wrong key;
# the new/tightened tests must fail. Every sed is followed by a grep so a non-matching sed fails.
MUT_FILES="messages/en.json src/routes/backup/+page.svelte src/routes/backup/+page.server.ts"
MUT_TESTS="src/routes/backup/backup-catalog.test.ts src/routes/backup/backup.test.ts"
MUT_PREP="npx paraglide-js compile --project ./project.inlang"
mutate status-text "sed -i 's#\"backup_auto_status_enabled\": \"Status: enabled#\"backup_auto_status_enabled\": \"State: enabled#' messages/en.json && grep -q '\"backup_auto_status_enabled\": \"State: enabled' messages/en.json"
mutate delete-confirm-text "sed -i 's#This removes the stored archive permanently#This deletes the stored archive#' messages/en.json && grep -q 'This deletes the stored archive' messages/en.json"
mutate flash-deleted-text "sed -i 's#\"backup_flash_auto_deleted\": \"Deleted automatic backup#\"backup_flash_auto_deleted\": \"Removed automatic backup#' messages/en.json && grep -q 'Removed automatic backup' messages/en.json"
mutate wrong-type-text "sed -i 's#\"Upload a Roamarr MongrelDB backup#\"Upload a MongrelDB backup#' messages/en.json && grep -q '\"Upload a MongrelDB backup' messages/en.json"
mutate page-wrong-key "sed -i 's#m.backup_pending_database_only()#m.backup_pending_attachments()#' src/routes/backup/+page.svelte && ! grep -q 'm.backup_pending_database_only()' src/routes/backup/+page.svelte"
mutate server-wrong-key "sed -i 's#error: m.backup_error_interval()#error: m.backup_error_retention()#' src/routes/backup/+page.server.ts && ! grep -q 'm.backup_error_interval()' src/routes/backup/+page.server.ts"
mutate flash-wrong-key "sed -i 's#setFlash(cookies, m.backup_flash_auto_saved())#setFlash(cookies, m.backup_flash_restore_cancelled())#' src/routes/backup/+page.server.ts && ! grep -q 'm.backup_flash_auto_saved()' src/routes/backup/+page.server.ts"
