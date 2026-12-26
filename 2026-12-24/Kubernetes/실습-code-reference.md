# 2026-12-24 | KubeVirt 환경 구축 및 단계별 실제/재현 명령
[상세 원본](실습.md) · [구성도](diagrams/kubevirt-storage.mmd)

> 각 명령을 지정된 노드/계정에서 선택적으로 실행한다. 이미 구축된 클러스터에서 init/join/create를 다시 실행하지 않는다. 버전은 실습에서 확인한 값이며 설치 재현 시 공식 배포물·호환성·해시를 검토한다. 토큰/kubeconfig 원문은 제외하였다.

## 1. 환경 점검
```bash
# 세 노드에서
hostname
ip -br a
ip route
getent hosts master1
kubelet --version
containerd --version
swapon --show
ls /etc/kubernetes/
sudo systemctl status containerd --no-pager
```

## 2. 신규 클러스터에 한해 초기화
```bash
# master1에서 실제 실행했던 명령
sudo kubeadm init --apiserver-advertise-address=192.168.120.160 --pod-network-cidr=172.20.0.0/16
mkdir -p "$HOME/.kube"
sudo cp -i /etc/kubernetes/admin.conf "$HOME/.kube/config"
sudo chown "$(id -u):$(id -g)" "$HOME/.kube/config"

# Calico Operator와 custom-resources.yaml을 준비한 뒤 (동일한 Pod CIDR)
grep -n cidr custom-resources.yaml
kubectl create -f custom-resources.yaml
kubectl get nodes
kubectl get pods -A

# master1에서 유효한 join 명령 생성 (출력은 공유하지 않음)
sudo kubeadm token create --print-join-command
# w1/w2에서 위 결과 sudo 실행
# master1에서
kubectl get nodes -o wide
kubectl get nodes -w
```
기존 Calico Operator manifest 다운로드 원문은 확인되지 않아 임의 버전으로 설치 명령을 단정하지 않는다. Control Plane에 워크로드 허용 필요할 때 taint 제거(실습에서는 수행), 운영에서는 격리 권장.

```bash
# 실습 환경에서만
kubectl taint nodes master1 node-role.kubernetes.io/control-plane-
# 편의 도구(실습에서 설치). .bashrc에 이미 존재하면 중복으로 추가하지 않는다.
echo 'source <(kubectl completion bash)' >> ~/.bashrc
echo 'alias k=kubectl' >> ~/.bashrc
echo 'complete -o default -F __start_kubectl k' >> ~/.bashrc
echo 'source <(kubeadm completion bash)' >> ~/.bashrc
source ~/.bashrc
sudo git clone https://github.com/ahmetb/kubectx /opt/kubectx
sudo ln -s /opt/kubectx/kubectx /usr/local/bin/kubectx
sudo ln -s /opt/kubectx/kubens /usr/local/bin/kubens
```

## 3. NFS 서버와 Worker 검증
```bash
# master1: nfs-kernel-server 설치 및 설정이 필요함
# 설치 명령은 재현 예시
sudo apt-get install -y nfs-kernel-server
sudo mkdir -m 1777 /share
sudo mkdir -m 1777 /share/nfs
sudo vi /etc/exports      # 원본 옵션 미보존. 허용 클라이언트 범위를 검토·제한.
sudo exportfs -ra
sudo exportfs -v
sudo systemctl status nfs-kernel-server
# w1,w2
sudo apt-get install -y nfs-common
getent hosts master1
sudo mount master1:/share /mnt
df -h /mnt
# w1에서 쓴 파일이 w2 및 master1에서 읽히는지
echo "NFS test from w1" | sudo tee /mnt/nfs-test.txt  # w1
cat /mnt/nfs-test.txt                               # w2
cat /share/nfs-test.txt                             # master1
sudo umount /mnt                                    # w1/w2에서 각자 실행
```
마운트 지연: 먼저 getent hosts로 잘못된 이전 IP나 loopback을 찾고, 실제 /etc/hosts 변경·IP mount로 경로를 검증한다. NFS 서버의 /share와 워커 /mnt는 같은 원격 내용이지만 로컬 경로는 다르다. 운영 권한은 1777·world export 실습과 별도로 설계한다.

## 4. 중첩 가상화 및 KubeVirt
```bash
# 노드 점검
ls -l /dev/kvm
egrep -c '(vmx|svm)' /proc/cpuinfo
lsmod | grep kvm
# master1에서 당시 버전을 재현할 때
VERSION=v1.10.0
kubectl create -f "https://github.com/kubevirt/kubevirt/releases/download/${VERSION}/kubevirt-operator.yaml"
kubectl create -f "https://github.com/kubevirt/kubevirt/releases/download/${VERSION}/kubevirt-cr.yaml"
# KVM 미노출인 실습 환경에서만 에뮬레이션 사용
kubectl -n kubevirt patch kubevirt kubevirt --type=merge \
  --patch '{"spec":{"configuration":{"developerConfiguration":{"useEmulation":true}}}}'
kubectl get kubevirt -n kubevirt
kubectl get pods -n kubevirt -o wide

VERSION=$(kubectl get kubevirt.kubevirt.io/kubevirt -n kubevirt -o=jsonpath="{.status.observedKubeVirtVersion}")
ARCH=$(uname -s | tr A-Z a-z)-$(uname -m | sed 's/x86_64/amd64/')
curl -fL -o virtctl "https://github.com/kubevirt/kubevirt/releases/download/${VERSION}/virtctl-${VERSION}-${ARCH}"
sudo install -m 0755 virtctl /usr/local/bin
sudo ln -s /usr/local/bin/virtctl /usr/local/bin/kubectl-virt
kubectl plugin list
virtctl version
```
Windows 점검(실제 출력 HypervisorPresent=True, VBS 상태 2; 변경하지 않음):
```powershell
Get-CimInstance Win32_ComputerSystem | Select-Object HypervisorPresent
Get-CimInstance -Namespace root\Microsoft\Windows\DeviceGuard -ClassName Win32_DeviceGuard | Select-Object VirtualizationBasedSecurityStatus,SecurityServicesRunning
```

## 5. CirrOS VM (실제 VM 부팅/console/stop/start 확인)
```bash
# 재현: 이 문서 디렉터리의 manifest 사용
kubectl create -f manifests/vm.yaml
virtctl start testvm
kubectl get vm,vmi,po -o wide
virtctl console testvm
# 콘솔 종료 Ctrl+]
virtctl stop testvm
kubectl get vm,vmi,po -o wide
virtctl start testvm
```
[vm.yaml](manifests/vm.yaml)은 제공된 실습 설정. VM 중지 확인과 콘솔 접근 성공, 마지막 testvm Running. 로그인 자격증명 미기록.

## 6. Helm과 CSI, StorageClass
```bash
# root@master1에서 당시 실행
curl -sSL https://raw.githubusercontent.com/helm/helm/master/scripts/get-helm-3 | bash
helm repo add csi-driver-nfs https://raw.githubusercontent.com/kubernetes-csi/csi-driver-nfs/master/charts
# root kubeconfig 오류 시에만 설정 (이미 구성된 다른 계정은 그대로 사용 가능)
mkdir -p /root/.kube
cp /etc/kubernetes/admin.conf /root/.kube/config
chmod 600 /root/.kube/config
helm repo update
helm upgrade --install csi-driver-nfs csi-driver-nfs/csi-driver-nfs --namespace kube-system \
  --set externalSnapshotter.enabled=false --wait --timeout 5m
kubectl -n kube-system get deployment,daemonset | grep csi-nfs
kubectl get csidriver nfs.csi.k8s.io
kubectl get pods -A -o wide | grep csi-nfs
# StorageClass 예제 (기존 default와 서버 경로 사전 검토)
kubectl apply -f manifests/nfs-storageclass.example.yaml
kubectl get sc
kubectl get sc nfs-csi -o yaml
```
설치 당시 Helm chart 버전은 미확인으로 재현 설치 시 repo/chart 버전 고정 검토. [StorageClass 재현](manifests/nfs-storageclass.example.yaml) 실제 확인값과 보충 옵션 구분.

## 7. CDI와 DataVolume (본인 CR Deployed 및 DV create 확인)
```bash
# CDI Operator/CR은 호환 버전 확인 후 사용; 실제 CDI_VERSION 값 미확인
kubectl get cdi
kubectl get pods -n cdi
curl -fsSL https://dl.fedoraproject.org/pub/fedora/linux/releases/43/Cloud/x86_64/images/ | grep qcow2
kubectl create -f manifests/dv_fedora.yml
kubectl get dv,pvc,pv -o wide
kubectl get pods -o wide
```
[dv_fedora.yml](manifests/dv_fedora.yml): 실제 설정, 5Gi 요청 및 URL. URL 변경 가능, 이미지 출처·체크섬 등을 검토하면 공급망 보안에 도움이 된다.

## 8. 다음 실습 시작점 (아직 미확인)
```bash
kubectl get nodes
kubectl get kubevirt -n kubevirt
kubectl get cdi
kubectl get sc
kubectl get dv,pvc,pv,po -o wide
kubectl describe dv fedora
kubectl get events --sort-by=.metadata.creationTimestamp
# importer Pod 이름을 get pods로 확인 후 describe 및 logs 조회
sudo find /share/nfs -name disk.img -ls
df -h /share/nfs
```
정상 완료 기준: fedora DV Succeeded, 연결된 PVC Bound 및 데이터 파일 존재. 이후 영속 디스크를 참조하는 Fedora VM 생성/부팅은 다음 날짜의 실제 로그로 기록한다. 강의 화면에서 발생한 권한 오류와 본인 importer 준비 상태를 혼동하지 않는다. 재현 매니페스트의 YAML 구조는 정적 검사 대상으로, Kubernetes 실제 API 재적용이나 클러스터 변경은 하지 않았다.
