#!/bin/bash

set -e

apt-get update
apt-get install -y docker.io

systemctl enable --now docker


docker pull ealen/echo-server:latest

chmod +x /home/vagrant/ping_pong.sh