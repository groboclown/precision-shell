#!/bin/bash

# desc: a failed command before a newline does not stop the script by default.
# requires: +echo +is-eq -newline-and

"${FS}" -c 'is-eq 1 2
echo continued' >out.txt 2>err.txt
res=$?

if [ "${res}" -ne 0 ] || [ "$( cat out.txt )" != 'continued' ] || [ "$( cat err.txt )" != 'ERROR is-eq: 2' ] ; then
    echo "Expected the newline to behave like ;, got exit code ${res}"
    cat out.txt err.txt
    exit 1
fi
