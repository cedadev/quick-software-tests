#!/bin/bash

all_out=all_imports_output.$$
err_out=all_imports_output_where_failed.$$

rm -f $all_out $this_out $err_out

# parallelise test_all_imports
num_par=64
nproc=$(nproc)
if [ $num_par -gt $nproc ]
then
    num_par=$nproc
fi

ls $(dirname $(which R))/../lib/R/library | egrep -v '^translations$' | \
    xargs -P $num_par -n1 bash ./_test_import.sh $all_out $err_out

rm -f $this_out

echo "for full output see $all_out"

if [ -e $err_out ]
then
    echo "***** THERE WAS ONE OR MORE FAILURE *****"
    echo "for error output see $err_out"
    exit 1
else
    echo "No failures"
fi

