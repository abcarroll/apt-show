#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
apt-cache() { [[ $2 != missing ]] && echo "Package: $2"; }
apt-get() { echo "changes $2"; }
apt-file() { [[ $2 != fallback ]] && echo "files $2"; }
dpkg-query() { echo "installed $2"; }
export -f apt-cache apt-get apt-file dpkg-query
expect() {
    local status=$1 result=0
    shift
    output=$(./apt-show "$@") || result=$?
    [[ $result == "$status" ]]
}
expect 0 --help
expect 2 2>/dev/null
expect 2 -- --invalid 2>/dev/null
expect 0 bash fallback
[[ $output == *'changes bash'*'files bash'*'installed fallback'* ]]
expect 0 --offline bash:amd64
[[ $output == *'installed bash:amd64'* && $output != *changes* ]]
expect 1 missing bash
[[ $output == *'files bash'* ]]
source ./apt-show-completion
COMP_WORDS=(apt-show --off)
COMP_CWORD=1
_apt_show
[[ ${COMPREPLY[0]} == --offline ]]
echo 'CLI and completion tests passed'
