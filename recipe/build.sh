#!/bin/bash

export DISABLE_AUTOBREW=1

mkdir -p ~/.R
echo -e "CC17=$CC" > ~/.R/Makevars

# shellcheck disable=SC2086
${R} CMD INSTALL --build . ${R_ARGS}
