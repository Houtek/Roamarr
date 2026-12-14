# shellcheck shell=bash disable=SC2034  # sourced by pr-gates.sh, which reads the MUT_* variables
# G5 mutations for carrier-neutral mail holds (#30). Each asserts it changed the file.
MUT_FILES="src/lib/components/MailHoldsPanel.svelte src/lib/server/tripMailHolds.ts src/lib/server/mailHoldCoverage.ts"
MUT_TESTS="src/lib/components/MailHoldsPanel.test.ts src/lib/server/tripMailHolds.test.ts src/lib/server/mailHoldCoverage.test.ts"
MUT_PREP=""
P=src/lib/components/MailHoldsPanel.svelte
# Coverage notes shown without any hold (master behaviour).
mutate notes-without-holds "sed -i 's#{\#if holds.length > 0}#{\#if true}#' $P && grep -q '{#if true}' $P"
# USPS link always shown (master behaviour).
mutate link-always "sed -i 's#{\#if showUspsLink}#{\#if true}#' $P && grep -q '{#if true}' $P"
# Link ignores what is typed in the add form.
mutate link-ignores-typed "sed -i 's#isUsps(newCarrier) || ##' $P && ! grep -q 'isUsps(newCarrier)' $P"
# Add form pre-filled with USPS again.
mutate form-default-usps "sed -i 's#name=\"carrier\" label={m.mail_holds_carrier_label()} value=\"\"#name=\"carrier\" label={m.mail_holds_carrier_label()} value=\"USPS\"#' $P && grep -q 'value=\"USPS\"' $P"
# Server falls back to USPS for a blank carrier.
mutate server-default-usps "sed -i \"s#'carrier', { max: 40 }) ?? '';#'carrier', { max: 40 }) ?? 'USPS';#\" src/lib/server/tripMailHolds.ts && grep -q \"?? 'USPS';\" src/lib/server/tripMailHolds.ts"
# First suggested window names USPS again.
mutate suggest-usps "sed -i \"s#carrier: '', addressLabel: null }#carrier: 'USPS', addressLabel: null }#\" src/lib/server/mailHoldCoverage.ts && grep -q \"carrier: 'USPS', addressLabel: null }\" src/lib/server/mailHoldCoverage.ts"
