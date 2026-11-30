services:
  app:
    image: cr.yandex/${registry_id}/app:latest
    container_name: fastapi-app
    restart: unless-stopped
    ports:
      - "80:8000"
    environment:
      - DB_HOST=${db_host}
      - DB_USER=${db_user}
      - DB_NAME=${db_name}
      - DB_PASSWORD_FILE=/run/secrets/db_password
    secrets:
      - db_password
    networks:
      - app-network

secrets:
  db_password:
    file: /home/ubuntu/db_password.txt

networks:
  app-network:
    driver: bridge
