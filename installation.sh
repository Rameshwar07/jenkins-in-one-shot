#!/bin/bash

# Update system packages
sudo apt update && sudo apt upgrade -y

# Install Java (Jenkins requires Java, OpenJDK 17 is compatible)
sudo apt install openjdk-17-jdk -y

# Add Jenkins repository key
sudo wget -O /usr/share/keyrings/jenkins-keyring.asc https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key

# Add Jenkins repository to the sources list
echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian binary/" | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

# Update package list with Jenkins repo
sudo apt update

# Install Jenkins
sudo apt install jenkins -y

# Start and enable Jenkins service
sudo systemctl start jenkins
sudo systemctl enable jenkins

# Display Jenkins initial admin password
echo "Jenkins installed successfully. Initial admin password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword

