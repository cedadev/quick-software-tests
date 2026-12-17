#!/bin/bash
all_out=$1
err_out=$2
lib=$3

this_out=/tmp/.R_out.$$

echo "=== $lib ===" > $this_out
echo "library($lib)" | R --no-save >> $this_out 2>&1
status=$?

if [ $status -eq 0 ]
then
	echo "$lib: success"
else
	echo "$lib: FAIL"
	cat $this_out >> $err_out
fi
cat $this_out >> $all_out
rm $this_out
