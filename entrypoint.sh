#!/bin/bash

export PATH="/root/.pi/agent/bin:$PATH"

# Start SSH Agent and add keys
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/* 2>/dev/null || true

ping -c 1 google.com && bash /pi-agent/install/local-update.sh || echo ::

set -xe
exec pi --approve "$@"
