#!/bin/bash

# desc: a failed command before a newline stops the script in newline-and mode.
# requires: +echo +is-eq +newline-and

"${FS}" -c 'is-eq 1 2
echo continued' >out.txt 2>err.txt
res=$?

if [ "${res}" -ne 1 ] || [ -s out.txt ] || [ "$( cat err.txt )" != "$( printf 'ERROR is-eq: 2\nFAIL &&\n' )" ] ; then
    echo "Expected the newline to behave like &&, got exit code ${res}"
    cat out.txt err.txt
    exit 1
fi
