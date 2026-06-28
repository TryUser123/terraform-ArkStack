#!/bin/bash

apt update -y
apt install -y docker.io

systemctl enable docker
systemctl start docker

# Wait a few seconds for Docker service to become ready
sleep 10


mkdir -p /home/ubuntu/nginx


cat > /home/ubuntu/nginx/index.html <<EOF
<html>
  <head>
    <title>ArkStack Assessment</title>
  </head>
  <body>
    <h1>Angelina Chow</h1>
    <p>Deployed using Terraform, Docker and Nginx.</p>
  </body>
</html>
EOF


docker run -d \
  --name nginx \
  --restart unless-stopped \
  -p 80:80 \
  -v /home/ubuntu/nginx/index.html:/usr/share/nginx/html/index.html:ro \
  nginx