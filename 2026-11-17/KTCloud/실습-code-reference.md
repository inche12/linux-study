# 코드 및 설정 발췌

[원본 실습 기록](%EC%8B%A4%EC%8A%B5.md)

원본 문서의 코드 블록 발췌. 실행 결과·예시·오류 재현이 혼재할 수 있으므로 원본 설명을 먼저 확인한다. 일괄 실행 금지. 별도 실행 검증 없음.

## 1. bash

```bash
# ac1, student
ssh m1
ansible all -m ping
ansible all -b -m command -a 'whoami'
```

## 2. bash

```bash
cd ~/kubespray
source .venv/bin/activate
# 기존 클러스터 구축 시 사용한 명령. 정상 클러스터에 무작정 재실행하지 말 것.
ansible-playbook -i ./inventory/mycluster/inventory.ini ./cluster.yml \
  -e ansible_user=student -b --become-user=root --flush-cache
```

## 3. haproxy

```haproxy
frontend main
    bind *:6443
    default_backend k8s

backend k8s
    balance roundrobin
    server node1 172.27.0.236:6443 check
    server node2 172.27.0.202:6443 check
    server node3 172.27.0.19:6443 check

listen stats
    bind :9999
    mode http
    stats enable
    stats hide-version
    stats uri /stats
```

## 4. bash

```bash
sudo haproxy -c -f /etc/haproxy/haproxy.cfg
sudo systemctl reload haproxy
sudo systemctl enable haproxy
```

## 5. bash

```bash
kubectl get nodes
kubectl get pods -A
```
