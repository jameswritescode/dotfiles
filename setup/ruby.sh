#!/bin/bash

mise use --global ruby

if  [[ "$OSTYPE" == "darwin"* ]]; then
    BUNDLE_JOBS=$(($(sysctl -n hw.ncpu) - 1))
else
    BUNDLE_JOBS=$(($(nproc) - 1))
fi

bundle config --global jobs $BUNDLE_JOBS
