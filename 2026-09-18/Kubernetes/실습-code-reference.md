# 코드 및 설정 발췌

[원본 실습 기록](%EC%8B%A4%EC%8A%B5.md)

원본 문서의 코드 블록 발췌. 실행 결과·예시·오류 재현이 혼재할 수 있으므로 원본 설명을 먼저 확인한다. 일괄 실행 금지. 별도 실행 검증 없음.

## 1. bash

```bash
#!/bin/bash
set -e
mkdir -p "$HOME/.kube"
sudo cp -i /etc/kubernetes/admin.conf "$HOME/.kube/config"
sudo chown "$(id -u):$(id -g)" "$HOME/.kube/config"
chmod 600 "$HOME/.kube/config"
```

## 2. bash

```bash
echo "$TMOUT"
sshd -T | grep -Ei 'clientaliveinterval|clientalivecountmax|channeltimeout|unusedconnectiontimeout'
```

## 3. bash

```bash
kubeadm token list
kubeadm token create --print-join-command
kubectl config get-contexts
```

## 4. bash

```bash
kubectl describe node master1 | grep -i taint
kubectl taint nodes master1 node-role.kubernetes.io/control-plane:NoSchedule-
```

## 5. bash

```bash
source <(kubectl completion bash)
alias k=kubectl
complete -o default -F __start_kubectl k
source <(kubeadm completion bash)
#source <(helm completion bash)
```

## 6. bash

```bash
k run web --image=nginx
k get po -o wide
curl http://172.20.190.66
k expose po web --port=80 --target-port=80 --type=NodePort
k get po,svc
curl http://10.100.230.191
```

## 7. bash

```bash
kubectl expose svc svc-example \
  --port=80 --name=blue --type=NodePort --target-port=80 \
  --dry-run=client -o yaml > svc_template.yaml
kubectl get svc
kubectl get ep
kubectl get svc,ep,deploy,rs,po -o wide --show-labels
```

## 8. bash

```bash
kubectl get deployment example -o wide
kubectl expose deployment example \
  --name=blue --type=NodePort --port=80 --target-port=80 \
  --dry-run=client -o yaml > svc_template.yaml
cat svc_template.yaml
kubectl apply -f svc_template.yaml
kubectl get svc blue -o yaml
kubectl get pods -l app=example -o wide --show-labels
kubectl get endpointslices -l kubernetes.io/service-name=blue -o wide
```

## 9. bash

```bash
kubectl get -n kube-system cm kube-proxy -o yaml
kubectl logs -n kube-system -l k8s-app=kube-proxy --tail=100
```

## 10. bash

```bash
k run lsm web --image inche12/nginx test:nginx
```

## 11. bash

```bash
k describe po lsm
k delete po lsm
k run lsm --image=inche12/test:nginx
k get po lsm -w
```

## 12. bash

```bash
k run nginx-pod --image=nginx
k get po -o wide
k describe po nginx-pod
k get events --sort-by=.metadata.creationTimestamp
k logs nginx-pod
k logs -f nginx-pod
k api-resources | more
k api-resources --namespaced=false
k api-resources --namespaced=true
k get po nginx-pod -o yaml
k get po nginx-pod -v=9
```

## 13. bash

```bash
k get cm kube-root-ca.crt
k get cm kube-root-ca.crt -o yaml
```

## 14. yaml

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: mypod
spec:
  containers:
    - name: nginx
      image: nginx
    - name: c2
      image: busybox
      command: ['sh', '-c', 'echo hello k8s!!! && sleep 3600']
```

## 15. bash

```bash
k exec mypod -- hostname
k exec mypod -c c2 -- hostname
k exec mypod -c c2 -- ip a
k exec mypod -c c2 -it -- /bin/sh
```

## 16. bash

```bash
kubectl label node master1 disktype=ssd
kubectl get node master1 --show-labels
kubectl label node master1 disktype=hdd --overwrite
kubectl get nodes -l disktype=hdd
```

## 17. yaml

```yaml
spec:
  nodeSelector:
    disktype: hdd
```

## 18. bash

```bash
# mypod가 이미 있으면 먼저 상태와 파일을 확인한다.
kubectl get pod mypod -o wide
# 기존 standalone Pod의 nodeSelector 변경은 일반적으로 재생성이 필요하다.
# 보존할 데이터가 없는 실습 Pod일 때만 삭제 후 수정한 파일로 생성한다.
kubectl delete pod mypod
kubectl create -f simple.yaml
kubectl get pod mypod -o wide
kubectl describe pod mypod
```

## 19. bash

```bash
# nodeSelector 실습 종료 후 label 삭제
kubectl label node master1 disktype-
```

## 20. bash

```bash
k exec web -- ls /
k exec web -- env
k exec -it web -- /bin/bash
df -h
cat /etc/hosts
id
exit
```

## 21. bash

```bash
k get -f simple.yaml
k delete -f simple.yaml
k get po mypod -o yaml > mypod.yaml
k delete po mypod
k create -f mypod.yaml
cp mypod.yaml pod_template.yaml
```

## 22. bash

```bash
k create deploy example --image=nginx --dry-run=client -o yaml > deploy_template.yaml
k create -f deploy_template.yaml
k get deploy,rs,po
```

## 23. bash

```bash
k create deploy test --image=nginx --dry-run=server -o yaml > deploy_full_template.yaml
diff -u deploy_template.yaml deploy_full_template.yaml
```

## 24. bash

```bash
kubectl scale deployment example --replicas=3
kubectl get deployment example
kubectl get pods -l app=example -o wide
```

## 25. bash

```bash
k delete po --all
```

## 26. bash

```bash
kubectl rollout restart deployment green
kubectl rollout status deployment green
# 삭제 실습은 대상 label로 범위를 좁힌다.
kubectl get pods -l app=green
kubectl delete pod -l app=green
```

## 27. bash

```bash
k create deploy nginx --image=nginx
kubectl get all -o wide --show-labels
```

## 28. bash

```bash
k get deploy,rs -o wide --show-labels
k get po -l app=example -o wide
k get po -l app=nginx -o wide
```

## 29. bash

```bash
kubectl get rs,pods -l app=green -o wide --show-labels
kubectl label pod <대상-Pod> app=green-failed --overwrite
kubectl get pods -o wide --show-labels
kubectl get pods -l app=green
kubectl get pods -l app=green-failed
kubectl get endpointslices -l kubernetes.io/service-name=blue -o wide
```

## 30. bash

```bash
kubectl get deployment example -o yaml
kubectl get svc blue -o yaml
kubectl get pods -o wide --show-labels
```

## 31. bash

```bash
kubectl set image deployment/example nginx=rosehs00/app:v1
kubectl rollout status deployment/example
kubectl set image deployment/example nginx=rosehs00/app:v2
kubectl rollout status deployment/example
kubectl rollout history deployment/example
kubectl get rs,pods -l app=example -o wide
```

## 32. bash

```bash
kubectl rollout history deployment/example
# revision 3이 실제로 존재하고 원하는 이미지인지 먼저 확인
kubectl rollout history deployment/example --revision=3
kubectl rollout undo deployment/example --to-revision=3
kubectl rollout status deployment/example
```

## 33. bash

```bash
kubectl set image deployment/example nginx=rosehs00/app:v1
kubectl rollout status deployment/example
# green이 없는 경우 생성. 이미 있다면 먼저 image와 replicas를 조회한다.
kubectl create deployment green --image=rosehs00/app:v2
kubectl scale deployment green --replicas=3
kubectl rollout status deployment/green
kubectl get pods -l app=green -o wide
```

## 34. bash

```bash
kubectl port-forward deployment/green 8080:80
```

## 35. bash

```bash
curl http://127.0.0.1:8080/
```

## 36. bash

```bash
kubectl set selector svc blue app=green
kubectl get svc blue -o yaml
kubectl get endpointslices -l kubernetes.io/service-name=blue -o wide
# 문제가 있으면 이전 환경으로 복구
kubectl set selector svc blue app=example
kubectl get endpointslices -l kubernetes.io/service-name=blue -o wide
```

## 37. bash

```bash
# 당시 사용한 설치 URL. latest는 시간이 지나면 다른 버전을 가리킨다.
kubectl apply -f \
  https://github.com/kubernetes-sigs/metrics-server/releases/latest/download/components.yaml
kubectl top nodes
kubectl top pods -A
kubectl top pods -A --containers
```

## 38. bash

```bash
# 설치 버전과 상태를 남기는 보충 조회
kubectl get deployment metrics-server -n kube-system \
  -o jsonpath='{.spec.template.spec.containers[*].image}'
kubectl get pods -n kube-system -l k8s-app=metrics-server
kubectl get apiservice v1beta1.metrics.k8s.io
```

## 39. bash

```bash
kubectl logs -n kube-system <metrics-server-pod>
# 재시작 직전 실패 로그가 필요할 때
kubectl logs -n kube-system <metrics-server-pod> --previous
```

## 40. yaml

```yaml
args:
  - --secure-port=10250 --kubelet-insecure-tls
```

## 41. bash

```bash
kubectl edit deployment -n kube-system metrics-server
```

## 42. yaml

```yaml
args:
  - --cert-dir=/tmp
  - --secure-port=10250
  - --kubelet-insecure-tls
  - --kubelet-preferred-address-types=InternalIP,ExternalIP,Hostname
  - --kubelet-use-node-status-port
  - --metric-resolution=15s
```

## 43. bash

```bash
kubectl rollout status deployment/metrics-server -n kube-system
kubectl get pods -n kube-system -l k8s-app=metrics-server
kubectl top nodes
kubectl top pods -A --containers
```

## 44. bash

```bash
kubectl apply -f \
  https://raw.githubusercontent.com/kubernetes/dashboard/v2.6.1/aio/deploy/recommended.yaml
kubectl get svc -n kubernetes-dashboard
kubectl edit svc kubernetes-dashboard -n kubernetes-dashboard
```

## 45. yaml

```yaml
spec:
  type: NodePort
```

## 46. bash

```bash
kubectl get sa -n kubernetes-dashboard
kubectl create token kubernetes-dashboard -n kubernetes-dashboard
```

## 47. bash

```bash
kubectl get namespace test-ns
# 없을 때만 실행
kubectl create namespace test-ns
kubectl create role service-rd \
  --verb=get,list --resource=services -n test-ns
kubectl create rolebinding test-rolebinding \
  --role=service-rd -n test-ns --serviceaccount=test-ns:default
kubectl get clusterrole cluster-admin -o yaml
```

## 48. bash

```bash
kubectl auth can-i list services -n test-ns --as=system:serviceaccount:test-ns:default
kubectl auth can-i delete services -n test-ns --as=system:serviceaccount:test-ns:default
kubectl auth can-i list pods -n test-ns --as=system:serviceaccount:test-ns:default
```

## 49. bash

```bash
kubectl create clusterrolebinding kdb-admin \
  --serviceaccount=kubernetes-dashboard:kubernetes-dashboard \
  --clusterrole=cluster-admin
kubectl edit deployment kubernetes-dashboard -n kubernetes-dashboard
```

## 50. yaml

```yaml
args:
  - --enable-skip-login
  - --disable-settings-authorizer
  - --auto-generate-certificates
  - --namespace=kubernetes-dashboard
```

## 51. bash

```bash
kubectl delete clusterrolebinding kdb-admin
kubectl edit deployment kubernetes-dashboard -n kubernetes-dashboard
kubectl rollout status deployment/kubernetes-dashboard -n kubernetes-dashboard
# 외부 NodePort가 더 이상 필요하지 않을 때 spec.type 변경 및 nodePort 필드 제거
kubectl edit svc kubernetes-dashboard -n kubernetes-dashboard
kubectl get svc -n kubernetes-dashboard
```
