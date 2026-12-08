# OpenStack 학습 목차

[전체 날짜별 기록](../README.md) · [네트워크](../Network/README.md) · [Docker](../Docker/README.md) · [AWS](../AWS/README.md)

**날짜별 실습은 원본**, 이 폴더는 학습 주제별 목차다. VMware/Packstack 설치 → Keystone/Glance/Nova → Neutron/OVN → Cinder → Jenkins CI/CD 순서로 복습할 수 있다.

## 날짜별 실습 기록

| 날짜 | 문서 | 주요 내용 |
|---|---|---|
| 2026-11-09 | [Packstack 설치 / Horizon](../2026-11-09/OpenStack/실습.md) | Controller 네트워크, Answer File, Packstack 오류 수정, Horizon 로그인 |
| 2026-11-10 | [프로젝트·내부망·CirrOS VM](../2026-11-10/OpenStack/실습.md) | pro1/stack1, int1, route1, class_instance, Flavor, 초기 외부망 장애 |
| 2026-11-13 | [Neutron·Cinder·Keystone·Glance](../2026-11-13/OpenStack/실습.md) | ext1 Flat 재생성, Floating IP, vol1, MariaDB, OVN/OVS, Ubuntu 이미지 |
| 2026-11-16 | [Ubuntu Jenkins 실습](../2026-11-16/OpenStack/실습.md) | 인바운드·아웃바운드, Java 21, Jenkins Timeout, Windows VMnet8, Git/Docker |

## 주제별 찾아보기

| 주제 | 기록 | 포인트 |
|---|---|---|
| Controller 설치 / Packstack / Horizon | [11/09](../2026-11-09/OpenStack/실습.md) | Answer File·환경 구성·설치 및 로그인 |
| OpenStack 구성요소 개념 | [11/09](../2026-11-09/OpenStack/실습.md) | Keystone, Nova, Neutron, Glance, Cinder, Swift, Heat |
| Project, User, Role / RC 파일 | [11/10](../2026-11-10/OpenStack/실습.md) · [11/13](../2026-11-13/OpenStack/실습.md) | stack1/pro1·admin/demo·403 권한 비교 |
| Neutron Provider / Self-service | [11/10](../2026-11-10/OpenStack/실습.md) · [11/13](../2026-11-13/OpenStack/실습.md) | ext1(flat), int1, subext1, subint1, route1 |
| Neutron Floating IP / SSH | [11/13](../2026-11-13/OpenStack/실습.md) | .139 CirrOS, .150 Jenkins; Fixed IP·Port 연결 |
| OVN, OVS, ML2, 네임스페이스 | [11/13](../2026-11-13/OpenStack/실습.md) | NB/SB DB·br-ex·ovnmeta·Network unreachable |
| Nova / Flavor / VM | [11/10](../2026-11-10/OpenStack/실습.md) · [11/16](../2026-11-16/OpenStack/실습.md) | CirrOS m1.tiny, Ubuntu m1.medium |
| Glance / QCOW2 / MariaDB | [11/13](../2026-11-13/OpenStack/실습.md) | image create, qemu-img, glance.images 조회 |
| Cinder 블록 볼륨 | [11/13](../2026-11-13/OpenStack/실습.md) | vol1 1GiB 추가, lsblk vdb |
| Ubuntu 인터넷 / NAT / ip_forward | [11/16](../2026-11-16/OpenStack/실습.md) | Controller 1, Ubuntu 0, Ping 인터넷 확인 |
| Jenkins / Java 21 / 8080 | [11/16](../2026-11-16/OpenStack/실습.md) | systemd TimeoutStartSec, VMnet8, Unlock/Customize |
| Git / Docker / CI/CD | [11/16](../2026-11-16/OpenStack/실습.md) | Git 완료, Docker 설치 스크립트 시작만 확인 |

## 연결 장애 복습

| 증상 | 원인 및 확인 |
|---|---|
| Packstack SSH keyscan 주석 처리 | [11/09: nova_300.py](../2026-11-09/OpenStack/실습.md) |
| public 외부 게이트웨이 설정 시 409 / No IP available | [11/13: allocation_pools](../2026-11-13/OpenStack/실습.md) |
| Floating IP No route to host | [11/13: Fixed IP / Port 미연결](../2026-11-13/OpenStack/실습.md) |
| Keystone Network is unreachable | [11/13: OVN metadata netns 내부 셸](../2026-11-13/OpenStack/실습.md) |
| Ubuntu에서 Ping 인터넷 100% 손실 | [11/16: Controller ip_forward 및 기본 경로](../2026-11-16/OpenStack/실습.md) |
| Jenkins systemd 시작 시간 초과 | [11/16: systemd drop-in](../2026-11-16/OpenStack/실습.md) |
| Windows에서 8080 접근 | [11/16: VMnet8 보조 IP](../2026-11-16/OpenStack/실습.md) |

## 실습 구성 최종 스냅샷

```text
VMware NAT 192.168.120.0/24
  └─ Controller br-ex (192.168.120.160, 172.24.4.1)
     └─ ext1: Flat Provider Network, 172.24.4.0/24
        └─ route1: 172.24.4.156 ↔ 10.1.1.254
           └─ int1: 10.1.1.0/24
              ├─ class_instance: 10.1.1.192 ↔ FIP 172.24.4.139; vol1 1GiB
              └─ jenkins: 10.1.1.40 ↔ FIP 172.24.4.150; Jenkins TCP 8080
```

**보안:** 실습 계정 비밀번호, 개인키 PEM, 토큰, Jenkins 초기 관리자 비밀번호는 기록하지 않는다. 이 주소는 로컬 실습용 구성이다.

**증거 구분:** Jenkins 서비스·Git·8080 웹 연결 성공 확인. Docker 설치 명령은 시작만 확인되어 최종 동작 미검증. Jenkins 플러그인 및 관리자 설정 최종 완료 여부도 미검증.

## 강의노트 원본

- [KT Cloud OpenStack 강의노트](https://docs.google.com/document/d/1aVBd8juMqnjhkfo7YTkOYQ97wNePWLDBphenE3VYU7M/edit)
