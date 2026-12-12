# 재현용 검증 예시 — Windows Server RDP 내부 PowerShell에서 실행.
# 실제 실습에서 일부 개별 명령을 실행했으나 이 파일 전체는 실행하지 않았다.
# 조회 및 로컬 TCP 검사만 수행. Disk 초기화/포맷 및 IIS 설치는 하지 않음.
hostname
Get-Disk | Select-Object Number,FriendlyName,Size,PartitionStyle,IsBoot,IsSystem
Get-Partition
Get-Volume
Get-WindowsFeature Web-Server
Get-Service W3SVC -ErrorAction SilentlyContinue
Test-NetConnection localhost -Port 80
