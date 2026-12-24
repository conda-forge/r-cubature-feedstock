#!/bin/bash

export DISABLE_AUTOBREW=1

mkdir -p ~/.R
echo -e "CC17=$CC -std=c17" > ~/.R/Makevars
sed -i 's/-D_R_INTERFACE/-D_R_INTERFACE -Wno-implicit-function-declaration/'

# shellcheck disable=SC2086
${R} CMD INSTALL --build . ${R_ARGS}
