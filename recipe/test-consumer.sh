#!/usr/bin/env bash
set -ex

${CC} ${CFLAGS} ${LDFLAGS} test-consumer.c -I"$PREFIX/include/harfbuzz" -lharfbuzz -o hb-consumer
./hb-consumer ./test/api/fonts/Inconsolata-Regular.abc.ttf
hb-shape ./test/api/fonts/Inconsolata-Regular.abc.ttf abc
