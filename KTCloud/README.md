# KT Cloud (G2) 실습 목차

KT Cloud 기반 Rocky Linux VM, Ansible, Kubespray, HAProxy, Kubernetes, Helm, Argo CD 실습 기록.

**정리 원칙:** 날짜별 문서는 실제 작업의 원본, 이 폴더는 기술별 학습·문제 해결 목차. 강의노트 예제와 직접 확인한 명령을 구분한다.

## 날짜별 기록
| 날짜 | 원본 | 범위 |
|---|---|---|
| 2026-11-17 | [Kubernetes·Ansible·HAProxy](../2026-11-17/KTCloud/실습.md) | 6 VM, SSH, Kubespray 5노드, TCP LB |
| 2026-11-18 | [DNS 복구·Helm·Argo CD](../2026-11-18/KTCloud/실습.md) | nodelocaldns/CoreDNS Loop 해결, Helm install, 8080 임시 접근 |
| 2026-11-19 | [Argo CD NodePort·NAT·Git](../2026-11-19/KTCloud/실습.md) | HTTPS NodePort 30427, 공인 32208, Git 개념, Windows kubeconfig 준비 |

## 기술별 빠른 찾기
| 분류 | 참고 |
|---|---|
| [01. 기반 인프라·Kubespray](infrastructure.md) | VM 역할, Ansible, K8s 구성, HAProxy |
| [02. DNS 트러블슈팅](troubleshooting.md) | 증상→원인→해결→검증→영구 조치 |
| [03. Helm·Argo CD·서비스 노출](argocd.md) | Chart, ClusterIP/NodePort, NAT, 포트포워딩 |
| [04. Git·GitOps 학습 범위](gitops.md) | Git 영역과 강사 자료 구분, 다음 실습 |

## 실습 환경 간략
- ac1: 관리·HAProxy, node1/2/3: Control Plane, node4/5: Worker
- Kubernetes v1.25.6, Kubespray release-2.21, Helm v3.22.1, Argo CD v2.11.7
- **공개 GitHub 금지:** kubeconfig, 개인키, 초기 관리자 Secret 값, 비밀번호, GitHub 토큰.
- 보안: 외부 접근은 관리자 IP로 제한. 클러스터 버전·보안 패치의 운영 적합성 별도 검토.

출처: [KT Cloud 강의노트](https://docs.google.com/document/d/1kt7Jmt5BQh7kqWJA5OyUUVYIQ13fhElUBzEkJ19mP8I/edit) + 직접 공유된 실행 로그(2026-11-17~19).

## 현직자 특강 (2026-12-11)

- [AI 활용 PPT·클라우드 네이티브·Cloud-Agnostic·FinOps](../2026-12-11/KTCloud/현직자-강의.md) — 강의 학습 기록, 구현 및 측정 전 보충 예시 구분.
- [같은 날 Azure 실습](../2026-12-11/Azure/실습.md) — VMSS·L4 LB·Windows 디스크/IIS 초기화 검증.
