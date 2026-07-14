#!/bin/bash
set -e

# Start all compose stacks

echo "WARNING: This will start all compose stacks."
read -r -p "Are you sure? (y/n): " -n 1
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Starting all compose stacks..."
    docker compose -f htpcServices.yml --env-file HTPC/HTPC_envValues.env up -d --build
    docker compose -f kidsComicServices.yml --env-file KIDS/KIDS_envValues.env up -d --build
    docker compose -f observabilityServices.yml --env-file OBSERVER/OBSERVER_envValues.env up -d --build
    echo "All stacks have been started."
else
    echo "Cancelled."
fi
