#!/bin/bash

export PATH="/root/.pi/agent/bin:$PATH"

bash /install/local-update.sh || echo ::

set -xe
exec pi --approve "$@"
