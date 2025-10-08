# eoicbook-with-Terraform-modules-on-aws
# EpicBook Manual Installation Guide

This guide covers manual deployment of the EpicBook application on an Ubuntu EC2 instance for both **development** and **production**.

---

## 1. Launch EC2 Instance
- Ubuntu 22.04 LTS
- Instance type: `t2.micro` (or larger for production)
- Attach a security group allowing:
  - SSH (22)
  - HTTP (80)
  - Node.js app port (8080)
- Assign a key pair for SSH access

---

## 2. SSH into the EC2 Instance
```bash
ssh -i "xapic-key.pem" ubuntu@<EC2_PUBLIC_IP>


3. Update and Install Required Packages

'''bash

sudo apt update && sudo apt upgrade -y
sudo apt install -y nginx git mysql-client curl jq awscli

'''bash

4. Install Node.js and PM2

'''bash

curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs
sudo npm install -g pm2

'''bash