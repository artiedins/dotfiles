#!/bin/bash


apk update

apk upgrade

apk add nano

apk add git

apk add tzdata
cp /usr/share/zoneinfo/America/Los_Angeles /etc/localtime
echo "America/Los_Angeles" > /etc/timezone

apk cache clean
