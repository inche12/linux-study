# 현직자 강의 — 코드·설정 참고 (2026-12-11)

[강의 상세 원본](현직자-강의.md)

모두 강의 이해·재현을 위한 보충 예제다. **실제 배포·성능 또는 비용 절감 검증을 수행한 것은 아니다.** HPA/Requests 조각은 완전한 매니페스트가 아니다. 현재 버전·서비스 요구사항·클러스터·namespace·기존 정책을 검토하고 적용 전 별도 승인/검증한다.

## 1. Requests/Limits
```yaml
# 보충 예시: 워크로드를 관측한 뒤 조정
resources:
  requests:
    cpu: "700m"
    memory: "512Mi"
  limits:
    cpu: "1000m"
    memory: "1Gi"
```

## 2. CPU p95 (PromQL)
```promql
# 최근 7일간 Pod 내 컨테이너 합산 CPU 코어 사용량의 p95 예시
quantile_over_time(0.95,
  (sum by (namespace, pod) (
    rate(container_cpu_usage_seconds_total{container!="",container!="POD",image!=""}[5m])
  ))[7d:5m]
)
```

수집 메트릭, 라벨 및 샘플 누락 여부에 맞게 수정한다.

## 3. HPA policy (spec 일부)
```yaml
# HPA spec 일부 예시
minReplicas: 2
maxReplicas: 10
behavior:
  scaleDown:
    stabilizationWindowSeconds: 300
```

## 4. PDB
```yaml
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata:
  name: web-pdb
spec:
  minAvailable: 2
  selector:
    matchLabels:
      app: web
```

독립 예제: [pdb.example.yaml](manifests/pdb.example.yaml). 대상 namespace와 app=web 레이블, Ready 복제본 수 확인 필수.

## 5. ResourceQuota / LimitRange
```yaml
# 예시 (실제 배포 아님)
apiVersion: v1
kind: ResourceQuota
metadata:
  name: dev-quota
  namespace: dev
spec:
  hard:
    requests.cpu: "8"
    requests.memory: 16Gi
    limits.cpu: "16"
    limits.memory: 32Gi
    pods: "20"
---
apiVersion: v1
kind: LimitRange
metadata:
  name: dev-limit
  namespace: dev
spec:
  limits:
    - type: Container
      min:
        cpu: 100m
      max:
        cpu: "2"
      defaultRequest:
        cpu: 250m
        memory: 256Mi
      default:
        cpu: "1"
        memory: 512Mi
```

독립 예제: [resource-governance.example.yaml](manifests/resource-governance.example.yaml). dev namespace가 존재해야 하며 실제 서비스의 자원 요청/최대 복제본, 기존 정책과 충돌하지 않는지 확인한다.

## 6. Terraform 태그 예제
```hcl
# Terraform AWS provider 공통 태그 예시
provider "aws" {
  default_tags {
    tags = {
      Project     = "study-project"
      Environment = "dev"
      Owner       = "infra-team"
      ManagedBy   = "terraform"
      CostCenter  = "cloud-infra"
    }
  }
}
```

Terraform 전체 모듈이나 실제 적용 결과가 아님. 기존 provider 구성과 중복 선언하지 않는다.

## 7. 다이어그램
- [HPA·CA 연계 및 축소](diagrams/autoscaling-flow.mmd)
- [FinOps 순환](diagrams/finops-cycle.mmd)
두 파일 모두 학습 개념도이며 실제 운영 아키텍처 또는 측정 결과를 나타내지 않는다.
