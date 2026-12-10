# 코드 및 설정 발췌

[원본 실습 기록](%EC%8B%A4%EC%8A%B5.md)

원본 문서의 코드 블록 발췌. 실행 결과·예시·오류 재현이 혼재할 수 있으므로 원본 설명을 먼저 확인한다. 일괄 실행 금지. 별도 실행 검증 없음.

## 1. bash

```bash
kubectl get nodes -o wide
kubectl get pods -n kube-system | grep kube-proxy
```

## 2. bash

```bash
# 현재 표시된 kube-proxy Pod 이름으로 바꿔 실행
kubectl logs -n kube-system kube-proxy-gl4tv | more
```

## 3. bash

```bash
kubectl get configmap kube-proxy -n kube-system \
  -o jsonpath='{.data.config\.conf}' | grep -E 'mode:|strictARP:'
```

## 4. bash

```bash
# 강의에서 사용한 설치 방식 (실행 전에 버전·클러스터 호환성 확인)
kubectl apply -f \
  https://raw.githubusercontent.com/metallb/metallb/v0.15.2/config/manifests/metallb-native.yaml

# 실제 설치 여부 확인
kubectl get pods -n metallb-system -o wide
```

## 5. bash

```bash
ip -br addr
```

## 6. bash

```bash
vi metallb-config.yaml
# vi에서 i → 내용 입력 → Esc → :wq
```

## 7. yaml

```yaml
apiVersion: metallb.io/v1beta1
kind: IPAddressPool
metadata:
  name: first-pool
  namespace: metallb-system
spec:
  addresses:
    - 192.168.120.200-192.168.120.210
---
apiVersion: metallb.io/v1beta1
kind: L2Advertisement
metadata:
  name: example
  namespace: metallb-system
spec:
  ipAddressPools:
    - first-pool
  interfaces:
    - ens160
```

## 8. bash

```bash
kubectl apply -f metallb-config.yaml
kubectl get -f metallb-config.yaml
```

## 9. bash

```bash
kubectl get ns istio-system
kubectl get svc -n istio-system
```

## 10. bash

```bash
kubectl get pods,svc -A | grep -E 'productpage|details|reviews|ratings'
kubectl get gateway,virtualservice -A
```

## 11. bash

```bash
kubectl get nodes -o wide
```

## 12. bash

```bash
echo "$KUBECONFIG"
ls -la ~/.kube/
kubectl config view --minify
```

## 13. bash

```bash
kubectl get svc prometheus -n istio-system
kubectl patch svc prometheus -n istio-system \
  -p '{"spec":{"type":"NodePort"}}'
kubectl get svc prometheus -n istio-system
```

## 14. promql

```promql
up
```

## 15. promql

```promql
# job별 타깃 수
count by (job) (up)

# Istio 요청량(해당 메트릭이 수집될 경우)
sum(rate(istio_requests_total[5m]))

# 코드별 Istio 요청량
sum by (response_code) (rate(istio_requests_total[5m]))
```

## 16. bash

```bash
kubectl get svc grafana -n istio-system
kubectl patch svc grafana -n istio-system \
  -p '{"spec":{"type":"NodePort"}}'
kubectl get svc grafana -n istio-system
```

## 17. bash

```bash
kubectl patch svc prometheus -n istio-system -p '{"spec":{"type":"ClusterIP"}}'
kubectl patch svc grafana -n istio-system -p '{"spec":{"type":"ClusterIP"}}'
```

## 18. bash

```bash
kubectl get hpa -A
```

## 19. promql

```promql
# CPU 사용률 (%)
100 * (1 - avg by(instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])))

# 메모리 사용률 (%)
100 * (1 - node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)

# 루트 파일시스템 사용률 (%)
100 * (1 - node_filesystem_avail_bytes{mountpoint="/"} / node_filesystem_size_bytes{mountpoint="/"})

# ens160 초당 수신량 (bytes/sec)
rate(node_network_receive_bytes_total{device="ens160"}[5m])
```

## 20. promql

```promql
up{job="kubernetes-service-endpoints",app_kubernetes_io_name="prometheus-node-exporter"} == 0
or
absent(up{job="kubernetes-service-endpoints",app_kubernetes_io_name="prometheus-node-exporter"})
```

## 21. powershell

```powershell
terraform version
where.exe terraform
```

## 22. bash

```bash
vi ~/.bash_profile
```

## 23. bash

```bash
export PATH="$HOME/bin:$PATH"
alias tf='terraform'
```

## 24. bash

```bash
source ~/.bash_profile
# 또는 . ~/.bash_profile

tf version
```

## 25. bash

```bash
git clone https://github.com/terraform101/terraform-basic
git clone https://github.com/terraform101/terraform-module-repo.git
```

## 26. hcl

```hcl
resource "local_file" "abc" {
  content  = "abc!"
  filename = "${path.module}/abc.txt"
}
```

## 27. bash

```bash
cd /c/terraform/1D
tf init
```

## 28. bash

```bash
tf plan
```

## 29. bash

```bash
tf apply
# 승인 질문에 yes 입력
cat abc.txt
```

## 30. bash

```bash
tf destroy
# 승인 질문에 yes 입력
```

## 31. gitignore

```gitignore
# Provider 다운로드 캐시
.terraform/

# Terraform State (민감 정보 가능)
*.tfstate
*.tfstate.*

# 실행 계획 / 오류 로그
*.tfplan
crash.log
crash.*.log

# 로컬 비밀값 파일(프로젝트 정책에 맞춰 관리)
*.tfvars
*.tfvars.json
!*.tfvars.example
```
