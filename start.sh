export DOCKER_GROUP_ID=$(getent group docker | cut -d ':' -f 3);
docker-compose up -d