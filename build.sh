#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"

rm -rf target
mkdir -p target/classes
find src/main/java -name '*.java' > target/sources.txt
javac -d target/classes @target/sources.txt
cp -r src/main/resources/. target/classes/
jar --create --file target/game.jar --main-class SpaceEvaders.Application -C target/classes .

echo "Built target/game.jar"
