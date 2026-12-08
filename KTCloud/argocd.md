# Helm · Argo CD · Service / NodePort / NAT

실제 설치일: [2026-11-18](../2026-11-18/KTCloud/실습.md) / NodePort 접속일: [2026-11-19](../2026-11-19/KTCloud/실습.md).

## 설치 명령(교육용 고정 버전)
```bash
helm version
helm repo add argo https://argoproj.github.io/argo-helm
helm search repo argo/argo-cd --versions | grep 'v2.11.'
kubectl create namespace argocd
helm install argo argo/argo-cd -n argocd --version 7.3.11 --wait --timeout 10m
helm list -n argocd
kubectl get pods,svc -n argocd
```
> 설치는 이미 완료되어 있음. 재실행 시 중복 설치 오류가 날 수 있으므로 상태 조회부터.

## 실제 성공 결과
- Argo CD v2.11.7, Chart 7.3.11, Helm release `argo` / Namespace `argocd`.
- 주요 Pod Running, 초기화 Job Completed.
- 초기 서비스는 ClusterIP였으며 이후 사용자 환경에서 NodePort로 변경되어 있었음.
- `helm get values argo -n argocd` = `null` (Helm 사용자 지정 값 없음).

## 서비스 노출 방식 비교
| 방식 | 구조 | 장단점 |
|---|---|---|
| ClusterIP | 내부 서비스 `:443` | 기본은 클러스터 내부만 |
| `kubectl port-forward` | ac1:8080 → Argo CD svc:443 | 임시 테스트용, 프로세스 유지 필요 |
| NodePort | node4:30427 → svc:443 | NAT를 구성하면 별도 포트포워딩 없이 외부 접속 가능 |

실제 NodePort:
```text
http:  80:32248/TCP
https: 443:30427/TCP
```
KT Cloud NAT: `211.251.239.208:32208 → node4(172.27.0.181):30427` (TCP), 브라우저 HTTPS 로그인 확인.

```bash
# 확인만
kubectl -n argocd get svc argo-argocd-server
curl -kI https://172.27.0.181:30427
```

## 보안
- Argo CD 관리자 UI는 인터넷에 무제한 공개하지 말고 **본인 공인 IP만 허용**.
- 초기 비밀번호는 로컬에서만 조회하고 변경. 비밀번호·Secret·kubeconfig는 Git에 업로드 금지.
- 실습 종료 후 불필요한 NAT/포트포워딩 제거.
- Kubernetes 1.25 / Argo CD 2.11은 지원 종료된 구버전 조합으로 운영환경 사용 부적절.
