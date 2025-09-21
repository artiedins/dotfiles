#!/bin/bash


docker run -d --name python-dev --restart unless-stopped \
  --network host \
  -v $HOME:/root \
  -w /root \
  python:3.12-alpine sh -c "apk add --no-cache bash && sleep infinity"


echo "docker exec -it python-dev bash"
