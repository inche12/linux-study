# 12/30 OpenShift 명령 레퍼런스

[실습 본문](실습.md) · [트러블슈팅](트러블슈팅.md). 실제 로그 기반 명령을 읽기 쉽게 정리. 도메인은 lab.example.test 예시로 대체했다. 명령 일괄 실행 금지. 특히 권한 예외 및 patch는 실습 환경에만 적용한 사례다.

## 1. Windows 연결 및 인증 (실제 흐름)
```powershell
ping 192.168.0.201
Test-NetConnection 192.168.0.201 -Port 6443
Test-NetConnection 192.168.0.201 -Port 443
New-Item -ItemType Directory -Force "$env:USERPROFILE\.kube"
Copy-Item "$env:USERPROFILE\Downloads\kubeconfig" "$env:USERPROFILE\.kube\config-openshift"
$env:KUBECONFIG = "$env:USERPROFILE\.kube\config-openshift"
New-Item -ItemType Directory -Force "$env:USERPROFILE\bin"
Copy-Item "$env:USERPROFILE\Downloads\openshift-client-windows\oc.exe" "$env:USERPROFILE\bin\"
$env:Path += ";$env:USERPROFILE\bin"
oc version --client
oc version
oc get nodes -o wide
oc whoami
oc get clusteroperators
oc adm top nodes
oc whoami --show-console
```
새 PowerShell 창에서 KUBECONFIG 선택을 확인. 기존 EKS config는 보존. 클러스터 관리자 자격 증명 내용을 저장소에 올리지 않는다.

## 2. hosts 로컬 DNS 우회 (실제 흐름, 이름은 예시)
```powershell
# 관리자 PowerShell에서
notepad C:\Windows\System32\drivers\etc\hosts
ipconfig /flushdns
Test-NetConnection api.lab.example.test -Port 6443
```
실제 클러스터 이름으로 변경. hosts 파일은 와일드카드 미지원. NS 위임/공용 DNS 복구는 별도.

## 3. RHCOS에서 oc 사용 (실제 흐름)
Windows:
```powershell
ssh core@192.168.0.201
```
RHCOS:
```bash
mkdir -p ~/.kube
chmod 700 ~/.kube
```
다른 Windows PowerShell:
```powershell
scp "$env:USERPROFILE\.kube\config-openshift" core@192.168.0.201:.kube/config
```
RHCOS:
```bash
chmod 600 ~/.kube/config
oc get nodes
oc whoami
uname -a
cat /etc/os-release
ip -br a
```

## 4. Greeter Project/Route (실제 흐름)
```bash
oc new-project test
oc project
oc new-app quay.io/rhdevelopers/greeter
oc get all
oc get pods -o wide
oc get svc
oc expose svc/greeter
oc get route
```
기존 Route가 존재하면 재생성하지 않고 조회. 이름은 예시.
```bash
curl --resolve greeter-test.apps.lab.example.test:80:192.168.0.201 http://greeter-test.apps.lab.example.test
```
Windows PowerShell:
```powershell
curl.exe --resolve greeter-test.apps.lab.example.test:80:192.168.0.201 http://greeter-test.apps.lab.example.test
Test-NetConnection greeter-test.apps.lab.example.test -Port 80
curl.exe http://greeter-test.apps.lab.example.test
```
마지막 두 명령은 실제 도메인 hosts 매핑을 완료한 후 사용한다.

## 5. Developer perspective (실제 설정 변경)
```bash
oc get console.operator.openshift.io cluster -o jsonpath='{.spec.customization.perspectives}'
echo
```
현재 배열 0번이 dev라는 조회 확인 후 수행한 사례:
```bash
oc patch console.operator.openshift.io cluster --type=json -p='[{"op":"replace","path":"/spec/customization/perspectives/0/visibility/state","value":"Enabled"}]'
oc get console.operator.openshift.io cluster -o jsonpath='{.spec.customization.perspectives}'
echo
oc get clusteroperator console
```

## 6. Nginx 1안 (실제 실행)
```bash
oc project test
kubectl create deploy nginx --image=docker.io/nginx
oc logs deployment/nginx
kubectl set image deploy nginx nginx=docker.io/nginxinc/nginx-unprivileged:stable
oc rollout status deployment/nginx --timeout=120s
oc get pods -o wide
oc get deployment nginx
kubectl expose deploy nginx --port=80 --target-port=8080
oc get svc nginx
curl -i --max-time 5 http://10.128.0.149:8080
SVC_IP=$(oc get svc nginx -o jsonpath='{.spec.clusterIP}')
curl -i --max-time 5 http://$SVC_IP:80
oc get pod -l app=nginx -o jsonpath='{.items[0].metadata.annotations.openshift\.io/scc}'
echo
oc exec deployment/nginx -- id
```
실제 Pod IP는 환경마다 다르므로 조회값을 사용. 재사용 가능한 [비특권 예시 YAML](manifests/nginx-unprivileged.example.yaml)은 실제 apply 미검증.

## 7. Nginx 2안 (실제 실행, 권한 예외 실습)
```bash
oc project test
kubectl set image deploy nginx nginx=docker.io/nginx
oc logs -l app=nginx --all-containers=true --tail=30 --prefix
kubectl create sa nginx-sa
oc adm policy add-scc-to-user anyuid -z nginx-sa
oc set sa deploy/nginx nginx-sa
oc rollout status deployment/nginx --timeout=120s
oc get all -o wide
oc patch svc nginx --type=merge -p '{"spec":{"ports":[{"port":80,"protocol":"TCP","targetPort":80}]}}'
oc get svc nginx -o yaml
oc get pod -l app=nginx -o jsonpath='{.items[0].metadata.annotations.openshift\.io/scc}'
echo
oc exec deployment/nginx -- id
oc exec deployment/nginx -- cat /etc/nginx/conf.d/default.conf
SVC_IP=$(oc get svc nginx -o jsonpath='{.spec.clusterIP}')
curl -I --max-time 5 http://$SVC_IP:80
```
실제 결과: 전용 SA anyuid, UID 0, listen 80, HTTP 200. 운영에서는 비root 방식 우선.

## 8. 후속 검증 / 권한 회수 참고 (미실행)
조회만:
```bash
oc get nodes -o wide
oc get clusteroperators
oc get csr
oc get deploy,pod,svc,route -n test
oc get endpointslices -n test -l kubernetes.io/service-name=nginx
oc auth can-i use scc/anyuid --as=system:serviceaccount:test:nginx-sa
```
1안 복귀를 실제로 결정한 경우에만 아래 순서 참고. 기존 SA가 다른 워크로드에 사용되는지 확인 후 진행, rollout 중 일시적인 서비스 불일치가 발생할 수 있으므로 운영 일정/승인 필요.
```bash
oc -n test set image deployment/nginx nginx=docker.io/nginxinc/nginx-unprivileged:stable
oc -n test set sa deployment/nginx default
oc -n test rollout status deployment/nginx --timeout=120s
oc -n test patch svc nginx --type=merge -p '{"spec":{"ports":[{"port":80,"protocol":"TCP","targetPort":8080}]}}'
oc -n test adm policy remove-scc-from-user anyuid -z nginx-sa
oc -n test get pod -l app=nginx -o jsonpath='{.items[0].metadata.annotations.openshift\.io/scc}'
echo
oc -n test exec deployment/nginx -- id
SVC_IP=$(oc -n test get svc nginx -o jsonpath='{.spec.clusterIP}')
curl -I --max-time 5 "http://$SVC_IP:80"
```
회수 및 HTTP 재검증은 아직 실행하지 않았다.

Worker 추가 시 CSR은 목록 및 요청 주체를 먼저 확인하고 신뢰할 수 있는 실제 노드 요청만 승인한다. 추가 Worker 설치 여부와 CSR 승인은 12/30 본인 로그 미확인.
