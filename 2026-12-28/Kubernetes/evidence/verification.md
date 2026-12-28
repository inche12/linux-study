# 2026-12-28 검증 근거 (개인 로그 정제 발췌)

원본의 Pod/PV 식별자·SSH 공개키·계정정보는 필요한 범위 외 제거했다. 출력에서 열과 줄을 선별/축약한 것이며 새로운 측정치가 아니다. 날짜·시간은 KST, UTC 표기 시 명시.

## 1. NAT 연결 복구

장애 중 w1 (축약):
```text
default via 192.168.120.2 dev ens160 proto static
192.168.120.2 INCOMPLETE
192.168.120.160 ... REACHABLE
192.168.120.162 ... REACHABLE
From 192.168.120.161 ... Destination Host Unreachable
curl: (6) Could not resolve host: quay.io
```

Windows 재시작 직후:
```text
Status   Name               DisplayName
Running  VMware NAT Service VMware NAT Service
```

복구 후 노드별 사용자 ping 출력 (3 packets transmitted, 3 received, 0% packet loss, 각각 gateway 및 8.8.8.8). w1 registry curl:
```text
HTTP/2 401
www-authenticate: Bearer realm="https://quay.io/v2/auth",service="quay.io"
docker-distribution-api-version: registry/2.0
```

## 2. Fedora CDI 오류 및 복구

```text
open /scratch/tmpimage: permission denied
could not open file "/scratch/tmpimage"
Unable to transfer source data to scratch space
```

최종 조회:
```text
NAME                              PHASE       PROGRESS   RESTARTS
datavolume.cdi.kubevirt.io/fedora Succeeded   100.0%     145

NAME                         STATUS  CAPACITY    ACCESS MODES  STORAGECLASS  VOLUMEMODE
persistentvolumeclaim/fedora Bound   5690831668  RWX           nfs-csi       Filesystem
```

scratch PV 두 개가 Released/Retain 상태였음. 정확한 물리 파일 크기 및 삭제 미확인.

## 3. StorageClass 조회 및 Ubuntu import 완료

```text
Name:                  nfs-csi
IsDefaultClass:        Yes
Annotations:           storageclass.kubernetes.io/is-default-class=true
Provisioner:           nfs.csi.k8s.io
Parameters:            mountPermissions=1777,server=192.168.120.160,share=/share/nfs
AllowVolumeExpansion: True
MountOptions:
  nfsvers=4.1
  hard
ReclaimPolicy: Retain
VolumeBindingMode: Immediate
```

Ubuntu 완료 조회(원본 표시 age 6m24s):
```text
datavolume.cdi.kubevirt.io/ubuntu-2404-golden Succeeded 100.0%
persistentvolumeclaim/ubuntu-2404-golden Bound ... 10Gi RWX nfs-csi Filesystem
```

## 4. VM scheduling / boot

vm1 콘솔에서 Fedora Cloud Edition 43 로그인 프롬프트와 sshd 시작, cloud-init 최종 단계 완료 로그 확인. 다음은 사용자가 제공한 최종 단계 출력(인증 성공의 증거는 아님):
```text
[  279.504722] sh[865]: Completed socket interaction for boot stage final
```

vm2 최초 FailedScheduling 이벤트:
```text
0/3 nodes are available: 3 node(s) didn't match Pod's node affinity/selector.
Successfully assigned default/virt-launcher-vm2-zqq8b to w1
```

11:26:02 KST VMI 출력 선별(마이그레이션 전):
```text
NAME     PHASE    IP             NODENAME   READY   LIVE-MIGRATABLE
testvm   Running  172.20.190.71  w1         True    True
vm1      Running  172.20.80.206  w2         True    False
vm2      Running  172.20.190.84  w1         True    False
```

모든 해당 launcher Pod 2/2 Running, 0 restarts.

## 5. NodePort 및 CirrOS HTTP 실측

```text
NAME          TYPE       CLUSTER-IP      PORT(S)
testvm-http   NodePort   10.106.185.10   8080:31829/TCP
testvm-ssh    NodePort   10.98.185.51    22:31688/TCP
```

```powershell
PS> curl.exe http://192.168.120.160:31829
Migration test
```

VM 내부 nc에 GET 요청 기록 확인. migration 전 HTTP 응답이며 중단 시간 실측은 아님.

## 6. CirrOS 이동 결과

```text
NAME                        PHASE       VMI
kubevirt-migrate-vm-ll9hp    Scheduling  testvm
kubevirt-migrate-vm-ll9hp    Scheduled   testvm
kubevirt-migrate-vm-ll9hp    PreparingTarget testvm
kubevirt-migrate-vm-ll9hp    TargetReady testvm
kubevirt-migrate-vm-ll9hp    Running     testvm
kubevirt-migrate-vm-ll9hp    Succeeded   testvm
```

후속 실제 조회:
```text
testvm   Running   172.20.190.71   w2   True   True
```

## 7. vm2 masquerade 및 migration 재시도

수정 전:
```json
[{"bridge":{},"name":"default"}]
```
```text
reason: InterfaceNotLiveMigratable
message: cannot migrate VMI which does not use masquerade or a migratable plugin to connect to the pod network
status: False
```

수정·재시작 후:
```json
[{"masquerade":{},"model":"virtio","name":"default"}]
```
```json
{"lastProbeTime":null,"lastTransitionTime":null,"status":"True","type":"LiveMigratable"}
```

첫 실패 이벤트 (축약):
```text
migrationTargetPodUnschedulable: Migration target pod for VMI [default/vm2] is currently unschedulable.
FailedScheduling: 0/3 nodes are available: 3 node(s) didn't match Pod's node affinity/selector.
SuccessfulDelete: unschedulable pod ... timeout period exceeded
FailedMigration: Migration target pod was removed during active migration.
```

Scheduling 03:35:39 UTC, Failed 03:40:39 UTC. 원본 vm2는 w1 Running/Ready True 유지.

라벨 재등록 직후:
```text
NAME      STATUS  QEMU64
master1   Ready
w1        Ready   true
w2        Ready   true
```

마지막 migration 결과:
```text
NAME                        PHASE        VMI
kubevirt-migrate-vm-ll9hp    Succeeded    testvm
kubevirt-migrate-vm-lzlxt    Failed       vm2
kubevirt-migrate-vm-jh82v    Succeeded    vm2
```

마지막 vm2 이동 대상 노드/IP readback은 개인 자료에 없음. 강사 환경의 w1 이동 결과를 본인 결과로 대신 쓰지 않는다. VMIM Succeeded를 근거로 migration 성공만 확인했다.
