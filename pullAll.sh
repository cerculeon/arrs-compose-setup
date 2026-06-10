#!/bin/bash

# Pull latest images for all compose stacks using the 'arrs' project name

echo "WARNING: This will pull latest images for all arrs compose stacks."
read -p "Are you sure? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Pulling latest images for all arrs compose stacks..."
    docker compose -f htpcServices.yml --env-file HTPC/HTPC_envValues.env pull
    docker compose -f kidsComicServices.yml --env-file KIDS/KIDS_envValues.env pull
    docker compose -f observabilityServices.yml --env-file OBSERVER/OBSERVER_envValues.env pull
    echo "All images have been pulled."
else
    echo "Cancelled."
fi
