# Git · GitOps 학습 범위 및 다음 실습

## Git 기본 구조 (11/19 학습)
```text
Working Directory --git add--> Staging Area --git commit--> Local Repository
                                                         --git push--> GitHub Remote
```
- `git status` 변경 확인
- `git add` 커밋 대상 선택
- `git commit` 로컬 이력
- `git push` 원격 반영
- `git pull` 원격 업데이트를 현재 브랜치에 통합
- `git checkout` 분기 전환/파일 복원, `git merge` 브랜치 병합

## GitOps 핵심
Git의 Kubernetes 선언 상태(YAML/Helm)를 Argo CD가 관찰하고 비교한 다음 Kubernetes에 동기화.

- `OutOfSync`: Git 선언과 실제 클러스터 간 차이.
- `Sync`: Git 상태를 클러스터에 적용.
- `Auto-Sync`: Git 변경 시 자동 동기화(설정에 따라 차이 존재).
- `Self-Heal`: 클러스터 측 수동 변경으로 생긴 Drift를 자동 복구하는 옵션.
- `Prune`: Git에서 삭제된 리소스를 클러스터에서도 제거하는 옵션.

## 강의노트 예제 — 직접 성공한 실습으로 간주하지 않음
강의노트에는 `rosehs00/gitops-argo` 저장소, `rosehs00/app:v1` 이미지, `deploy.yml`, `svc.yml` 생성, replicas 수정·push, Auto-Sync, Self-Heal, Prune 시나리오가 나옴. 해당 저장소는 **강사 예제**이며 사용자 자신의 GitHub 저장소나 수행 결과로 혼동하지 않음.

```bash
# 학습용 명령 예시. 자신의 저장소/컨텍스트를 먼저 확인할 것.
kubectl create deployment myapp --image=nginx --dry-run=client -o yaml > deploy.yml
kubectl expose deployment myapp --name myapp-svc --type NodePort \
  --port 80 --dry-run=client -o yaml > svc.yml
git status
git add deploy.yml svc.yml
git commit -m "Add Kubernetes manifests"
git push origin main
```

## 다음 확인 과제
1. 자신의 GitHub에 별도 GitOps 실습 저장소 생성/선정.
2. 테스트용 namespace·배포 YAML 준비.
3. Argo CD에서 Application 생성 후 Manual Sync 테스트.
4. Auto-Sync / Self-Heal / Prune은 순서대로 안전하게 검증.
5. 외부 Windows에서 kubectl 사용 시 kubeconfig의 API endpoint, TLS SAN, 인증정보를 별도 관리. 인증서 재발급은 무작정 강사 명령 복사 금지.

[11/19 원본](../2026-11-19/KTCloud/실습.md) · [KTCloud 목차](README.md)
