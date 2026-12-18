# 12/16 명령 및 설정 참고

## 실제 실행 기록
```bash
kubectl top pods -A --sort-by=memory
kubectl delete namespace bookinfo
kubectl top nodes
helm list -A
istioctl version
tar -tzf ~/k8s-master1-backup.tar.gz > /dev/null && echo "Backup OK"
kubectl get deploy -n istio-system -o custom-columns=NAME:.metadata.name,REPLICAS:.spec.replicas
kubectl get ns -L istio-injection,istio.io/rev
kubectl scale deployment --all --replicas=0 -n istio-system
kubectl get deploy -n istio-system
kubectl get pods -n istio-system
kubectl top nodes
kubectl create -f pod-rq2.yaml -n space2
sed -i 's/memory: 1Mi/memory: 5Mi/' pod-rq2.yaml
kubectl create -f pod-rq2.yaml -n space2
sed -i 's/memory: 5Mi/memory: 10Mi/' pod-rq2.yaml
kubectl create -f pod-rq2.yaml -n space2
```
위 명령은 과거 실행 발췌이며 일괄 실행 금지. 삭제/스케일 변경은 대상 확인 후에만 수행.

## 재현 및 후속 확인 (미실행)
```bash
kubectl config set-context --current --namespace=default
kubectl apply -f manifests/test-pod-ro.yaml -n default
kubectl exec -n default test-pod-ro -- touch /test.txt
kubectl exec -n default test-pod-ro -- touch /vol/test.txt
```
첫 touch 실패, 두 번째 성공 예상. 실제 출력 미확인.
Istio 복원은 기존 7개 Deployment가 모두 1 replica였던 조건에서만 해당 대상을 확인 후 scale한다. Bookinfo는 별도 재배포 필요.
