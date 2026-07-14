#!/bin/bash

# Tear down all compose stacks

echo "WARNING: This will tear down all compose stacks."
read -p "Are you sure? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Tearing down all compose stacks..."
    docker compose -f htpcServices.yml --env-file HTPC/HTPC_envValues.env down
    docker compose -f kidsComicServices.yml --env-file KIDS/KIDS_envValues.env down
    docker compose -f observabilityServices.yml --env-file OBSERVER/OBSERVER_envValues.env down
    echo "All stacks have been torn down."
else
    echo "Cancelled."
fi
