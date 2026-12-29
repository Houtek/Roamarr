# shellcheck shell=bash disable=SC2034  # sourced by pr-gates.sh, which reads the MUT_* variables
# G5 mutations for the inline-markup branch (i18n-markup): sourced by pr-gates.sh.
# Each mutation changes a markup message's English text, drops a tag from a message, drops a
# snippet the page passes, or feeds the wrong input; the new tests must fail.
# Every sed is followed by a grep so a non-matching sed fails.
MUT_FILES="messages/en.json src/routes/backup/+page.svelte"
MUT_TESTS="src/routes/backup/backup-catalog.test.ts src/routes/backup/backup-page.test.ts"
MUT_PREP="npx paraglide-js compile --project ./project.inlang"
mutate help-text "sed -i 's#{\\#strong}Garbage collect{/strong}#{\\#strong}Garbage-collect{/strong}#' messages/en.json && grep -q 'Garbage-collect' messages/en.json"
mutate message-drops-tag "sed -i 's#{\\#strong}Flush{/strong}#Flush#' messages/en.json && ! grep -q '{#strong}Flush' messages/en.json"
mutate restore-drops-code "sed -i 's#{\\#code}.mongreldb.tar.gz{/code} file#.mongreldb.tar.gz file#' messages/en.json && ! grep -q '{#code}.mongreldb.tar.gz{/code} file' messages/en.json"
mutate page-drops-snippet "sed -i 's#message={m.backup_download_help} {code} {strong}#message={m.backup_download_help} {code}#' src/routes/backup/+page.svelte && ! grep -q '{code} {strong}' src/routes/backup/+page.svelte"
mutate time-loses-datetime "sed -i 's#<time datetime={pendingRestore.stagedAt}>#<time>#' src/routes/backup/+page.svelte && ! grep -q 'datetime={pendingRestore.stagedAt}' src/routes/backup/+page.svelte"
mutate wrong-directory "sed -i 's#inputs={{ directory: data.autoBackup.directory }}#inputs={{ directory: \"/data\" }}#' src/routes/backup/+page.svelte && ! grep -q 'directory: data.autoBackup.directory' src/routes/backup/+page.svelte"
