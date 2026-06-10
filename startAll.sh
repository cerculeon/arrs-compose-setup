#!/bin/bash

# Start all compose stacks using the 'arrs' project name

echo "WARNING: This will start all arrs compose stacks."
read -p "Are you sure? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Starting all arrs compose stacks..."
    docker compose -p arrs -f htpcServices.yml --env-file HTPC/HTPC_envValues.env up -d --build
    docker compose -p arrs -f kidsComicServices.yml --env-file KIDS/KIDS_envValues.env up -d --build
    docker compose -p arrs -f observabilityServices.yml --env-file OBSERVER/OBSERVER_envValues.env up -d --build
    echo "All arrs stacks have been started."
else
    echo "Cancelled."
fi
