#!/usr/bin/env bash
set -ex

${CC} test-consumer.c -I"$PREFIX/include/harfbuzz" -L"$PREFIX/lib" -lharfbuzz -o hb-consumer
./hb-consumer ./test/api/fonts/Inconsolata-Regular.abc.ttf
hb-shape ./test/api/fonts/Inconsolata-Regular.abc.ttf abc
