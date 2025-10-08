
# ----------------------------
# Update and install packages
# ----------------------------

  ```bash

sudo apt update && sudo apt upgrade -y
sudo apt install -y nginx git mysql-client curl jq awscli

  ```bash

# ----------------------------
# Install Node.js 18 LTS
# ----------------------------
  ```bash

curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

  ```bash
# ----------------------------
# Install PM2 globally
# ----------------------------
  ```bash

sudo npm install -g pm2

  ```bash

# ----------------------------
# Clone EpicBook repository
# ----------------------------

  ```bash

cd /home/ubuntu
git clone https://github.com/pravinmishraaws/theepicbook.git
cd theepicbook

  ```bash

# Install Node.js dependencies

  ```bash

npm install

  ```bash

# ----------------------------
# Fetch DB credentials from AWS Secrets Manager
# ----------------------------

  ```bash

SECRET_NAME="epicbook-db-secret"  # Replace with your secret name
REGION="us-east-1"                # Replace with your region

DB_SECRET_JSON=$(aws secretsmanager get-secret-value \
    --secret-id $SECRET_NAME \
    --region $REGION \
    --query SecretString \
    --output text)

export DB_HOST=$(echo $DB_SECRET_JSON | jq -r .DB_HOST)
export DB_USER=$(echo $DB_SECRET_JSON | jq -r .DB_USER)
export DB_PASSWORD=$(echo $DB_SECRET_JSON | jq -r .DB_PASSWORD)
export DB_NAME=$(echo $DB_SECRET_JSON | jq -r .DB_NAME)
export DB_PORT=$(echo $DB_SECRET_JSON | jq -r .DB_PORT)
export DB_SSL=$(echo $DB_SECRET_JSON | jq -r .DB_SSL)

  ```bash

# ----------------------------
# Start Node.js backend using PM2
# ----------------------------
  ```bash

pm2 start server.js --name epicbook-api
pm2 save
pm2 status

  ```bash

# ----------------------------
# Configure Nginx
# ----------------------------

  ```bash

sudo tee /etc/nginx/sites-available/default >/dev/null <<'NGINX_CONF'
server {
    listen 80 default_server;
    listen [::]:80 default_server;
    server_name _;
    root /var/www/epicbook;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    location /api/ {
        proxy_pass http://localhost:8080/;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_set_header X-Forwarded-For $remote_addr;
        proxy_cache_bypass $http_upgrade;
    }
}

  ```bash

# Start the backend with PM2:
pm2 start server.js --name epicbook-api



# Enable and start Nginx
sudo systemctl enable nginx
sudo systemctl restart nginx


  ```bash
