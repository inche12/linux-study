# 네트워크 학습 목차

[전체 날짜별 기록](../README.md) · [Docker](../Docker/README.md) · [Kubernetes](../Kubernetes/README.md) · [AWS](../AWS/README.md)

IP·서브네팅 → 라우팅·DNS → SSH·파일 전송 → 패킷 분석 → 클라우드 연결 순서로 찾아본다.
아래 링크는 날짜별 원본으로 이동하며, 읽을 절을 함께 표시했다.

## 주제별 찾아보기

| 주제 | 원본 기록 | 읽을 내용 |
|---|---|---|
| IP·DNS·라우팅 기초 조회 | [8/20 실습](../2026-08-20/실습.md) | 연결과 DNS |
| SSH 서버와 원격 접속 | [8/21 실습](../2026-08-21/실습.md) · [8/28 실습](../2026-08-28/실습.md) | SSH 접속, Ubuntu 원격 접속과 호스트 이름 |
| 사설 IP·PAT·서브네팅 | [9/10 오전](../2026-09-10/오전%20실습.md) | 5~7절: 주소 범위·서브네팅·추가 IP |
| 고정 IP·정적 라우팅 | [9/10 오후](../2026-09-10/오후%20실습.md) | NetworkManager·Netplan·반환 경로·소켓 |
| SSH 포트·공개키 | [9/10 오후](../2026-09-10/오후%20실습.md) | SSH 포트 및 공개키 실습 |
| 원격 복사·로그·방화벽 | [9/9 실습](../notes/2026-09-09-linux-practice.md) | 6~7절 rsync·rsyslog, 10절 방화벽 |
| SCP·SFTP·NFS·IPv6 | [9/11 실습](../2026-09-11/실습%20및%20네트워크%20정리.md) | 2~5절 |
| OSI·캡슐화·이더넷·RIP | [9/11 실습](../2026-09-11/실습%20및%20네트워크%20정리.md) | 7~11절, VPC Peering 연결 |
| DNS·Unbound·네트워크 진단 | [9/14 실습](../2026-09-14/실습.md) | DNS·dig·TTL·Nmap·nc·ARP·NAT |
| Wireshark·TCP·HTTP | [9/14 패킷 분석](../2026-09-14/패킷%20분석.md) | ICMP·IPv4/IPv6·TCP 연결과 종료·MSS |
| 컨테이너 네트워크 | [9/17 실습](../2026-09-17/실습.md) | 3~5절: Bridge·Compose·복수 네트워크 |
| Kubernetes 서비스 연결 | [9/18·21 통합 노트](../2026-09-18/Kubernetes/실습.md) | 4절: Pod IP·Service·NodePort·kube-proxy |
| Kubernetes NetworkPolicy·동서 트래픽 | [12/22 NetworkPolicy](../2026-12-22/Kubernetes/실습.md#section-3) · [검증 매트릭스](../2026-12-22/Kubernetes/실습.md#section-7) | default deny·selector·TCP 80 및 timeout/허용 재검증 |
| NFS 서버/클라이언트·hosts 이름 해석 | [12/24 NFS](../2026-12-24/Kubernetes/실습.md#section-4) | 사설 IP 재배치, 기존 hostname 오매핑 수정, 교차 파일 읽기/쓰기 |
| KubeVirt VM 네트워크 | [12/24 CirrOS](../2026-12-24/Kubernetes/실습.md#section-7) | pod network masquerade, Pod IP와 게스트 IP 구분 |
| VMware NAT·ARP·DNS 장애 복구 | [12/28 네트워크 장애](../2026-12-28/Kubernetes/실습.md#section-2) | gateway INCOMPLETE·NAT 서비스 재시작·ping/registry 응답 |
| KubeVirt NodePort·VM 네트워크 바인딩 | [12/28 외부 HTTP](../2026-12-28/Kubernetes/실습.md#section-6) · [masquerade 변경](../2026-12-28/Kubernetes/실습.md#section-8) | 실제 Windows HTTP 응답·bridge/masquerade·virtio·라이브 마이그레이션 |
| Multus·다중 NIC·IPAM | [12/29 NAD](../2026-12-29/KubeVirt/실습.md#section-4) | 브리지·host-local·다중 노드 통신 미검증 |
| VMware Bridged·CIDR 충돌·DNS 위임 | [12/29 SNO](../2026-12-29/OpenShift/실습.md#section-2) · [DNS](../2026-12-29/OpenShift/실습.md#section-3) | LAN/NAT 구분·Pod/Service CIDR·팀 Zone |
| OpenShift DNS/hosts·Route·Service targetPort | [12/30 DNS](../2026-12-30/OpenShift/실습.md#section-2) · [Route](../2026-12-30/OpenShift/실습.md#section-6) · [Nginx](../2026-12-30/OpenShift/실습.md#section-8) | TCP 6443/443·HTTP/Host 라우팅·80→8080 |
| AWS VPC·서브넷·IGW·NAT | [9/23 AWS](../2026-09-23/AWS/실습.md#10) | 10~11절: 경로와 VPC 설계 |

## 연결 오류 복습

| 증상 | 기록 |
|---|---|
| GitHub SSH 22 실패와 443 연결 | [9/8 실습 7절](../2026-09-08/실습.md) |
| SSH 설정 오타·HTTP 포트 접근 | [9/10 오전 2~4절](../2026-09-10/오전%20실습.md) |
| 반환 경로 누락·SSH 220 설정 | [9/10 오후 트러블슈팅](../2026-09-10/오후%20실습.md) |
| known_hosts·No route to host·NFS 방화벽 | [9/11 실습 3~4절](../2026-09-11/실습%20및%20네트워크%20정리.md) |
| 집 Wi-Fi 실패·핫스팟 성공 | [9/22 SSH 장애 요약](../2026-09-22/AWS/실습.md#ssh-troubleshooting) |
| VMware gateway ARP 불통·quay.io DNS 실패 | [12/28 NAT 복구](../2026-12-28/Kubernetes/실습.md#section-2) |
| VM Pod IP 미할당·SSH·migration 대상 스케줄링 | [12/28 VM 진단](../2026-12-28/Kubernetes/실습.md#section-5) · [재시도](../2026-12-28/Kubernetes/실습.md#section-8) |
| 12/29 NAT 재발·Multus DNS timeout | [NAT 복구](../2026-12-29/KubeVirt/실습.md#section-2) |
| OpenShift API/Route 이름 NXDOMAIN, 포트 연결은 성공 | [12/30 장애 진단](../2026-12-30/OpenShift/트러블슈팅.md) |

집 네트워크 SSH 장애는 차단 위치가 확정되지 않은 기록이다. 제안한 검사와 실제 성공 결과를 원문에서 구분한다.

## 기록 추가 방법

새 실습은 날짜별 폴더에 작성하고 이 표에 주제·링크·관련 절을 추가한다. 내용 수정은 원본에서 한다.

## OpenStack Neutron / OVN 네트워크 실습

| 주제 | 연결 기록 |
|---|---|
| Provider Network·Self-service·라우터 | [11/10 OpenStack](../2026-11-10/OpenStack/실습.md) |
| Flat ext1·SNAT·Floating IP | [11/13 OpenStack](../2026-11-13/OpenStack/실습.md) |
| ML2/OVN/OVS·netns 장애 | [11/13 OpenStack](../2026-11-13/OpenStack/실습.md) |
| Controller IP Forwarding·Windows VMnet8 | [11/16 Jenkins 실습](../2026-11-16/OpenStack/실습.md) |
