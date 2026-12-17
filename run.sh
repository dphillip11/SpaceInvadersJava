#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"

if [ ! -f target/game.jar ]; then
    ./build.sh
fi
exec java -jar target/game.jar
