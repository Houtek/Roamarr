# shellcheck shell=bash disable=SC2034  # sourced by pr-gates.sh, which reads the MUT_* variables
# G5 mutations for the Firefox calendar-icon fix in src/lib/pickerInput.ts.
MUT_FILES="src/lib/pickerInput.ts"
MUT_TESTS="src/lib/pickerInput.test.ts"
MUT_PREP=""
# No icon-zone exception: the original bug.
mutate no-exception "sed -i 's#^\t\t\tisFirefox() &&#\t\t\tfalse \&\& isFirefox() \&\&#' src/lib/pickerInput.ts && grep -q 'false && isFirefox()' src/lib/pickerInput.ts"
# Exception for every browser (breaks the right edge in Safari/Chromium).
mutate all-browsers "sed -i 's#^\t\t\tisFirefox() &&#\t\t\ttrue \&\&#' src/lib/pickerInput.ts && grep -qP '^\t\t\ttrue &&' src/lib/pickerInput.ts"
# Exception also for time fields.
mutate time-too "sed -i \"/target.type !== 'time' &&/d\" src/lib/pickerInput.ts && ! grep -q \"target.type !== 'time'\" src/lib/pickerInput.ts"
# Exception for the whole field, not just the icon zone.
mutate whole-field "sed -i 's#event.clientX >= target.getBoundingClientRect().right - FIREFOX_ICON_ZONE_PX#event.clientX >= 0#' src/lib/pickerInput.ts && grep -q 'event.clientX >= 0' src/lib/pickerInput.ts"
