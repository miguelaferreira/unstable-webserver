#!/usr/bin/env ash
# shellcheck disable=SC2187

set -euo pipefail
IFS=$(printf ' \n\t')

[ -z "${WORK_TIME}" ] && WORK_TIME=2m
[ -z "${EXTRA_TIME}" ] && EXTRA_TIME=2m

echo "==> Starting webserver in ${PWD}"
python3 -m http.server &
pid=$!

echo "==> Letting webserver run for ${WORK_TIME}"
sleep "${WORK_TIME}"

echo "==> Stopping webserver"
kill "${pid}"

echo "==> Keeping container running for an additional ${EXTRA_TIME}"
sleep "${EXTRA_TIME}"

echo "==> Done"
