#!/bin/bash

export DISABLE_AUTOBREW=1

mkdir -p ~/.R
echo -e "CC17=$CC" > ~/.R/Makevars
sed -i 's/CUBA_DIR=Cuba/CUBA_DIR=Cuba\nC_STD=C17/' src/Makevars

# shellcheck disable=SC2086
${R} CMD INSTALL --build . ${R_ARGS}
