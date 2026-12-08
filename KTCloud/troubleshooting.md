# DNS 트러블슈팅 · NodeLocal DNSCache / CoreDNS

**사례:** 2026-11-18, Kubernetes v1.25.6 / Kubespray 환경. 전체 실제 과정은 [날짜별 실습](../2026-11-18/KTCloud/실습.md).

## 1. 증상
```text
nodelocaldns ... 0/1 CrashLoopBackOff (모든 노드)
[FATAL] plugin/loop: Loop (169.254.25.10 -> 169.254.25.10:53) detected for zone "."
```
Kubernetes 노드 자체는 5/5 Ready. DNSCache만 재시작 반복. root·student 계정 중복 사용 때문이 아님.

## 2. 원인
- 노드 `/etc/resolv.conf`: `nameserver 169.254.25.10`
- NodeLocal DNSCache `.:53`: `forward . /etc/resolv.conf`
- CoreDNS도 `forward . /etc/resolv.conf`이며 역방향 DNS `fallthrough`에서 NodeLocal 쪽으로 요청이 되돌아오는 경로 존재.
- node2의 Loop 발신 `10.233.75.3`는 실제 CoreDNS Pod.

```text
NodeLocal DNSCache (169.254.25.10)
  ├─ 외부 질의 → /etc/resolv.conf → NodeLocal 자신 [첫 오류]
  └─ 역방향 질의 → CoreDNS(10.233.0.3)
                      └─ /etc/resolv.conf → NodeLocal [둘째 오류]
```

## 3. 수동 복구(실습에서 성공)
```bash
# 복구 전 백업
kubectl -n kube-system get cm nodelocaldns -o yaml > ~/nodelocaldns-backup.yaml
kubectl -n kube-system get cm coredns -o yaml > ~/coredns-backup.yaml

# 실제 외부 업스트림 통신 먼저 확인
ssh m1 'dig +time=2 +tries=1 @8.8.8.8 github.com'

# NodeLocal의 ".:53" 블록 업스트림 수정:
kubectl -n kube-system edit cm nodelocaldns
# forward . /etc/resolv.conf -> forward . 8.8.8.8

kubectl -n kube-system rollout restart ds/nodelocaldns

# node2에서 ip6.arpa Loop가 남아 CoreDNS 수정:
kubectl -n kube-system edit cm coredns
# forward . /etc/resolv.conf -> forward . 8.8.8.8
kubectl -n kube-system rollout restart deployment coredns
```

## 4. 실제 검증
```bash
kubectl -n kube-system rollout status deployment coredns --timeout=180s
kubectl get pods -n kube-system -o wide | grep -E 'coredns|nodelocaldns'
kubectl get ds -n kube-system nodelocaldns
ssh m2 'dig +time=2 +tries=1 github.com'
ssh m2 'dig +time=2 +tries=1 kubernetes.default.svc.cluster.local'
```
- CoreDNS 2/2 Running, NodeLocal DNSCache 5/5 Running.
- node2 외부 `github.com` → NOERROR, 응답 서버 169.254.25.10.
- 내부 `kubernetes.default.svc.cluster.local` → NOERROR / 10.233.0.1.

## 5. 한계와 재발 방지
- **Kubespray 선언값은 아직 `resolvconf_mode: host_resolvconf`**. 수동으로 고친 ConfigMap을 Kubespray 재실행 시 덮어쓸 위험이 있음.
- 노드 자체의 `/etc/resolv.conf`를 임의로 덮어쓰지 말 것. DHCP 관리와 쿠버네티스 DNS 설계를 고려.
- 영구 구성 시 별도 업스트림 resolv.conf 또는 Kubespray DNS 설정을 검토하고, 환경에서 DNS 53/UDP·TCP 도달 확인.
- 프로덕션에서는 8.8.8.8을 무조건 지정하기보다 네트워크 정책·내부 DNS 요구사항에 맞는 서버 선정.

## 네트워크 접속 문제: NodePort NAT
- 실제 HTTPS NodePort `30427`, 공인 포트 `32208`.
- 초기 잘못된 NAT `node4:32208 → 공인:32208`로 `ERR_CONNECTION_TIMED_OUT / REFUSED`.
- **정정:** `node4:30427 → 공인:32208`. 외부 웹 UI 접속 성공.
- 검증: `curl -kI https://172.27.0.181:30427` → HTTP 200.
- 참고: `Test-NetConnection`에서 Ping 실패는 ICMP 차단일 수 있으므로 TCP 테스트와 분리.
