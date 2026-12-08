# KT Cloud G2 인프라 · Ansible · Kubespray · HAProxy

자세한 실제 명령과 VM별 IP는 [2026-11-17 실습](../2026-11-17/KTCloud/실습.md), kubectl 설정은 [11/18 실습](../2026-11-18/KTCloud/실습.md).

## 구성
```text
Windows/Xshell
    │ SSH: 공인 2200 → ac1:22
    ▼
ac1 (관리 VM)
 ├─ Ansible → m1,m2,m3,w1,w2 (student SSH 키)
 ├─ Kubespray → Kubernetes 1.25.6
 ├─ HAProxy :6443 → node1/2/3 :6443
 ├─ HAProxy stats :9999/stats
 └─ kubectl / helm → Kubernetes API
                       ├─ node1~3: control-plane / etcd
                       └─ node4~5: worker
```

## 핵심 명령 (ac1 student)
```bash
ssh m1
cd ~/kubespray && source .venv/bin/activate
ansible all -m ping
ansible all -b -m command -a 'whoami'
kubectl get nodes -o wide
kubectl get pods -A
sudo haproxy -c -f /etc/haproxy/haproxy.cfg
sudo systemctl status haproxy
```

## 해석
- Kubespray는 Ansible Playbook을 통해 클러스터를 설치·관리.
- HAProxy는 TCP 6443을 세 Control Plane으로 분산하여 단일 API 접점 역할.
- ac1의 `~/.kube/config`의 `server: https://127.0.0.1:6443`은 ac1 로컬 HAProxy를 거침.
- 시스템 파일 수정만 `sudo` 사용하고 인벤토리/SSH 키는 student로 통일.
- HAProxy 통계 `L4OK`와 `kubectl get nodes` 성공은 각각 TCP 연결과 API 응답의 확인 범위가 다름.

## 재실행 주의
- `reset.yml`은 클러스터 제거용. 체크용으로 실행 금지.
- 기존 정상 배포에 `cluster.yml`을 재적용하기 전에 인벤토리와 DNS ConfigMap 변경사항 확인.
- 공개 네트워크에 관리 API/Stats 무제한 노출하지 않기.
