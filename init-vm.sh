#!/bin/bash
su -
apt update
apt install -y openssh-server sudo vagrant virt-manager
usermod -aG sudo cuicui
usermod -aG libvirt cuicui

su - cuicui
ip a
