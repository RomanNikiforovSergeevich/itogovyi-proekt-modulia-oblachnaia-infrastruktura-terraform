#cloud-config
package_update: true
package_upgrade: true

packages:
  - apt-transport-https
  - ca-certificates
  - curl
  - gnupg
  - lsb-release
  - jq

write_files:
  - path: /home/ubuntu/docker-compose.yml
    owner: ubuntu:ubuntu
    permissions: '0644'
    content: |
      ${indent(6, docker_compose_yaml)}

runcmd:
  - curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
  - echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null
  - apt-get update
  - apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
  - usermod -aG docker ubuntu
  - systemctl enable docker
  - systemctl start docker

  - curl -sSL https://storage.yandexcloud.net/yandexcloud-yc/install.sh | bash
  - echo 'export PATH=$PATH:/home/ubuntu/yandex-cloud/bin' >> /home/ubuntu/.bashrc

  - |
    sleep 15

    sudo -u ubuntu /home/ubuntu/yandex-cloud/bin/yc config profile create default --use-metadata-credentials

    SECRET_ID="${secret_id}"
    DB_PASSWORD=$(sudo -u ubuntu /home/ubuntu/yandex-cloud/bin/yc lockbox payload get --secret-id "$SECRET_ID" --key password)

    echo "$DB_PASSWORD" | tee /home/ubuntu/db_password.txt > /dev/null
    chown ubuntu:ubuntu /home/ubuntu/db_password.txt
    chmod 600 /home/ubuntu/db_password.txt

    echo "cloud-init: db_password.txt created successfully"

  - |
    sleep 5
    cd /home/ubuntu
    docker compose up -d
    echo "cloud-init: application started"
