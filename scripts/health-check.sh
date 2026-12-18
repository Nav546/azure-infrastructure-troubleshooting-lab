#!/bin/bash

echo "=== System Information ==="
hostname
uptime

echo "=== Memory Usage ==="
free -h

echo "=== Disk Usage ==="
df -h /

echo "=== Nginx Service Status ==="
systemctl is-active nginx

echo "=== Nginx Configuration Check ==="
sudo nginx -t

echo "=== Local HTTP Health Check ==="
curl -I --max-time 5 http://localhost
