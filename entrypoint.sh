#!/bin/bash

export PATH="/root/.pi/agent/bin:$PATH"

bash install/local-update.sh

set -xe
exec pi --approve "$@"

