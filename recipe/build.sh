#!/bin/bash

export DISABLE_AUTOBREW=1

mkdir -p ~/.R
echo -e "CC17=$CC" > ~/.R/Makevars
sed -i 's/@DEFS@/@DEFS@ -std=c17/' src/Cuba/makefile.in

# shellcheck disable=SC2086
${R} CMD INSTALL --build . ${R_ARGS} || cat src/Cuba/makefile
