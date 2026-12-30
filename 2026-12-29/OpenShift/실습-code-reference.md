# 12/29 OpenShift 설치 참고 명령

[실습 본문](실습.md). 사용자 환경에서 실행한 검사와 개념상 참고를 구분한다. Red Hat Console/Installer는 UI에서 진행했으며 토큰 포함 다운로드 URL, SSH 전체 공개키는 생략한다.

## 실제 실행 — Windows PowerShell
```powershell
ipconfig
Get-NetAdapter -Name "Wi-Fi" | Select-Object Name, InterfaceDescription, Status
nslookup api.openshift.com 8.8.8.8
Test-NetConnection api.openshift.com -Port 443
```

## 사용자 홈과 SSH 공개키 조회 (실행 형태)
```powershell
Set-Location $env:USERPROFILE
Get-Content "$env:USERPROFILE\.ssh\id_rsa.pub"
```

공개키만 Installer에 등록. 개인키는 로컬 보관. 본인 도메인/호스트 정보는 실제 환경에서 대조한다.

## 설치 UI 흐름 (정리)
Red Hat Hybrid Cloud Console → OpenShift Cluster List → Assisted Installer → Cluster details / Single Node → Host discovery → 생성된 Discovery ISO → VMware CD/DVD 연결 및 부팅 → Host inventory 및 validation → Networking 확인 → Install.

- 기존 NAT가 아니라 Bridged LAN을 사용할 때 VM 주소/게이트웨이/DNS/MAC 일치 여부 확인.
- 실제 실행하던 kubeadm/KubeVirt는 별도 클러스터다. kubeconfig를 혼용하지 않는다.
- 새 discovery ISO 링크를 공유하거나 공개 기록에 넣지 않는다.

## 설치 후 확인 예정 (12/29 미완료, 12/30 실제 결과 별도)
```powershell
ping 192.168.0.201
Test-NetConnection 192.168.0.201 -Port 6443
Test-NetConnection 192.168.0.201 -Port 443
```

DNS 예시 (실제 위임 Zone으로 값을 교체, example.test는 실제 서비스가 아님):
```powershell
nslookup -type=NS example.test 8.8.8.8
nslookup api.lab.example.test 8.8.8.8
nslookup console-openshift-console.apps.lab.example.test 8.8.8.8
```
