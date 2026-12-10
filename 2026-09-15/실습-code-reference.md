# 코드 및 설정 발췌

[원본 실습 기록](%EC%8B%A4%EC%8A%B5.md)

원본 문서의 코드 블록 발췌. 실행 결과·예시·오류 재현이 혼재할 수 있으므로 원본 설명을 먼저 확인한다. 일괄 실행 금지. 별도 실행 검증 없음.

## 1. bash

```bash
curl -fsSL https://get.docker.com -o docker_install.sh
sh docker_install.sh
docker --version
docker ps
```

## 2. bash

```bash
sudo usermod -aG docker student
id -a
id -a student
newgrp docker
docker ps
```

## 3. bash

```bash
systemctl cat docker
vi /usr/lib/systemd/system/docker.service
```

## 4. ini

```ini
ExecStart=/usr/bin/dockerd -H tcp://0.0.0.0:2375 -H fd:// --containerd=/run/containerd/containerd.sock
```

## 5. bash

```bash
systemctl daemon-reload
systemctl restart docker
ss -tlpn | grep docker
firewall-cmd --add-port=2375/tcp --permanent
firewall-cmd --reload
```

## 6. bash

```bash
docker -H s1:2375 ps -a
docker -H s1:2375 run -d nginx
alias rdocker='docker -H s1:2375'
echo "alias rdocker='docker -H s1:2375'" >> ~/.bashrc
rdocker image ls
```

## 7. bash

```bash
docker search ubuntu
docker pull ubuntu
docker images
docker image inspect ubuntu:latest
```

## 8. bash

```bash
docker run nginx
docker ps
docker ps -a
docker stop 컨테이너
docker start 컨테이너
docker rm 컨테이너
docker image rm nginx:latest
```

## 9. bash

```bash
docker run -it --name hello-world ubuntu
```

## 10. bash

```bash
hostname
cat /etc/hosts
id
df -h
ps -ef
env
```

## 11. bash

```bash
nginx
ps -ef
pkill nginx
nginx -g "daemon off;"
```

## 12. bash

```bash
cd /var/www/html
mv index.nginx-debian.html index.nginx-debian.ori
cat > index.html
This is my home page.
# Ctrl+D로 입력 종료
ls
```

## 13. bash

```bash
apt update
apt install -y curl
curl http://localhost
curl http://UBUNTU_CONTAINER_IP
```

## 14. bash

```bash
docker container inspect a67
docker exec a67 cat /etc/hosts
```

## 15. bash

```bash
mkdir docker_class
cd docker_class
mkdir nginx
vi nginx/Dockerfile
```

## 16. dockerfile

```dockerfile
FROM ubuntu
RUN apt update
RUN apt install -y nginx
CMD nginx -g "daemon off;"
COPY index.html /var/www/html/
```

## 17. bash

```bash
docker build -t test:nginx nginx/
docker images
```

## 18. bash

```bash
docker run -d -p 81:80 --name web test:nginx
docker ps
```

## 19. bash

```bash
docker tag test:nginx docker.io/MY_DOCKERHUB_ID/test:nginx
docker images
docker login
docker push MY_DOCKERHUB_ID/test:nginx
```

## 20. bash

```bash
docker run -d -p 82:80 SHARED_DOCKERHUB_ID/test:nginx
```

## 21. bash

```bash
ss -ltnp 'sport = :82'
```

## 22. bash

```bash
docker run -d -p 83:80 --name shared-web SHARED_DOCKERHUB_ID/test:nginx
```
