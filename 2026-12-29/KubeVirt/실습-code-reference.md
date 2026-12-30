# 12/29 KubeVirt 실행 명령과 재검증 참고

[실습 본문](실습.md). 명령은 단계별 참고용이며 일괄 실행 금지. 서버 URL은 당시 실습 기준. Kubernetes context/namespace, 기존 리소스와 저장공간부터 확인한다.

## 실제 실행 — Windows 관리자 PowerShell
```powershell
Restart-Service -Name "VMware NAT Service" -Force
Get-Service -Name "VMware NAT Service"
```

## 실제 실행 — Ubuntu master1
```bash
ping -c 3 192.168.120.2
ping -c 3 8.8.8.8
ip neigh show dev ens160
getent hosts raw.githubusercontent.com
kubectl get nodes
kubectl apply -f https://raw.githubusercontent.com/k8snetworkplumbingwg/multus-cni/master/deployments/multus-daemonset.yml
kubectl get crd network-attachment-definitions.k8s.cni.cncf.io
kubectl -n kube-system rollout status ds/kube-multus-ds --timeout=300s
kubectl -n kube-system get pods -o wide | grep multus
kubectl -n kube-system get ds kube-multus-ds
```

## 실제 YAML 및 적용/조회
파일 경로는 이 저장소 기준으로 바꾼다. 기존 리소스가 존재하면 조회 먼저.
```bash
kubectl apply -f manifests/test-secondary-nad.yaml
kubectl get nad -A
kubectl describe nad test-secondary -n default
kubectl get images.kubevirt-manager.io -A
kubectl get images.kubevirt-manager.io alpine -n default -o yaml
kubectl apply -f manifests/dv_alpine.yaml
watch kubectl get dv,pvc,pv
kubectl get vm,vmi,dv,pvc,po -o wide
```
Image YAML은 조회 내용을 정제한 파일이며 재적용 기록은 아니다.

## 후속 검증 (미실행 참고)
```bash
kubectl get vm test-vm00 -o yaml
kubectl get vmi test-vm00 -o jsonpath='{.spec.domain.devices.interfaces}{"\n"}'
kubectl get vmi test-vm00 -o jsonpath='{.status.conditions[?(@.type=="LiveMigratable")]}{"\n"}'
kubectl get vmi test-vm00 -o jsonpath='{.status.interfaces}{"\n"}'
kubectl describe pvc alpine-dv
virtctl console test-vm00
```
게스트 내 ip addr, lsblk, df -h 및 로그인 후 테스트 파일 재부팅 점검을 수행할 수 있다. NAD의 실제 연결은 VM 스펙 및 CNI 호환성 확인 후 별도 계획. 특히 host-local 풀은 다중 노드 중복 방지와 L2 연결 검토가 필요하다.
