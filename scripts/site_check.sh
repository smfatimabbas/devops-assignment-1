#!/bin/bash
# site_check.sh - checks that the web server on localhost answers with HTTP 200.

URL="http://localhost"

# -s silent, -o /dev/null throws the page away, -w prints only the status code
CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$CODE" = "200" ]; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') OK"
    exit 0
else
    # curl gives 000 when nothing is listening (e.g. apache2 stopped)
    echo "$(date '+%Y-%m-%d %H:%M:%S') FAIL $CODE"
    exit 1
fi
