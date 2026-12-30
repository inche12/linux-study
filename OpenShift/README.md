# OpenShift 실습 목차

[전체 날짜별 기록](../README.md) · [Kubernetes](../Kubernetes/README.md) · [KubeVirt](../KubeVirt/README.md) · [Network](../Network/README.md)

Single Node OpenShift 설치부터 운영 검증, Route, Project, SCC까지 실제 개인 결과를 날짜와 주제별로 연결한다.

| 날짜 | 상세 기록 | 확인 범위 |
|---|---|---|
| 12/29 | [SNO 설치 및 DNS 설계](../2026-12-29/OpenShift/실습.md) · [명령](../2026-12-29/OpenShift/실습-code-reference.md) | VMware Bridged·Discovery ISO·호스트 인식·설치 시작 |
| 12/30 | [SNO 운영·CLI·Route·SCC](../2026-12-30/OpenShift/실습.md) · [명령](../2026-12-30/OpenShift/실습-code-reference.md) | Ready, Operator 정상, oc 인증, Greeter 및 Nginx HTTP 응답 |

## 주제별 찾아보기

| 주제 | 원본 |
|---|---|
| SNO/VMware·CIDR 중복·DNS 위임 | [12/29 환경](../2026-12-29/OpenShift/실습.md#section-2) · [DNS](../2026-12-29/OpenShift/실습.md#section-3) |
| Discovery ISO·Assisted Installer | [12/29 설치](../2026-12-29/OpenShift/실습.md#section-4) |
| 클러스터 상태·OVN 및 RHCOS | [12/30 운영](../2026-12-30/OpenShift/실습.md#section-1) · [SSH](../2026-12-30/OpenShift/실습.md#section-4) |
| DNS/hosts·kubeconfig 분리 | [12/30 DNS](../2026-12-30/OpenShift/실습.md#section-2) · [CLI](../2026-12-30/OpenShift/실습.md#section-3) |
| Project·ImageStream·Route | [Greeter](../2026-12-30/OpenShift/실습.md#section-5) · [Route](../2026-12-30/OpenShift/실습.md#section-6) |
| Developer UI | [설정](../2026-12-30/OpenShift/실습.md#section-7) |
| SCC·비root Nginx·ServiceAccount | [1안](../2026-12-30/OpenShift/실습.md#section-8) · [2안](../2026-12-30/OpenShift/실습.md#section-9) |
| 트러블슈팅 | [증상→원인→조치→재검증](../2026-12-30/OpenShift/트러블슈팅.md) |
| Worker 추가 | [강의 후속 계획](../2026-12-30/OpenShift/실습.md#section-11) (개인 실제 완료 미확인) |

## 재사용 자료
- [SNO 네트워크 구성도](../2026-12-29/OpenShift/diagrams/sno-network.mmd)
- [비특권 Nginx 예시](../2026-12-30/OpenShift/manifests/nginx-unprivileged.example.yaml) · [Route/SCC 구성도](../2026-12-30/OpenShift/diagrams/route-scc.mmd)

실제 운영 확인값은 날짜별 상세 원본에서 관리한다. 도메인·인증정보는 공개용으로 제외/비식별화하며, DNS 임시 우회는 운영 DNS 정상화와 구분한다.
