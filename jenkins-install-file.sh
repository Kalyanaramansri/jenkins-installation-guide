
#!/bin/bash
set -e

echo "===== Updating Ubuntu ====="
sudo apt update
sudo apt upgrade -y

echo "===== Installing Java 21 and dependencies ====="
sudo apt install -y fontconfig openjdk-21-jre curl wget

echo "===== Verifying Java ====="
java -version

echo "===== Adding Jenkins LTS Repository ====="
sudo mkdir -p /usr/share/keyrings

sudo curl -fsSL \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key \
  -o /usr/share/keyrings/jenkins-keyring.asc

echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
  | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

echo "===== Installing Jenkins ====="
sudo apt update
sudo apt install -y jenkins

echo "===== Starting Jenkins Service ====="
sudo systemctl enable jenkins
sudo systemctl start jenkins

echo "===== Jenkins Service Status ====="
sudo systemctl status jenkins --no-pager

echo "===== Jenkins Version ====="
sudo jenkins --version

echo "===== Initial Admin Password ====="
sudo cat /var/lib/jenkins/secrets/initialAdminPassword

echo "===== Installation Completed ====="
