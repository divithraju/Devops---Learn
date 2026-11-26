# Check installation
docker --version
docker info
docker run hello-world

# Images
docker pull nginx                  # download an image
docker images                      # list images
docker rmi nginx                   # remove an image
docker build -t myapp .            # build an image from a Dockerfile
docker tag myapp username/myapp:1.0
docker push username/myapp:1.0

# Containers
docker run nginx                   # run (foreground)
docker run -d nginx                # run in background
docker run -d -p 8080:80 --name web nginx   # map port + name it
docker run -it ubuntu bash         # interactive shell
docker ps                          # running containers
docker ps -a                       # all containers
docker stop web                    # stop
docker start web                   # start again
docker restart web
docker rm web                      # remove a container
docker rm -f web                   # force remove (even if running)

# Inspect and debug
docker logs web
docker logs -f web                 # follow logs
docker exec -it web bash           # shell inside a running container
docker inspect web
docker stats                       # live CPU/memory usage

# Volumes
docker volume create mydata
docker volume ls
docker run -d -v mydata:/data redis
docker volume rm mydata

# Networks
docker network create mynet
docker network ls
docker run -d --network mynet --name db redis
docker network rm mynet

# Environment variables
docker run -d -e MY_VAR=hello myapp

# Docker Compose
docker compose up -d --build
docker compose ps
docker compose logs -f
docker compose down
docker compose down -v

# Cleanup
docker system prune                # unused containers, networks, dangling images
docker system prune -a             # also unused images
docker container prune
docker image prune
docker volume prune
