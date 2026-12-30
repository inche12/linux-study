# linux-study — KT CLOUD 실습 기록

## 기록 표준 및 AI 인수인계

- [포트폴리오 기록 표준·공통 프롬프트](PORTFOLIO-HANDOVER.md) — 다른 채팅/AI에서도 같은 구조로 기록하는 방법
- [AGENTS.md](AGENTS.md) — 코드·문서 편집 시 우선 확인할 작업 지침
- [12/11 포트폴리오 요약](2026-12-11/README.md) — 실제 확인된 Azure 결과와 강의 학습, 별도 산출물 적용 예시

## 분야별 공부 바로가기

| 네트워크 | Docker | Kubernetes | AWS | Terraform | Azure | OpenStack |
|---|---|---|---|---|---|
| [네트워크 목차](Network/README.md) | [Docker 목차](Docker/README.md) | [Kubernetes 목차](Kubernetes/README.md) | [AWS 목차](AWS/README.md) | [Terraform 목차](Terraform/README.md) | [Azure 목차](Azure/README.md) | [OpenStack 목차](OpenStack/README.md) |
| IP·DNS·라우팅·SSH·패킷 분석 | 이미지·Dockerfile·Volume·Compose | 구축·Pod·Service·배포·RBAC | IAM·EC2·S3·VPC·연결 오류 | IaC·Provider·Local File·State | Entra ID·RBAC·리소스 그룹·VNet | Packstack·Neutron·OVN·Jenkins |

**가상화·플랫폼:** [KubeVirt 목차](KubeVirt/README.md) · [OpenShift 목차](OpenShift/README.md)

**날짜별 기록은 실습 원본**, **분야별 폴더는 주제별 학습 목차**다. 분야별 목차에서 관련 날짜의 문서와 예제로 이동한다.
여러 분야가 섞인 실습은 각 목차에서 같은 원본의 관련 절을 안내한다.

새 실습은 계속 날짜별 폴더에 기록하고, 아래 날짜 목차와 해당 분야의 목차에 링크를 추가한다.
내용 수정은 날짜별 원본에서 하므로 두 곳의 본문을 따로 관리할 필요가 없다.


**[OpenStack 목차](OpenStack/README.md)** · Packstack·Keystone·Nova·Neutron·Glance·Cinder·OVN·Jenkins 실습. 다른 분야와 동일하게 날짜별 원본 문서에 연결한다.

**[KT Cloud G2 실습 목차](KTCloud/README.md)** · Ansible·Kubespray·HAProxy·DNS 복구·Helm·Argo CD·GitOps 실습을 [2026-11-17](2026-11-17/KTCloud/실습.md) · [2026-11-18](2026-11-18/KTCloud/실습.md) · [2026-11-19](2026-11-19/KTCloud/실습.md) 날짜별로 정리했다.

**[KT Cloud 현직자 특강 (12/11)](2026-12-11/KTCloud/현직자-강의.md)** · AI 발표자료 설계, 멀티클라우드·Cloud Native, Kubernetes 비용 최적화 및 거버넌스/FinOps.

## 날짜별 실습 기록

날짜별 폴더에 실습을 정리하며, 필요한 날짜는 오전·오후로 나눈다. 실제 실행 결과와 개념 설명·보충 예시를 구분한다. 8/20~9/7 자료는 강의노트1에서 정리했으며 VMware 설치 과정과 비밀번호·암호 해시는 제외했다.

| 날짜 | 기록 | 주요 내용 |
|---|---|---|
| 2026-08-20 | [실습](2026-08-20/실습.md) | 디스크·DNS·IP·라우팅·소켓 확인 |
| 2026-08-21 | [실습](2026-08-21/실습.md) | su·SSH·원격 접속 |
| 2026-08-24 | [실습](2026-08-24/실습.md) | 파일·하드 링크·심볼릭 링크 |
| 2026-08-25 | [실습](2026-08-25/실습.md) | 특수 권한·그룹 공유·PATH·PS1 |
| 2026-08-26 | [실습](2026-08-26/실습.md) | vim·grep·find·좀비 프로세스·Docker 설치 |
| 2026-08-27 | [실습](2026-08-27/실습.md) | Nginx 컨테이너·확장 glob·sed |
| 2026-08-28 | [실습](2026-08-28/실습.md) | awk 로그 분석·Ubuntu·umask·Docker 그룹 |
| 2026-09-07 | [실습](2026-09-07/실습.md) | sudo·PAM·systemd·NTP·스케줄링·디스크 |
| 2026-09-08 | [실습](2026-09-08/실습.md) | LVM Snapshot·tar 경로 오류·watch·RAID1·Swap·fstab 오타·GitHub SSH 443 |
| 2026-09-09 | [기존 실습 노트](notes/2026-09-09-linux-practice.md) | 부팅 설정·백업·복원·원격 복사·로그·방화벽 조회 |
| 2026-09-10 | [오전 실습](2026-09-10/오전%20실습.md) | SSH 오타 해결, Apache·SELinux·82번 포트, IP·PAT·서브네팅·슈퍼네팅, 추가 IP 통신 |
| 2026-09-10 | [오후 실습](2026-09-10/오후%20실습.md) | IP 변경 별도 표시, NetworkManager·Netplan, Windows–Rocky–Ubuntu 라우팅, SSH 220·공개키, 트러블슈팅 모음 |
| 2026-09-11 | [실습 및 네트워크 정리](2026-09-11/실습%20및%20네트워크%20정리.md) | SCP·SFTP, SSH 오류, NFS·방화벽·마운트, IPv6, Podman, OSI·PDU·이더넷, RIP, VPC Peering |
| 2026-09-14 | [실습](2026-09-14/실습.md) · [패킷 분석](2026-09-14/패킷%20분석.md) | DNS·Unbound·SELinux, Nmap·RPC·nc·lsof, NAT·TTL, Wireshark 분석·IPv4/IPv6·HTTP·TCP handshake·MSS |
| 2026-09-15 | [실습](2026-09-15/실습.md) | Docker 구조·권한·원격 API, 이미지·컨테이너·프로세스, Dockerfile·Nginx 웹 배포, Docker Hub·포트 충돌 해결 |
| 2026-09-16 | [Docker 종합 정리](2026-09-16/9월16일-Docker-종합정리.md) | Dockerfile·이미지·볼륨·Nginx·사설 레지스트리 |
| 2026-09-17 | [실습 정리](2026-09-17/실습.md) · [Kubernetes 구축 로드맵](2026-09-17/Kubernetes-구축-로드맵.md) | 멀티 플랫폼 이미지·Docker 네트워크·Compose·WordPress·MySQL·Kubernetes 구조·고정 IP·kubeadm 검증과 reset·워커 준비 |
| 2026-09-18 | [분야별 목차](2026-09-18/README.md) · [Kubernetes](2026-09-18/Kubernetes/실습.md) | Docker Hub 업로드·kubeconfig·Pod·YAML·Deployment·삭제 복구 |
| 2026-09-21 | [Kubernetes 통합 노트](2026-09-18/Kubernetes/실습.md) · [AWS 기초](2026-09-21/AWS/실습.md) | Service·kube-proxy·label/nodeSelector·배포 전략·Metrics Server 오류·Dashboard·SA/RBAC·AWS 서비스 모델·Region/AZ·IAM |
| 2026-09-22 | [AWS 실습](2026-09-22/AWS/실습.md) | IAM·Role/STS·Cross Account·S3 권한·EC2·VPC 및 집 Wi-Fi/핫스팟 SSH 장애 |
| 2026-09-23 | [AWS 실습](2026-09-23/AWS/실습.md) | S3 공개 접근·Presigned URL·CLI·백업·정적 웹사이트·403/fetch 오류·VPC 설계·비용 점검 |
| 2026-09-28 | [AWS 실습](2026-09-28/AWS/실습.md) | VPC·Bastion·Private EC2·NAT·ProxyCommand·리전 간/짝꿍 Peering·EFS·트러블슈팅·삭제 점검 |
| 2026-09-29 | [AWS 실습](2026-09-29/AWS/실습.md) | Public Subnet·EC2 User Data·Apache/PHP·특수 대시 오류·ALB/Target Group·Auto Scaling 사전 학습·비용 확인 |
| 2026-10-01 | [AWS 실습 및 프로젝트](2026-10-01/AWS/실습.md) | CloudFormation·Drift·RDS MySQL·Workbench·SG·연결 오류 복습·하이브리드 트래픽 대응 프로젝트 계획 |
| 2026-10-02 | [AWS 실습](2026-10-02/AWS/실습.md) | DynamoDB·Serverless·SAM·마이그레이션·CloudFront·S3 Frontend·ALB·Docker 3-Tier 연동·504 오류 해결 |
| 2026-10-06 | [Kubernetes 실습](2026-10-06/Kubernetes/실습.md) | Helm·Chart·values·Upgrade/Rollback·MariaDB Pending·StatefulSet·Volume·hostPath |
| 2026-10-07 | [Kubernetes NFS 실습](2026-10-07/Kubernetes/실습.md) | NFS export·Worker VM 복제·IP 중복·w2 가입 준비·nginx Pod·기존 리소스 조회 및 정리 절차 |
| 2026-10-08 | [Kubernetes Istio·모니터링 실습](2026-10-08/Kubernetes/실습.md) | ConfigMap·Secret·MariaDB/PVC·HA·Istio·Bookinfo·Gateway·Kiali·Grafana·Exporter |
| 2026-10-12 | [전체 실습](2026-10-12/실습.md) · [Terraform 목차](Terraform/README.md) | MetalLB·Istio 외부 접속·Prometheus/Grafana·IaC·Windows Terraform·Local Provider 생성/삭제 |
| 2026-10-30 | [Kubernetes II·kOps 실습](2026-10-30/Kubernetes/실습.md) | kOps HA/Single Master·CloudShell 접근 오류·K9s·ASG Worker 복구·클러스터 삭제·배포 전략·Affinity·Probe |
| 2026-11-09 | [OpenStack Packstack 구축](2026-11-09/OpenStack/실습.md) | Controller/OVS 준비, Packstack 설치 오류 및 Horizon |
| 2026-11-10 | [OpenStack 기초 리소스](2026-11-10/OpenStack/실습.md) | pro1·stack1·int1·route1·CirrOS VM |
| 2026-11-13 | [OpenStack 네트워크·인증·스토리지](2026-11-13/OpenStack/실습.md) | ext1 Flat·Floating IP·Cinder vol1·Glance·Keystone·OVN |
| 2026-11-16 | [OpenStack Jenkins](2026-11-16/OpenStack/실습.md) | Ubuntu VM, 아웃바운드, Jenkins TCP 8080, Git·Docker 확인 |
| 2026-11-17~19 | [KTCloud 11/17](2026-11-17/KTCloud/실습.md) · [11/18](2026-11-18/KTCloud/실습.md) · [11/19](2026-11-19/KTCloud/실습.md) | G2 VM 6대·Ansible·Kubespray·HAProxy·DNS Loop 복구·Helm·Argo CD·NodePort·NAT·Git |
| 2026-12-08 | [Azure 실습](2026-12-08/Azure/실습.md) | Azure 기초·IaC·리소스 관리·Entra ID·IAM/RBAC·VNet·서브넷·비용 점검 |
| 2026-12-09 | [Azure 실습](2026-12-09/Azure/실습.md) | VM·Nginx·Managed Disk·Blob·Files·Queue·Storage Explorer·CLI Mission 11·ARM Mission 09·비용 관리 |
| 2026-12-10 | [Azure 실습](2026-12-10/Azure/실습.md) | NAT Gateway·Application Gateway·ARM 스크립트·NIC 서브넷 이동·VMSS·Scale-in·비용 관리 |
| 2026-12-11 | [Azure 실습](2026-12-11/Azure/실습.md) · [KT Cloud 현직자 강의](2026-12-11/KTCloud/현직자-강의.md) | Windows VMSS·L4 LB·RDP·디스크/IIS 초기화 검증·비용 정리, AI PPT·Multi-Active·Cloud Native/Agnostic·Kubernetes Autoscaling·FinOps |
| 2026-12-16 | [Kubernetes II 실습](2026-12-16/Kubernetes/실습.md) | ResourceQuota·LimitRange·Istio 중지·백업 검증·Ingress·SecurityContext |
| 2026-12-21 | [Kubernetes 보안 실습](2026-12-21/Kubernetes/실습.md) | SecurityContext·fsGroup·read-only rootfs·PSS/PSA·kube-bench 17/2/40·Trivy |
| 2026-12-22 | [Kubernetes NetworkPolicy](2026-12-22/Kubernetes/실습.md) | Namespace 라벨·default deny·Pod/Namespace selector·curl 차단 및 허용 검증 |
| 2026-12-24 | [KubeVirt 3노드·NFS CSI·CDI](2026-12-24/Kubernetes/실습.md) | kubeadm·Calico·NFS·KVM 미지원/QEMU·CirrOS·Helm·SC·Fedora OS 디스크 import 시작 |
| 2026-12-28 | [KubeVirt 운영·Live Migration](2026-12-28/Kubernetes/실습.md) | VMware NAT/ARP/DNS 복구·CDI NFS 권한·Fedora/Ubuntu RWX 디스크·VM CPU 스케줄링·NodePort·CirrOS/Ubuntu live migration |
| 2026-12-29 | [날짜별 목차](2026-12-29/README.md) · [KubeVirt](2026-12-29/KubeVirt/실습.md) · [OpenShift](2026-12-29/OpenShift/실습.md) | Multus·NAD·Manager·Alpine DV/VM, VMware SNO 설치·DNS/CIDR 설계 |
| 2026-12-30 | [날짜별 목차](2026-12-30/README.md) · [OpenShift](2026-12-30/OpenShift/실습.md) | SNO Ready·oc/kubeconfig·DNS/hosts·Greeter Route·Developer·Nginx SCC 비교 |

9월 21일 Kubernetes 내용은 기존 9월 18일 문서의 관련 항목에 병합했다. 날짜별 중복 문서를 만들지 않고 기존 실행 기록과 추가 확인 절차를 구분한다.

기존 셸 스크립트와 예제 데이터는 저장소 루트에 유지한다. 강의노트의 전체 Word 원본은 업로드하지 않고 날짜별 정리본을 제공한다.
