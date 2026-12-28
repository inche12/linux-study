# 2026-12-28 | KubeVirt 운영 실습 명령 및 점검

[상세 기록](실습.md) · [검증 근거](evidence/verification.md) · [구성도](diagrams/live-migration.mmd)

> 전체를 순서대로 복사 실행하는 스크립트가 아니다. 기존 클러스터/default namespace에서 수행한 명령을 재사용할 수 있게 발췌했다. 변수와 실제 리소스 이름을 확인하고 필요한 단계만 선택한다. 변경·재시작 명령은 해당 교육 환경에서만 실행한다. 아래 저장된 매니페스트는 정제/재구성본이며 실습 당시 원본 파일 이름과 구분한다.

## 1. 현재 상태 (master1)

```bash
kubectl config current-context
kubectl get nodes -o wide
kubectl get vm,vmi,po,sc,dv,pvc,pv -o wide
kubectl get kubevirt -n kubevirt
kubectl get cdi
kubectl -n kubevirt get kubevirt kubevirt -o jsonpath='{.spec.configuration.developerConfiguration.useEmulation}'; echo
kubectl get vmim
```

실제 조회와 보충 조회를 함께 정리. 기존 VM에 start/create를 반복 실행할 필요는 없다.

## 2. NAT 장애 진단 (master1, w1, w2의 Linux 셸)

```bash
hostname
ip -br a
ip route
ping -c 3 192.168.120.2
ping -c 3 8.8.8.8
ip neigh show dev ens160
resolvectl status
getent hosts quay.io
curl -4 -I --max-time 15 https://quay.io/v2/
```

실제 실패 시 gateway INCOMPLETE, DNS 실패. 아래 DNS 임시 변경만으로는 복구되지 않았으며 현재 설정을 보존할지 먼저 검토한다.

```bash
sudo resolvectl dns ens160 8.8.8.8 1.1.1.1
sudo resolvectl flush-caches
```

Windows PowerShell에서 실제 재시작:
```powershell
Get-Service | Where-Object { $_.DisplayName -like "*VMware*" } |
  Format-Table Status, Name, DisplayName -AutoSize
Get-NetAdapter -IncludeHidden |
  Where-Object { $_.InterfaceDescription -like "*VMware*" } |
  Format-Table Name, Status, InterfaceDescription
# 관리자 PowerShell에서만; VM들의 인터넷 연결에 영향 있음
([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
Restart-Service -Name "VMware NAT Service" -Force
Get-Service -Name "VMware NAT Service"
```

재시작 후 Linux 셸에서 gateway, 외부 IPv4 ping, 이름 해석, curl을 다시 검사한다. registry /v2/의 401은 접근 성공과 인증 요구를 나타낸다. VMnetNat 이름은 당시 시스템에 없었다.

## 3. CDI import 권한 문제 (master1)

```bash
kubectl get dv,pvc,pv,po -o wide
kubectl get pods
# 실제 importer 이름 조회 후 변수 지정 (예: importer-prime-...)
# IMPORTER='실제 이름'
# kubectl logs "$IMPORTER" --previous --tail=50
# kubectl describe pod "$IMPORTER"
sudo ls -ld /share/nfs
sudo ls -l /share/nfs
# PVC의 volumeName과 PV의 CSI volumeHandle/attributes를 확인해 매핑
kubectl get pvc -o wide
kubectl get pv -o yaml
```

실제 로그: open /scratch/tmpimage: permission denied. 아래는 실습에서 수행한 디렉터리별 권한 조정을 파일명 placeholder로 표현한 것. **운영에서는 777을 상시 설정으로 사용하지 않고 최소권한 원칙으로 해결책을 설계**하고, 아직 다운로드 중인 데이터나 다른 VM 디스크를 건드리지 않는다.

```bash
# sudo chmod 777 /share/nfs/<정확한-prime-PV-디렉터리>
# sudo chmod 777 /share/nfs/<정확한-scratch-PV-디렉터리>
# importer 재생성 시 scratch PV가 바뀔 수 있으므로 다시 조회
watch kubectl get dv,pvc,pv,po -o wide
# Ctrl+C로 watch 종료
```

필요한 경우 importer Pod만 재생성하여 CDI가 재조정하게 할 수 있으나 실행 중인 import를 중단한다. 실제 로그에서는 importer/scratch 재생성과 새 PV가 관찰되었다. DV/PVC 전체 삭제는 하지 않는다. chmod 전에 uid/gid/fsGroup, NFS export, 파일/상위 경로 권한을 확인한다.

## 4. StorageClass와 OS DataVolume

실습 당시 /root/nfs-storageclass.yaml 수정 및 재생성. 기존 PV/PVC가 있는 상태에서 SC 변경은 새 요청 영향 확인 필요.

```bash
kubectl get sc
kubectl describe sc nfs-csi
# 실제 12/28 실행 (이미 반영되었으면 반복하지 않는다)
# kubectl delete sc nfs-csi
# sudo kubectl create -f /root/nfs-storageclass.yaml
kubectl get dv,pvc,pv
```

- [nfs-storageclass.yaml](manifests/nfs-storageclass.yaml): 실제 describe 결과 기반.
- [dv_ubuntu.yml](manifests/dv_ubuntu.yml): 강의 설정 기반 재현. 실제 사용자 명령은 다음과 같았다.

```bash
# 기존 DV가 없는 신규 재현에서만
# kubectl create -f dv_ubuntu.yml
watch kubectl get dv,pvc,pv,po -o wide
kubectl get dv,pvc
```

Fedora 100% / Ubuntu 100%, 최종 PVC RWX Bound를 확인한다. 이미지 URL 및 체크섬·공급망 신뢰성을 재현 시 확인한다. 디스크 용량 확인은 `df -h /share/nfs`, `sudo du -sh /share/nfs` 등을 추가 사용할 수 있다(당일 출력 미확보).

## 5. Fedora VM 생성, cloud-init 및 CPU 모델

실습 당시 master1:
```bash
cd ~
wget https://kubevirt.io/labs/manifests/vm1_pvc.yml
# 기존 키가 있는지 확인한 후, 없는 경우에만 실습용 RSA 생성
# ssh-keygen -t rsa -b 3072
PUBKEY=$(cat ~/.ssh/id_rsa.pub)
# 실습 당시 다운받은 원본 템플릿 placeholder
sed -i "s|ssh-rsa YOUR_SSH_PUB_KEY_HERE|${PUBKEY}|" vm1_pvc.yml
# kubectl create -f vm1_pvc.yml
kubectl get vm,vmi,po -o wide
virtctl console vm1
# Ctrl+] 또는 Ctrl+5로 console 종료
```

[vm1_pvc.example.yml](manifests/vm1_pvc.example.yml)은 실제 확인값을 정리한 교육 템플릿. 재사용할 때 SSH_PUBLIC_KEY_REPLACE_ME를 자신의 공개키 전체 한 줄로 교체한다. 저장소에 실제 키/개인키를 커밋하지 않는다.

```bash
# qemu64 수정 후 실습에서 수행한 확인/적용
kubectl get nodes -L cpu-model.node.kubevirt.io/qemu64
# 에뮬레이션 실습 워커, 모델 호환성/실제 라벨 확인 후 필요할 때만
kubectl label node w1 cpu-model.node.kubevirt.io/qemu64=true --overwrite
kubectl label node w2 cpu-model.node.kubevirt.io/qemu64=true --overwrite
kubectl apply --dry-run=server -f vm1_pvc.yml
# kubectl apply -f vm1_pvc.yml
# virtctl restart vm1
kubectl get vm vm1 -o jsonpath='{.spec.template.spec.domain.cpu.model}{"\n"}'
```

SSH 명령 구문(연결 시도/게스트 로그인 결과는 상세 기록 범위 참조):
```bash
virtctl ssh fedora@vm/vm1 -i ~/.ssh/id_rsa
```

## 6. Ubuntu VM 생성 및 스케줄링 점검

실습 당시 vm1 파일을 복사하고 수정한 실제 명령:
```bash
cp vm1_pvc.yml vm2_ubuntu.yaml
sed -i 's/name: vm1$/name: vm2/' vm2_ubuntu.yaml
sed -i 's/kubevirt.io\/domain: vm1$/kubevirt.io\/domain: vm2/' vm2_ubuntu.yaml
sed -i 's/hostname: vm1$/hostname: vm2/' vm2_ubuntu.yaml
sed -i 's/claimName: fedora$/claimName: ubuntu-2404-golden/' vm2_ubuntu.yaml
diff -u vm1_pvc.yml vm2_ubuntu.yaml
grep -nE 'name: vm2|domain: vm2|hostname:|claimName:|model:|cores:|memory:|masquerade:' vm2_ubuntu.yaml
kubectl create --dry-run=server -f vm2_ubuntu.yaml
kubectl get dv,pvc
# kubectl create -f vm2_ubuntu.yaml
kubectl get vm,vmi,po -o wide
```

Pod Pending 상태이면 describe Event/Node-Selectors를 확인하고, qemu64 label을 점검한다. 신설 VM이 아닌 기존 VM에서 create 반복은 AlreadyExists. `virtctl ssh ubuntu@vm/vm2 -i ~/.ssh/id_rsa` 구문은 실제 시도했으나 최초 launcher IP 미할당으로 실패했다. 후속 로그인 결과는 미확인.

## 7. CirrOS NodePort 및 live migration

```bash
# master1, 기존 서비스가 없을 때만 실행
virtctl expose vmi testvm --name=testvm-ssh --port=22 --type=NodePort
virtctl expose vmi testvm --name=testvm-http --port=8080 --type=NodePort
kubectl get svc
# 보충 조회
kubectl get endpointslice -l kubernetes.io/service-name=testvm-http
```

실습 당시 할당된 SSH NodePort 31688, HTTP NodePort 31829. 재생성 시 번호가 바뀔 수 있으므로 조회한다. Windows에서 SSH 접속 또는 Xshell 세션 사용. 비밀번호 원문 제외.

```powershell
ssh -p 31688 cirros@192.168.120.160
```

위 SSH 세션을 통해 접속한 CirrOS 안에서:
```sh
while true; do ( echo "HTTP/1.0 200 OK"; echo; echo "Migration test" ) | nc -l -p 8080; done
```

별도 Windows PowerShell:
```powershell
curl.exe http://192.168.120.160:31829
```

실제 Migration test 응답. master1에서:
```bash
kubectl get vmi -o wide
virtctl migrate testvm
kubectl get vmim -w
# Ctrl+C
kubectl get vm,vmi,po -o wide
```

성공: testvm w1→w2, IP 유지, Ready True. 서비스 무중단 정량 측정 미실행.

## 8. vm2 masquerade 적용 및 migration

실습 당시 vm2_ubuntu.yaml에는 interfaces/networks가 없었음. 아래 sed는 기존 해당 블록이 없는 원본 포맷에서만 적용한다. 이미 설정한 파일에 반복하면 중복이 생긴다.

```bash
cp vm2_ubuntu.yaml vm2_ubuntu.yaml.bak
grep -nE 'interfaces:|networks:|masquerade:|bridge:' vm2_ubuntu.yaml
sed -i '/^        machine:/i\          interfaces:\n          - name: default\n            model: virtio\n            masquerade: {}' vm2_ubuntu.yaml
sed -i '/^      volumes:/i\      networks:\n      - name: default\n        pod: {}' vm2_ubuntu.yaml
diff -u vm2_ubuntu.yaml.bak vm2_ubuntu.yaml
kubectl apply --dry-run=server -f vm2_ubuntu.yaml
# kubectl apply -f vm2_ubuntu.yaml
# virtctl restart vm2
kubectl get vmi vm2 -o jsonpath='{.spec.domain.devices.interfaces}{"\n"}'
kubectl get vmi vm2 -o jsonpath='{.status.conditions[?(@.type=="LiveMigratable")]}{"\n"}'
```

완성 구조: [vm2_ubuntu.example.yaml](manifests/vm2_ubuntu.example.yaml). 원본에 qemu64 라벨이 없으면 대상 scheduling이 막힐 수 있다. 실습에서 확인한 순서:
```bash
kubectl get nodes -L cpu-model.node.kubevirt.io/qemu64
kubectl get vmi -o wide
virtctl migrate vm2
kubectl get vmim -w
# 실패 시 실제 첫 migration 이름을 확인한 후
kubectl describe vmim kubevirt-migrate-vm-lzlxt
kubectl get events --sort-by=.lastTimestamp | tail -30
# 실제 실습에서 라벨 재등록 후 즉시 재시도해 성공
kubectl label node w1 cpu-model.node.kubevirt.io/qemu64=true --overwrite
kubectl label node w2 cpu-model.node.kubevirt.io/qemu64=true --overwrite
kubectl get nodes -L cpu-model.node.kubevirt.io/qemu64
virtctl migrate vm2
kubectl get vmim -w
```

실제 성공 회차 kubevirt-migrate-vm-jh82v Succeeded. 위 순서에서 첫 실패를 의도적으로 재현할 필요는 없다. migration 리소스 이름은 회차별 다르다. 아래는 최종 확인 추가 명령(개인 출력 아직 미제공):
```bash
kubectl get vmim
kubectl get vmi -o wide
kubectl get vmi vm2 -o jsonpath='{.status.migrationState}' | python3 -m json.tool
kubectl get vmi vm2 -o jsonpath='{.status.nodeName}{"\n"}'
```

## 9. 후속 검증 / 정리 (미실행)

HTTP 연속성 측정 예시(Windows PowerShell 별도 창, Ctrl+C 종료). 각 요청의 성공·실패와 시간대를 기록한다.

```powershell
while ($true) {
    $ts = Get-Date -Format o
    $result = curl.exe -sS --max-time 3 -w " status=%{http_code} total=%{time_total}s" http://192.168.120.160:31829 2>&1
    "$ts $result"
    Start-Sleep -Seconds 1
}
```

재현용 보충 명령; 당일 수행 및 가용성 측정 결과가 있는 것은 아니다.

```bash
kubectl get vm,vmi,po,svc,dv,pvc,pv -o wide
df -h /share/nfs
sudo du -sh /share/nfs
# 미사용 VM 정지 검토: virtctl stop vm1 (데이터 삭제와 별개)
# 정지 후 VM/VMI 및 남아 있는 PVC/PV를 조회한다.
```

실제 cleanup 미확인. Retain 볼륨은 Released와 실제 파일 보존 상태를 확인하고, VM/PVC/PV 소유 관계 및 백업을 검토한 뒤 별도 승인된 삭제만 진행한다.
