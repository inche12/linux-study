# KubeVirt 실습 목차

[전체 날짜별 기록](../README.md) · [Kubernetes](../Kubernetes/README.md) · [Network](../Network/README.md) · [OpenShift](../OpenShift/README.md)

KubeVirt는 Kubernetes에서 VM을 관리하는 기반을 제공한다. 기존 날짜별 Kubernetes 폴더의 상세 원본은 이동하지 않고 여기서 연결한다.

| 날짜 | 상세 기록 | 학습/검증 |
|---|---|---|
| 12/24 | [KubeVirt·NFS CSI·CDI](../2026-12-24/Kubernetes/실습.md) | 3노드 kubeadm, Calico, CirrOS, QEMU, NFS CSI 및 Fedora import 시작 |
| 12/28 | [영속 디스크·Live Migration](../2026-12-28/Kubernetes/실습.md) | VMware NAT 복구, scratch 권한, Fedora/Ubuntu RWX, NodePort, 마이그레이션 |
| 12/29 | [Multus·Manager·Alpine](../2026-12-29/KubeVirt/실습.md) · [명령](../2026-12-29/KubeVirt/실습-code-reference.md) | Multus 3/3, NAD 생성, Image CR, Alpine DV 100%, GUI VM Ready |

## 주제별 재현 자료

- [StorageClass](../2026-12-28/Kubernetes/manifests/nfs-storageclass.yaml) · [Ubuntu DV](../2026-12-28/Kubernetes/manifests/dv_ubuntu.yml) · [VM masquerade 예제](../2026-12-28/Kubernetes/manifests/vm2_ubuntu.example.yaml)
- [Multus NAD](../2026-12-29/KubeVirt/manifests/test-secondary-nad.yaml) · [Alpine DV](../2026-12-29/KubeVirt/manifests/dv_alpine.yaml) · [Manager Alpine Image](../2026-12-29/KubeVirt/manifests/image-alpine.yaml)
- [Live Migration 구성도](../2026-12-28/Kubernetes/diagrams/live-migration.mmd) · [Multus/CDI 구성도](../2026-12-29/KubeVirt/diagrams/multus-cdi.mmd)

## 검증 범위
- CirrOS/Ubuntu migration 성공 기록은 12/28. 12/29에는 Alpine VM Ready 및 LiveMigratable=True 확인, 실제 migration과 게스트 로그인은 미확인.
- Multus 설치와 NAD 등록은 확인, NIC 연결 및 보조 네트워크 통신은 후속.
- OpenShift 설치 실습과 KubeVirt 기반 OpenShift Virtualization은 별개이며 후자의 설치를 완료했다고 주장하지 않는다.
