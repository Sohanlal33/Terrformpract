#!/bin/bash

# Update system packages
sudo dnf update -y

# Install Java 17 (Amazon Corretto)
sudo dnf install java-17-amazon-corretto -y

# Install Git
sudo dnf install git -y

# Install Jenkins
sudo wget -O /etc/yum.repos.d/jenkins.repo \
    https://pkg.jenkins.io/redhat-stable/jenkins.repo
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io.key
sudo dnf install jenkins -y
sudo systemctl enable jenkins
sudo systemctl start jenkins

# Install Terraform (Latest version 1.13.3)
sudo dnf install -y dnf-plugins-core
sudo dnf config-manager --add-repo https://rpm.releases.hashicorp.com/AmazonLinux/hashicorp.repo
sudo dnf install terraform -y

# Install kubectl (Latest stable version)
K8S_VERSION=$(curl -L -s https://dl.k8s.io/release/stable.txt)
ARCH=$(uname -m)
if [ "$ARCH" == "x86_64" ]; then
    ARCH="amd64"
else
    ARCH="arm64"
fi
curl -LO "https://dl.k8s.io/release/${K8S_VERSION}/bin/linux/${ARCH}/kubectl"
chmod +x kubectl
sudo mv kubectl /usr/local/bin/

# Verify installations
java -version
git --version
jenkins --version
terraform -version
kubectl version --client

