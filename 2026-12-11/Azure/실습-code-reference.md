# Azure 실습 — 코드 및 설정 발췌 (2026-12-11)

[상세 실습 원본](실습.md) · [날짜 포트폴리오 요약](../README.md)

12/11 문서에서 발췌한 실제 실행 명령과 재현용 예시를 분리했다. 교안 원본 `setup_fridayfe.ps1` 및 실제 VM 확장 스크립트는 확보하지 못했다. 일괄 실행 금지. 실습 당시 확인 범위는 원본 설명 참조.

## 1. 실제 실행 확인 — RDP Windows 인스턴스
```powershell
hostname
Get-Disk
Get-Volume
Get-WindowsFeature Web-Server
```

확인 결과 요약(원본 콘솔 출력 파일이 아닌 사용자 실행 기록):
- 호스트명: vmss-lsm-000000
- Disk 0: 127GB GPT / Disk 1: 4GB RAW
- X: 없음 / IIS Web-Server: Available(미설치)

## 2. 재현용 읽기 전용 검증 — Windows 디스크·볼륨·IIS·포트
```powershell
Get-Disk | Select-Object Number,FriendlyName,Size,PartitionStyle,IsBoot,IsSystem,UniqueId
Get-Partition
Get-Volume
Get-WindowsFeature Web-Server
Get-Service W3SVC -ErrorAction SilentlyContinue
Test-NetConnection localhost -Port 80
```

독립 파일: [verify-windows.ps1](scripts/verify-windows.ps1). 이 스크립트 자체를 실행한 기록은 없다. UniqueId 등 출력값은 공개 전 제거한다.

## 3. 재현용 Azure CLI 조회
```powershell
# 후속 확인용 예시 (리소스 조회만 수행)
az login
az account list -o table
az account set --subscription "<subscription-name-or-id>"
az resource list -o table
az vmss list -o table
az network lb list -o table
az disk list -o table
az network public-ip list -o table
```

`az login` 및 구독 선택은 자신의 계정/환경 기준으로 수행한다. 조회 결과에 표시되는 ID, 공인 IP·계정 정보는 공개하지 않는다. 실제 인프라 생성·삭제는 포함하지 않는다. 독립적인 읽기 전용 예시: [inspect-azure-resources.ps1](scripts/inspect-azure-resources.ps1).

## 4. 설정·아키텍처
- [VMSS/L4 Load Balancer 도식 원본](diagrams/vmss-l4-lb.mmd) — LB 경유 응답·분산·헬스 프로브의 성공 증거가 아닌 설정·개념도.
- 신규 VMSS Autoscale: 최소 2, 기본 2, 최대 20 / CPU 확장 80%, 축소 20%. 평가 시간, cooldown 및 자동 스케일 검증 미확인.
- 디스크 번호를 하드코딩해 초기화하지 않는다. Disk 1 RAW 확인은 포맷 승인이나 데이터 안전성 검증을 의미하지 않는다.
