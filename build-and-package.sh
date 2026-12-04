#!/bin/bash

SRC_DIR=$(pwd)
BUILD_DIR=/tmp/build
OUT_DIR=$SRC_DIR/out

mkdir $OUT_DIR
mkdir $BUILD_DIR

cd $BUILD_DIR

cmake -DBUILD_SHARED_LIBS=ON -DCMAKE_BUILD_TYPE=Release $SRC_DIR
make package

mv *.deb $OUT_DIR
mv *.tar.gz $OUT_DIR
