#!/bin/bash
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh ./get-docker.sh

sudo usermod -aG docker cuicui
sudo apt install kubectl -y

curl -s https://raw.githubusercontent.com/k3d-io/k3d/main/install.sh | bash

