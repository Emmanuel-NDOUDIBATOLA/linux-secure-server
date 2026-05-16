sudo apt update && sudo apt upgrade -y
sudo apt install -y vim curl wget net-tools openssh-server openssh-client
sudo hostnamectl set-hostname linux-secure-server
sudo nano /etc/hosts
sudo useradd -m -s /bin/bash student
sudo usermod -aG sudo student
sudo passwd student
sudo systemctl status ssh
whoami
sudo useradd -m -s /usr/sbin/nologin webservice
sudo mkdir -p /var/www/webservice
sudo chown webservice:webservice /var/www/webservice
sudo chmod 750 /var/www/webservice
ls -ld /var/www/webservice
drwxr-x--- webservice webservice
sudo nano /etc/sudoers.d/student_permissions
sudo visudo -c -f /etc/sudoers.d/student_permissions
ls -la /etc/passwd /etc/shadow /etc/sudoers
grep webservice /etc/passwd
ls -ld /var/www/webservice
sudo apt update
sudo visudo -c -f /etc/sudoers.d/student_permissions
sudo apt install git -y
git config --global user.name "Emmanuel-NDOUDIBATOLA"
git config --global user.email "ndoudibatola@gmail.com"
mkdir linux-secure-server
cd linux-secure-server
mkdir config screenshots documentation
cp /etc/hostname config/
cp /etc/hosts config/
cp /etc/ssh/sshd_config config/
cp /etc/sudoers.d/student_permissions config/
sudo ufw status verbose > config/ufw_status.txt
ls -la /etc/passwd /etc/shadow /etc/sudoers > config/system_permissions.txt
nano README.md
sudo poweroff
ssh student@localhost
sudo systemctl enable ssh
sudo cp /etc/ssh/sshd_config /etc/ssh/sshd_config.bak
hostname
id student
ssh-keygen -t ed25519 -c "student@linux-secure-server"
ls ~/.ssh
whoami
ssh-keygen -t ed25519 -c "student@linux-secure-server"
ls ~/.ssh
ssh-keygen -t ed25519 -c student@linux-secure-server
ls~/.ssh
ls ~/.ssh
which ssh-keygen
ssh-keygen
ls ~/.ssh
sudo nano /etc/ssh/sshd_config
grep "AllowUsers" /etc/ssh/sshd_config
grep "^AllowUsers" /etc/ssh/sshd_config
sudo nano /etc/ssh/sshd_config
grep "^AllowUsers" /etc/ssh/sshd_config
sudo sshd -t
sudo systemctl restart ssh
sudo systemctl status ssh
sudo grep "^PermitRootLogin" /etc/ssh/sshd_config
grep "^AllowUsers" /etc/ssh/sshd_config
cat /etc/ssh/sshd_config
sudo apt install -y ufw
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enbale
sudo ufw status verbose
sudo ufw limit 22/tcp
sudo ufw status numbered
sudo ufw enable
sudo ufw status verbose
sudo apt install nmap -y
nmap -p 22 localhost
ip a
hostname
cat /etc/hosts
id student
su - student
whoami
sudo systemctl status ssh
sudo grep "^PermitRootLogin" /etc/ssh/sshd_config
grep "^AllowUsers" /etc/ssh/sshd_config
grep "^PasswordAuthentication" /etc/ssh/sshd_config
ls ~/.ssh
sudo ufw status verbose
nmap -p 22 localhost
ip a
ssh student@localhost
