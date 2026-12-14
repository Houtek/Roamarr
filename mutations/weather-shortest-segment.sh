# shellcheck shell=bash disable=SC2034  # sourced by pr-gates.sh, which reads the MUT_* variables
# G5 mutations for the weather shortest-segment rule (#29). Each asserts it changed the file.
MUT_FILES="src/lib/server/weather.ts"
MUT_TESTS="src/lib/server/weather.test.ts"
MUT_PREP=""
# Back to master: the first overlapping closed segment in row order wins.
mutate first-wins "sed -i 's#if (start > targetDayEnd || end < targetDayStart) continue;#if (start <= targetDayEnd \&\& end >= targetDayStart) return s;#' src/lib/server/weather.ts && grep -q 'end >= targetDayStart) return s;' src/lib/server/weather.ts"
# Longest instead of shortest.
mutate longest "sed -i 's#length < closedLength#length > closedLength || closedLength === Infinity#' src/lib/server/weather.ts && grep -q 'length > closedLength' src/lib/server/weather.ts"
# Tie broken by the earliest start.
mutate earliest-tie "sed -i 's#start > closedStart#start < closedStart#' src/lib/server/weather.ts && grep -q 'start < closedStart' src/lib/server/weather.ts"
# No tie-breaker: the first in row order wins a tie.
mutate no-tie "sed -i 's# || (length === closedLength \&\& start > closedStart)##' src/lib/server/weather.ts && ! grep -q 'length === closedLength' src/lib/server/weather.ts"
