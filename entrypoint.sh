#!/bin/bash

export PATH="/root/.pi/agent/bin:$PATH"

bash /pi-agent/install/local-update.sh || echo ::

set -xe
exec pi --approve "$@"
