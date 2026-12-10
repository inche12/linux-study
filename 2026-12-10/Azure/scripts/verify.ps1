# 재현용 검증 예시: FR1 Windows PowerShell에서 실행 (실제 실행 기록 아님)
Test-NetConnection 10.25.11.5 -Port 80
(Invoke-WebRequest -Uri 'http://10.25.11.5' -UseBasicParsing).Content
