# Azure CLI 설치 및 az login을 완료하고, 확인할 구독을 명시해서 실행.
# 재현용 읽기 전용 조회 예시. 실행/검증 기록 없음. Azure 리소스는 변경하지 않음.
param(
    [Parameter(Mandatory=$true)]
    [string]$Subscription
)

az resource list --subscription $Subscription --query "[].{Name:name,Type:type,ResourceGroup:resourceGroup,Location:location}" -o table
if ($LASTEXITCODE -ne 0) { throw "Azure resource list failed. Check login and permissions." }
az vmss list --subscription $Subscription --query "[].{Name:name,ResourceGroup:resourceGroup,Location:location,Capacity:sku.capacity}" -o table
az network lb list --subscription $Subscription --query "[].{Name:name,ResourceGroup:resourceGroup,Location:location}" -o table
az disk list --subscription $Subscription --query "[].{Name:name,ResourceGroup:resourceGroup,DiskSizeGB:diskSizeGb,State:diskState}" -o table
az network public-ip list --subscription $Subscription --query "[].{Name:name,ResourceGroup:resourceGroup,Location:location}" -o table
# 위 자원 목록만으로 삭제 완료 또는 청구액 0원을 단정하지 않는다.
