#!/bin/bash

export DISABLE_AUTOBREW=1

mkdir -p ~/.R
echo -e "CC17=$CC" > ~/.R/Makevars
export CFLAGS="${CFLAGS} -std=c17"

# shellcheck disable=SC2086
${R} CMD INSTALL --build . ${R_ARGS}
