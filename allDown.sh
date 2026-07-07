#!/bin/bash

# Tear down all compose stacks using the 'arrs' project name

echo "WARNING: This will tear down all arrs compose stacks."
read -p "Are you sure? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Tearing down all arrs compose stacks..."
    docker compose -p arrs -f htpcServices.yml --env-file HTPC/HTPC_envValues.env down
    docker compose -p arrs -f kidsComicServices.yml --env-file KIDS/KIDS_envValues.env down
    docker compose -p arrs -f observabilityServices.yml --env-file OBSERVER/OBSERVER_envValues.env down
    echo "All arrs stacks have been torn down."
else
    echo "Cancelled."
fi
