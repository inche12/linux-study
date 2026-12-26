# 2026-12-22 | NetworkPolicy 재현 및 검증 명령
[상세 원본](실습.md)

> 실제 실행을 기록한 명령과 재현용 예시를 구분한다. 운영 클러스터의 통신을 차단할 수 있으므로 실습 Namespace와 대상 selector 확인 후 정책을 선택적으로 적용한다. 이미 존재하는 리소스를 중복 생성하지 않는다.

## 조회 및 진단 (실제 명령 / 추가 조회)
```bash
kubectl get ns --show-labels
kubectl get po -n front-end -o wide --show-labels
kubectl get po -n db -o wide --show-labels
kubectl get po -n default
kubectl get netpol -A
# 추가 진단
kubectl describe pod -n front-end -l app=webapp1
kubectl describe pod -n default client2
kubectl logs -n default client2 --previous
kubectl get events -n front-end --sort-by=.metadata.creationTimestamp
```
ImagePullBackOff는 이벤트, CrashLoopBackOff는 종료 사유·이전 로그부터 점검한다.

## 정책 적용 (실습 당시 명령의 파일명 대응)
- [net-default.example.yaml](manifests/net-default.example.yaml): ingress-only 재현 예제. 세 Namespace에 적용/타임아웃 확인은 실제 기록.
- [net-1.yaml](manifests/net-1.yaml): 같은 Namespace의 client1에게 webapp1 TCP/80 허용.
- [net-2.yaml](manifests/net-2.yaml): front-end Namespace에서 db Pod TCP/80 허용.
- [net-2-pod-all.example.yaml](manifests/net-2-pod-all.example.yaml): 범위 확장, 실제 적용 미확인.

```bash
# 아래는 이 디렉터리에서 선택적으로 수행하는 재현 명령.
kubectl create -f manifests/net-default.example.yaml -n default
kubectl create -f manifests/net-default.example.yaml -n db
kubectl create -f manifests/net-default.example.yaml -n front-end
kubectl create -f manifests/net-1.yaml -n front-end
kubectl apply -f manifests/net-2.yaml -n db
kubectl get netpol -A
# 확장 정책은 미적용 예시, 적용 전에 검토
# kubectl apply -f manifests/net-2-pod-all.example.yaml -n db
```

## 연결 테스트
```bash
# 동적으로 현재 Pod IP 조회 (재현 편의를 위한 추가 명령)
WEB_IP=$(kubectl get pod -n front-end -l app=webapp1 -o jsonpath='{.items[0].status.podIP}')
DB_IP=$(kubectl get pod -n db db -o jsonpath='{.status.podIP}')
kubectl exec -n front-end client1 -- curl --connect-timeout 5 --max-time 10 "http://${WEB_IP}"
kubectl exec -n default client2 -- curl --connect-timeout 5 --max-time 10 "http://${WEB_IP}"
kubectl exec -n front-end client1 -- curl --connect-timeout 5 --max-time 10 "http://${DB_IP}"
```
실제 로그에서는 당시 IP와 --connect-timeout 5를 사용했다. 위 변수/--max-time은 보충 예제; 빈 IP인 경우 테스트하지 않는다. 동일 단계의 성공/실패 결과는 [상세 원본의 매트릭스](실습.md#section-7) 참조.

## 후속 확인 (미실행)
```bash
kubectl describe netpol -n front-end net-1
kubectl describe netpol -n db net-2
kubectl get ns -L ns
kubectl get pod -n db -l run=db -o wide
```
실습 종료 시에는 생성한 정책 및 워크로드 목록을 확인한 뒤 의도한 리소스만 정리한다. 기존 mydb-mariadb 및 공유 Namespace 삭제 주의. 전체 정리 완료 출력은 없음.
