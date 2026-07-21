#!/bin/bash
set -euo pipefail

if [ "${1:-}" = "yes" ]; then
    echo "Argument is 'yes'. Running docker compose up -d..."
    docker compose -f homeAssistantServices.yml --env-file HOMEASSISTANT/HOMEASSISTANT_envValues.env up -d --build
else
    echo "Argument is not 'yes'. Running docker compose config..."
    docker compose -f homeAssistantServices.yml --env-file HOMEASSISTANT/HOMEASSISTANT_envValues.env config >HOMEASSISTANTconfig.yml
fi

echo "Home Assistant stack command finished."
