#!/bin/bash

export PATH="/root/.pi/agent/bin:$PATH"


ping -c 1 google.com && bash /pi-agent/install/local-update.sh || echo ::

set -xe
exec pi --approve "$@"
