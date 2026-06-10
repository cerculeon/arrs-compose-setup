#!/bin/bash

if [ "$1" == "yes" ]; then
    echo "Argument is 'yes'. Running docker compose up -d..."
    docker compose -p arrs -f kidsComicServices.yml --env-file KIDS/KIDS_envValues.env up -d --build
else
    echo "Argument is not 'yes'. Running docker compose config..."
    docker compose -p arrs -f kidsComicServices.yml --env-file KIDS/KIDS_envValues.env config >KIDSconfig.yml
fi

echo "Kids comic stack command finished."
