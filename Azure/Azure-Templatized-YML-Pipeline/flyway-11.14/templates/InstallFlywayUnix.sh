#!/bin/bash

# TODO - check for flyway on PATH before install

FLYWAY_VERSION="11.9.2"

echo "Downloading and unzipping Flyway ${FLYWAY_VERSION}..."
curl -sS "https://download.red-gate.com/maven/release/com/redgate/flyway/flyway-commandline/${FLYWAY_VERSION}/flyway-commandline-${FLYWAY_VERSION}-linux-x64.tar.gz" | tar xz >/dev/null
export PATH="$(System.DefaultWorkingDirectory)/flyway-${FLYWAY_VERSION}:$PATH"
flyway --version
