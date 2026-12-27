#!/bin/bash
set -ex

cd native
PYTHONPATH=$PWD/../src python build_binaries.py
# there are no remoting binaries for macOS
if [ "$(uname -s)" != "Darwin" ]; then
  PYTHONPATH=$PWD/../src python build_remoting.py
fi
# the C parser bundled with fmi-rs relies on pre-C23 declarations
CFLAGS="$CFLAGS -std=gnu17" PYTHONPATH=$PWD/../src python build_container_fmu.py
cd ..

python -m pip install --no-deps --no-build-isolation -vv .
