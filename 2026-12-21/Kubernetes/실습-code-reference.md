# 2026-12-21 | Kubernetes 보안 실습 명령 및 검증
[상세 원본](실습.md) · [12/16 보안 이론](../../2026-12-16/Kubernetes/실습.md)

> 전체 자동 실행 스크립트가 아니다. Namespace와 존재하는 Pod를 확인한 뒤 필요한 단계만 수행한다. 실제 로그에서 생략된 Namespace를 일부 명시했다.

## 기본 점검
```bash
cd ~/sec
ls -l
kubens
kubectl config view --minify -o jsonpath='{..namespace}'; echo
kubectl get po -n test -o wide
kubectl get -f test-pod-ro.yaml -n test
# YAML 검토 예시; 서버 admission dry-run은 후속 검증
kubectl create --dry-run=client -n test -f test-pod-ro.yaml -o yaml
```
파일명과 metadata.name은 독립적이다. cat 출력과 kubectl 목록을 함께 확인한다.

## 원본 및 재현 예제
- [test-pod-ro.yaml](manifests/test-pod-ro.yaml): 실제 cat 내용. 읽기 전용 루트와 쓰기 가능한 emptyDir.
- [test-pod-cap.yaml](manifests/test-pod-cap.yaml): 실제 cat 내용, 적용 확인 없음. 같은 이름 test-pod이므로 동시에 적용하지 않는다.
- [test-pod-vol.example.yaml](manifests/test-pod-vol.example.yaml): 공유 그룹·UID 재현용. 실제 원본 YAML 전체 미확인.

```bash
# 이미 존재하는 Pod에서 확인 (실제 로그)
kubectl exec -n test test-pod-vol -c test1 -- id
kubectl exec -n test test-pod-vol -c test1 -- touch /vol/share_file
kubectl exec -n test test-pod-vol -c test2 -- ls -l /vol
kubectl exec -n test test-pod -- touch /f1       # 예상: ro 에러
kubectl exec -n test test-pod -- touch /vol/f1  # 예상: 성공
# 추가 학습: 본인 실행 미확인
kubectl exec -n test test-pod -- sh -c 'grep Cap /proc/1/status'
# Linux 호스트에서 libcap 도구 사용 가능 시
# capsh --decode=<CapEff의 16진수>
```

## PSA (강의 예시; 본인 적용 미확인)
```bash
kubectl get ns --show-labels
# 운영 Namespace에 바로 적용하지 말고 영향을 검토
# kubectl label --overwrite ns kubernetes-dashboard pod-security.kubernetes.io/enforce=baseline
kubectl get ns kubernetes-dashboard --show-labels
```

## CIS kube-bench (Job 실행 확인)
```bash
kubectl get jobs -n test
kubectl get pods -n test -l job-name=kube-bench
kubectl logs job/kube-bench -n test | tee ~/sec/kube-bench-result.txt
tail -n 30 ~/sec/kube-bench-result.txt
# 후속 점검: 실제 검사 대상 노드에서 조회만
systemctl cat kubelet
sudo stat -c '%a %U:%G %n' /var/lib/kubelet/config.yaml
```
설치 당시 main 브랜치 Job을 사용했지만 재현 시 버전 또는 커밋을 고정하고 매니페스트의 호스트 마운트·권한을 사전 검토한다. 서비스 파일 경로는 systemctl cat 출력과 검사 원문을 대조한다. 운영 파일 권한 변경은 별도 변경 관리 대상.

## Trivy (강의 예제)
```bash
trivy image --severity HIGH,CRITICAL -f table -o trivy_result.txt docker.io/rosehs00/test:nginx
more trivy_result.txt
# CI 정책 검토 시 --exit-code 1 옵션을 별도 판단
```
스캔 보고서 자체가 컨테이너 수정은 아니다. 본인 결과 파일 및 개선 후 재스캔은 미확인.

## 정리
실제 test-pod-vol 삭제 후 목록에서 부재 확인. 다른 Pod 및 Job 삭제 완료는 기록되지 않음. 다음 날 test Namespace 삭제는 [12/22 기록](../../2026-12-22/Kubernetes/실습.md) 참고.
