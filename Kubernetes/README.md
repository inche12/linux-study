# Kubernetes 학습 목차

[전체 날짜별 기록](../README.md) · [네트워크](../Network/README.md) · [Docker](../Docker/README.md) · [AWS](../AWS/README.md)

클러스터 구축 → Pod·YAML → Deployment·Service → 배포 전략 → 모니터링·권한 순서로 복습한다.
9월 21일 내용은 기존 9월 18일 문서에 병합되어 있다.

## 주제별 찾아보기

| 주제 | 원본 기록 | 읽을 내용 |
|---|---|---|
| 전체 구조·고가용성·구성 요소 | [9/17 실습](../2026-09-17/실습.md) | 6절 |
| 노드 준비·containerd·kubeadm | [9/17 실습](../2026-09-17/실습.md) | 7절: init·join·오류 해결 |
| 구축 순서·Calico·워커 가입 | [구축 로드맵](../2026-09-17/Kubernetes-구축-로드맵.md) | 준비부터 실제 구성, reset 구분 |
| kubeconfig·taint·자동 완성 | [9/18·21 통합 노트](../2026-09-18/Kubernetes/실습.md) | 1~3절 |
| Pod IP·Service·NodePort·kube-proxy | [통합 노트](../2026-09-18/Kubernetes/실습.md) | 4절: Service 유형·selector·EndpointSlice |
| 이미지 배포·로그·이벤트·API 조회 | [통합 노트](../2026-09-18/Kubernetes/실습.md) | 5~7절 |
| 다중 컨테이너·nodeSelector | [통합 노트](../2026-09-18/Kubernetes/실습.md) | 8절: 네트워크 공유·노드 선택 |
| YAML 저장·재생성·dry-run | [통합 노트](../2026-09-18/Kubernetes/실습.md) | 9~10절 |
| Scale·Restart·삭제 복구 | [통합 노트](../2026-09-18/Kubernetes/실습.md) | 11절 |
| Label·Selector·ReplicaSet | [통합 노트](../2026-09-18/Kubernetes/실습.md) | 12절: label 변경 후 대체 생성 |
| Rolling·Blue/Green·Canary | [통합 노트](../2026-09-18/Kubernetes/실습.md) | 13절: 전환·확인·rollback |
| Metrics Server·CrashLoopBackOff | [통합 노트](../2026-09-18/Kubernetes/실습.md) | 14절: args 오류와 수정 |
| Dashboard·ServiceAccount·RBAC | [통합 노트](../2026-09-18/Kubernetes/실습.md) | 15절: 인증·권한·실습 설정 복구 |
| API Server 보안 흐름·복습 | [통합 노트](../2026-09-18/Kubernetes/실습.md) | 16~18절 |
| Helm 기초·설치·Repository | [10/6 Helm](../2026-10-06/Kubernetes/실습.md#section-1) · [설치](../2026-10-06/Kubernetes/실습.md#section-2) · [Repository](../2026-10-06/Kubernetes/실습.md#section-3) | Chart·Release·자동완성·Bitnami |
| Chart 생성·이미지·NodePort 배포 | [10/6 Chart](../2026-10-06/Kubernetes/실습.md#section-6) · [웹 배포](../2026-10-06/Kubernetes/실습.md#section-7) | values.yaml·Docker Hub 이미지·브라우저 출력 |
| Template·Upgrade·Rollback | [10/6 렌더링](../2026-10-06/Kubernetes/실습.md#section-8) · [Upgrade](../2026-10-06/Kubernetes/실습.md#section-10) · [Rollback](../2026-10-06/Kubernetes/실습.md#section-11) | kubectl 직접 관리와 Release 관리·Replica·Revision |
| MariaDB·PVC Pending·DB 접속 | [10/6 Pending](../2026-10-06/Kubernetes/실습.md#section-5) · [임시 저장 전환](../2026-10-06/Kubernetes/실습.md#section-12) · [Client 접속](../2026-10-06/Kubernetes/실습.md#section-14) | unbound PVC·비밀번호 오류·Running·SQL 확인 |
| 사용자 values·StatefulSet Scale | [10/6 설정 분리](../2026-10-06/Kubernetes/실습.md#section-15) · [Scale](../2026-10-06/Kubernetes/실습.md#section-16) · [Deployment 비교](../2026-10-06/Kubernetes/실습.md#section-17) | -f 옵션·Pod 순차 생성·고유 신원 |
| Volume·emptyDir·hostPath·PVC/PV | [10/6 Volume](../2026-10-06/Kubernetes/실습.md#section-18) · [hostPath](../2026-10-06/Kubernetes/실습.md#section-19) | 데이터 수명·노드 종속·영구 저장 개념 |
| Helm 오류·명령어 복습 | [10/6 트러블슈팅](../2026-10-06/Kubernetes/실습.md#section-20) · [명령 모음](../2026-10-06/Kubernetes/실습.md#section-22) | Pending·Release 부재·Upgrade Password 오류 |
| NFS 서버·export·클라이언트 준비 | [10/7 NFS 서버](../2026-10-07/Kubernetes/실습.md#section-4) · [Worker 클라이언트](../2026-10-07/Kubernetes/실습.md#section-5) | /share export 확인·Ubuntu/Rocky 명령·마운트는 미확인 |
| Worker 복제·IP 충돌·재가입 준비 | [10/7 VM 복제](../2026-10-07/Kubernetes/실습.md#section-6) | w1/w2 주소 중복·hostname·노드 식별정보·가입 절차 |
| nginx Pod·기존 Blue/Green 리소스 | [10/7 Pod 실습](../2026-10-07/Kubernetes/실습.md#section-7) · [오류 정리](../2026-10-07/Kubernetes/실습.md#section-8) | Pod 생성·셸 접속·Deployment/Service 조회·삭제 완료 미확인 |
| NFS 공유 후속 검증 | [10/7 체크리스트](../2026-10-07/Kubernetes/실습.md#section-9) | w2 Ready·마운트·서로 다른 Worker의 Pod 파일 공유 확인 예정 |
| ConfigMap·Nginx 설정·Secret | [10/8 ConfigMap](../2026-10-08/Kubernetes/실습.md#section-1) · [Secret/PVC](../2026-10-08/Kubernetes/실습.md#section-2) | 8000 포트 응답 확인·설정 마운트·MariaDB Pending 점검 |
| HA·Service Mesh·Istio 설치 | [10/8 개념](../2026-10-08/Kubernetes/실습.md#section-3) · [Istio/Bookinfo](../2026-10-08/Kubernetes/실습.md#section-4) | etcd quorum·Envoy·istiod·Sidecar Injection |
| Bookinfo·NodePort·Gateway·연결 오류 | [10/8 접속](../2026-10-08/Kubernetes/실습.md#section-5) · [Port Forwarding](../2026-10-08/Kubernetes/실습.md#section-6) | Pod 자가 복구·직접 접속 성공·Gateway 리소스·연결 거부 |
| Kiali·Reviews 가중치 라우팅 | [10/8 Kiali](../2026-10-08/Kubernetes/실습.md#section-7) | 트래픽 그래프 확인·7:70:23 설정 미리보기·적용 미확인 |
| Grafana·Prometheus·Exporter | [10/8 모니터링](../2026-10-08/Kubernetes/실습.md#section-8) · [점검표](../2026-10-08/Kubernetes/실습.md#section-9) | Dashboard 1860·Node Exporter·kube-state-metrics·수집 검증 |
| kube-proxy·MetalLB·LoadBalancer | [10/12 프록시 확인](../2026-10-12/실습.md#section-2) · [MetalLB](../2026-10-12/실습.md#section-3) | iptables 로그·IP 풀·L2Advertisement·ens160 |
| Istio IngressGateway 외부 접속 | [10/12 Bookinfo](../2026-10-12/실습.md#section-4) · [Worker kubectl 오류](../2026-10-12/실습.md#section-5) | EXTERNAL-IP .200·브라우저 접속 성공·kubeconfig 점검 |
| Prometheus·Grafana·모니터링 및 알림 | [10/12 NodePort 접속](../2026-10-12/실습.md#section-6) · [대시보드·PromQL](../2026-10-12/실습.md#section-7) | 웹 UI 접근·up 조회·HPA Import와 Slack 알림은 미완료 |
| kOps HA·Single Master 구축 | [10/30 kOps](../2026-10-30/Kubernetes/실습.md#section-1) · [Single Master](../2026-10-30/Kubernetes/실습.md#section-3) | S3 State Store·Calico·Ready 검증·kubeconfig·alias |
| CloudShell API 접속 오류·K9s | [10/30 접근 오류](../2026-10-30/Kubernetes/실습.md#section-2) · [K9s](../2026-10-30/Kubernetes/실습.md#section-4) | 공인 IP 변경·접근 허용 목록·터미널 리소스 조회 |
| Worker ASG 복구·클러스터 삭제 | [10/30 Worker](../2026-10-30/Kubernetes/실습.md#section-5) · [삭제](../2026-10-30/Kubernetes/실습.md#section-6) | 1→0→1·새 노드 Ready·HA 스크립트는 준비만 완료 |
| 배포 전략·컨트롤러·RollingUpdate | [10/30 배포 이론](../2026-10-30/Kubernetes/실습.md#section-7) | maxSurge·maxUnavailable·Deployment/ReplicaSet 역할 구분 |
| Scheduler·Taint·Affinity | [10/30 스케줄링](../2026-10-30/Kubernetes/실습.md#section-8) | nodeSelector·Toleration·Node/Pod Affinity·가중치 |
| Probe·컨테이너 재시작·Pod 재생성 | [10/30 상태 점검](../2026-10-30/Kubernetes/실습.md#section-9) | Liveness/Readiness/Startup·Kubelet과 Controller 역할 |
| p95·Requests/Limits·권고 자원 | [12/11 현직자 강의](../2026-12-11/KTCloud/현직자-강의.md) | 6절: 비용과 서비스 특성 |
| HPA·VPA·CA·PDB·Drain·Node Pool | [12/11 현직자 강의](../2026-12-11/KTCloud/현직자-강의.md) | 7~8절: 비용·가용성·오토스케일링 |
| Quota·LimitRange·Namespace Cost Allocation | [12/11 현직자 강의](../2026-12-11/KTCloud/현직자-강의.md) | 9~11절: 자원·비용 거버넌스 |
| ResourceQuota·LimitRange·운영 최적화·보안 | [12/16 실습](../2026-12-16/Kubernetes/실습.md) | 자원 정책 검증·Istio 중지·hostPort·SecurityContext |
| SecurityContext·fsGroup·read-only rootfs | [12/21 공유 볼륨](../2026-12-21/Kubernetes/실습.md#section-3) · [파일시스템](../2026-12-21/Kubernetes/실습.md#section-4) | UID/GID·setgid·ro/rw 마운트 검증 |
| Pod 보안·CIS·이미지 검사 | [12/21 PSA](../2026-12-21/Kubernetes/실습.md#section-5) · [kube-bench](../2026-12-21/Kubernetes/실습.md#section-6) · [Trivy](../2026-12-21/Kubernetes/실습.md#section-7) | PSS/PSA·Gatekeeper·CIS 17 PASS/2 FAIL/40 WARN·스캔 해석 |
| NetworkPolicy·Default deny·선택 허용 | [12/22 원리](../2026-12-22/Kubernetes/실습.md#section-3) · [검증 매트릭스](../2026-12-22/Kubernetes/실습.md#section-7) | ingress, podSelector, namespaceSelector, HTTP 차단/복구 |
| 신규 3노드 kubeadm·Calico | [12/24 구축](../2026-12-24/Kubernetes/실습.md#section-2) · [Worker join](../2026-12-24/Kubernetes/실습.md#section-3) | master1/w1/w2 Ready·Pod CIDR·인증정보 제외 |
| NFS 파일 공유·KVM/QEMU·KubeVirt | [12/24 NFS](../2026-12-24/Kubernetes/실습.md#section-4) · [가상화 진단](../2026-12-24/Kubernetes/실습.md#section-5) · [CirrOS VM](../2026-12-24/Kubernetes/실습.md#section-7) | hosts 수정·서버/워커 공유 검증·에뮬레이션·console |
| Helm NFS CSI·default SC·CDI DataVolume | [12/24 CSI](../2026-12-24/Kubernetes/실습.md#section-8) · [SC](../2026-12-24/Kubernetes/실습.md#section-9) · [Fedora 디스크](../2026-12-24/Kubernetes/실습.md#section-10) | root kubeconfig·CSI 3노드·동적 PV·import 시작, 완료 미확인 |
| VM 장애 진단·CDI 이미지 import·NFS 권한 | [12/28 NAT](../2026-12-28/Kubernetes/실습.md#section-2) · [Fedora 복구](../2026-12-28/Kubernetes/실습.md#section-3) · [Ubuntu DV](../2026-12-28/Kubernetes/실습.md#section-4) | gateway ARP·scratch 오류·mountPermissions·RWX Bound |
| PVC 기반 VM·cloud-init·QEMU CPU 모델 | [12/28 VM 생성 및 스케줄링](../2026-12-28/Kubernetes/실습.md#section-5) | Fedora 부팅·Ubuntu VM Ready·qemu64 node selector |
| NodePort·외부 접속·Live Migration | [12/28 HTTP](../2026-12-28/Kubernetes/실습.md#section-6) · [CirrOS](../2026-12-28/Kubernetes/실습.md#section-7) · [Ubuntu](../2026-12-28/Kubernetes/실습.md#section-8) | NodePort 응답·w1→w2·masquerade·마이그레이션 실패/재시도 성공 |
| Multus·NAD·Manager·Alpine VM | [12/29 KubeVirt](../2026-12-29/KubeVirt/실습.md) | NAT 재복구·Multus 3/3·NAD 등록·Alpine DV 100%·VM Ready |
| OpenShift SNO·Project·Route·SCC | [12/29 설치](../2026-12-29/OpenShift/실습.md) · [12/30 운영](../2026-12-30/OpenShift/실습.md) | OVN·CLI·Route·Nginx restricted-v2/anyuid 비교 |

가상화/플랫폼 전용 색인: [KubeVirt](../KubeVirt/README.md) · [OpenShift](../OpenShift/README.md).

## 재사용 YAML

- [Deployment 예제](../2026-09-18/Kubernetes/examples/deployment-example.yaml)
- [컨테이너 두 개를 가진 Pod 예제](../2026-09-18/Kubernetes/examples/pod-two-containers.yaml)
- [12/21 읽기 전용 Pod](../2026-12-21/Kubernetes/manifests/test-pod-ro.yaml) · [공유 볼륨 재현](../2026-12-21/Kubernetes/manifests/test-pod-vol.example.yaml)
- [12/22 기본 차단 예제](../2026-12-22/Kubernetes/manifests/net-default.example.yaml) · [net-1](../2026-12-22/Kubernetes/manifests/net-1.yaml) · [net-2](../2026-12-22/Kubernetes/manifests/net-2.yaml)
- [12/24 CirrOS VM](../2026-12-24/Kubernetes/manifests/vm.yaml) · [NFS SC 재현](../2026-12-24/Kubernetes/manifests/nfs-storageclass.example.yaml) · [Fedora DV](../2026-12-24/Kubernetes/manifests/dv_fedora.yml)
- [12/28 수정 NFS SC](../2026-12-28/Kubernetes/manifests/nfs-storageclass.yaml) · [Ubuntu DV](../2026-12-28/Kubernetes/manifests/dv_ubuntu.yml) · [Fedora VM](../2026-12-28/Kubernetes/manifests/vm1_pvc.example.yml) · [Ubuntu VM masquerade](../2026-12-28/Kubernetes/manifests/vm2_ubuntu.example.yaml) · [라이브 마이그레이션 구성도](../2026-12-28/Kubernetes/diagrams/live-migration.mmd)

- [12/29 Multus NAD](../2026-12-29/KubeVirt/manifests/test-secondary-nad.yaml) · [Alpine DV](../2026-12-29/KubeVirt/manifests/dv_alpine.yaml) · [12/30 비특권 Nginx 예시](../2026-12-30/OpenShift/manifests/nginx-unprivileged.example.yaml)

예제는 기존 위치의 파일을 연결한다. 실제 적용 전 현재 리소스·이미지·네임스페이스와 문서의 전제 조건을 확인한다.

## 오류와 확인 범위

- 12/28에는 Fedora/Ubuntu DV Succeeded·PVC RWX Bound, CirrOS NodePort HTTP, testvm w1→w2 이동, vm2 masquerade 및 migration 재시도 성공이 확인되었다. vm2 최종 이동 노드 readback·Ubuntu SSH 로그인·이동 중 HTTP 무중단 시간 측정은 미확인. [오류와 해결 과정](../2026-12-28/Kubernetes/실습.md#section-9).
- 12/24 당시에는 Fedora DV 생성 및 importer 준비 단계까지 확인했고, 실제 import 완료·Fedora VM 부팅은 그날 미확인이었다. CirrOS testvm 부팅 및 NFS 파일 공유는 검증했다. 이어진 완료 기록은 [12/28](../2026-12-28/Kubernetes/실습.md) 참고.
- 12/22는 all-deny 후 두 연결 차단, net-1/2로 각 허용 경로 성공 확인. 확장 정책 net-2-all-pod의 적용 및 전체 매트릭스는 미확인.
- 12/21 kube-bench Job 완료 및 점검 결과(FAIL 2)는 확인했으나 교정 후 재스캔 및 본인 Trivy 전체 결과는 미확인이다.

- 10/12에는 MetalLB IP를 통한 Istio Bookinfo 접속을 확인했다. IPVS 전환·DHCP 풀 충돌 여부·HPA 대시보드 Import·Slack 알림 발송은 미확인이다.

- 10/8의 Bookinfo 접속 성공은 productpage NodePort 기준이다. Gateway 경유 접속·가중치 적용·신규 Exporter 수집은 별도 검증 대상이며, Calico 경고와 Loki Pending도 해결 완료로 기록하지 않는다.

- 10/7은 NFS export 및 nginx Pod 실행을 확인한 기록이다. w2 가입·NFS 마운트·PV/PVC 공유·기존 리소스 삭제 완료는 미확인이다.

- kubeconfig 미설정, 이미지 pull, YAML 필드 오류: 통합 노트 1·5·8절
- Metrics Server 인자 결합 오류: 통합 노트 14절
- Dashboard는 당시 구버전 실습 기록이며, 운영 권장 설정과 구분한다.
- Canary 실제 트래픽 측정 및 일부 검증 명령은 완료 기록이 없다. 통합 노트 17절을 함께 읽는다.

새 실습은 날짜별 원본에 기록하고 이 목차의 관련 항목에 연결한다.

## KT Cloud G2 Kubernetes 실습 (2026-11-17~19)

- [KT Cloud 전체 목차](../KTCloud/README.md)
- [Kubespray 5노드 및 HAProxy](../2026-11-17/KTCloud/실습.md)
- [CoreDNS / NodeLocal DNSCache 순환 오류 복구](../KTCloud/troubleshooting.md)
- [Helm · Argo CD 설치와 NodePort/NAT](../KTCloud/argocd.md)
