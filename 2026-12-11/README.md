# 2026-12-11 KT Cloud TechUp — 실습 및 현직자 강의 포트폴리오

> 개인 학습·실습 기록. 실제 실행 결과와 설계/강의 예시를 분리한다.

## 1. Azure VMSS — 서비스 초기화 및 검증

**과제:** Windows VMSS와 L4 Load Balancer를 이용해 확장 가능한 프런트엔드 환경을 구축하고 데이터 디스크·IIS 자동 초기화를 검증한다.

**설계 판단:** VMSS로 인스턴스를 모델 기반 관리하고, L4 LB로 서비스 연결을 분산하며, Azure Monitor Autoscale로 CPU 사용률 기준 용량을 조절한다. 새 인스턴스의 일관된 서비스 상태를 위해 스크립트 초기화가 필요하다.

**실행 결과:** 새 VMSS 2/2 인스턴스 실행, RDP 성공. 호스트명 및 디스크/볼륨/IIS 역할 확인. 기대 상태인 X: 볼륨과 IIS가 미설치되어 초기화가 완료되지 않았음을 발견했다.

**트러블슈팅:** 교안 스크립트가 Disk 2를 대상으로 하는 반면 실제 추가 4GB RAW 디스크는 Disk 1이었다. 스크립트 실행·확장 상태 및 수동 업그레이드 모드의 모델 반영 여부도 확인해야 한다. 원인이 유일하게 확정되거나 수정 후 정상화된 것은 아니다.

| 검증 항목 | 결과 |
|---|---|
| Windows VMSS 2대 실행 | 확인 |
| RDP 및 개별 VM 조회 | 확인 |
| 4GB 데이터 디스크 RAW / X: 없음 | 확인 |
| IIS Web-Server | Available(미설치) 확인 |
| LB 연결 구성·HTTP 80 허용 | 설정 확인 |
| LB 경유 HTTP 응답, 부하 기반 Autoscale | 미검증 |
| VMSS 최종 삭제·잔여 과금 자원 | 미확인 |

**실무 역량:** 클라우드 리소스 배포 성공과 애플리케이션 준비 상태의 차이, 디스크 초기화 실패의 원인 좁히기, 조회 기반 검증, 운영 비용 및 자원 종료 점검.

[Azure 상세 실습.md](Azure/실습.md) · [실습-code-reference.md](Azure/실습-code-reference.md)

- [Windows 검증 스크립트](Azure/scripts/verify-windows.ps1) (재현용, 실행하지 않음)
- [Azure CLI 자원 조회 스크립트](Azure/scripts/inspect-azure-resources.ps1) (재현용, 실행하지 않음)
- [VMSS·L4 LB Mermaid 원본](Azure/diagrams/vmss-l4-lb.mmd) (설정 개념도)

## 2. 현직자 강의 — Cloud Native·FinOps·AI 활용

| 학습 영역 | 설계 및 운영 관점 |
|---|---|
| AI 활용 발표 | 목적·청중·핵심 메시지·실제 증거 중심 발표, 단계별 시각화 |
| Multi-Active / Cloud-Native / Cloud-Agnostic | 가용성·이식성·독립적인 구성 및 교체 가능성 |
| FinOps | 서비스 가용성을 전제로 사용량 기반 비용 최적화 |
| Kubernetes | p95·Requests/Limits, HPA/VPA/CA, PDB 및 안전한 노드 축소 |
| 거버넌스 | Quota, LimitRange, 비용 할당·태그·정책·예산 |
| AI 및 종합 프로젝트 후보 | 시계열 예측·동적 트래픽 가중치, SLO/비용의 실측 비교 |

[현직자-강의.md](KTCloud/현직자-강의.md) · [강의-code-reference.md](KTCloud/강의-code-reference.md)

- [Autoscaling 개념도](KTCloud/diagrams/autoscaling-flow.mmd) · [FinOps 순환 개념도](KTCloud/diagrams/finops-cycle.mmd)
- [PDB 예제 YAML](KTCloud/manifests/pdb.example.yaml) · [Quota/LimitRange 예제 YAML](KTCloud/manifests/resource-governance.example.yaml)

강의 예시는 실제 적용·실측 성과가 아니며, 종합 프로젝트 설계 후보를 학습한 것이다.

## 3. 산출물 검증 범위

- YAML 2개 파일: YAML 파싱 및 필수 문서 구조 확인 완료, Kubernetes API dry-run·배포 미실행.
- PowerShell 2개 파일: 조회 중심 명령과 비파괴성 검토 완료, 실행 환경이 없어 PowerShell 구문 검사·실제 실행 미검증.
- Mermaid 3개 파일: 기본 구조 검사만 완료, 렌더링 검증 미수행.
- 문서의 상대 링크 대상 존재 확인.

## 4. 자료 및 후속 과제

원본 대화 일부 미보존으로 확인되지 않은 결과는 완료로 표시하지 않았다. 독립 파일은 실제 원본이 있는 경우만 원본이라 표시하고, 재현 예제는 별도로 분류했다. Azure 원시 로그·강의 원본 이미지 및 민감 정보는 미첨부. 부하 테스트, X:/IIS 수정 재검증, LB 경유 서비스 확인, 종료 후 비용 점검은 후속 과제다.

[전체 기록](../README.md) · [기록 표준](../PORTFOLIO-HANDOVER.md) · [Azure 목차](../Azure/README.md) · [KT Cloud 목차](../KTCloud/README.md) · [Kubernetes 목차](../Kubernetes/README.md)
