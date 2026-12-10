#!/bin/sh

if [ $(julia _test_julia.jl) = "hello4" ]
then
    echo "Julia test (hello world) succeeded"
    exit 0
else
    echo "Julia test (hello world) FAILED"
    exit 1
fi
