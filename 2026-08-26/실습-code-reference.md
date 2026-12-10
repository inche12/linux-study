# 코드 및 설정 발췌

[원본 실습 기록](%EC%8B%A4%EC%8A%B5.md)

원본 문서의 코드 블록 발췌. 실행 결과·예시·오류 재현이 혼재할 수 있으므로 원본 설명을 먼저 확인한다. 일괄 실행 금지. 별도 실행 검증 없음.

## 1. vim

```vim
:e!
:r hello.sh
:r !date
```

## 2. vim

```vim
autocmd FileType yaml setlocal ai et ts=2 cursorcolumn
set ts=4
```

## 3. bash

```bash
grep -E -v '^[[:space:]]*#|^$' /etc/profile
grep '^[[:space:]]\+#' /etc/profile
grep -E '^[[:space:]]+#' /etc/profile
```

## 4. bash

```bash
find /etc -name passwd 2>/dev/null
find ~ -mtime 1 -ls
find ~ -mtime +1 -ls
find ~ -mtime -1 -ls
find / -size +1000000c 2>/dev/null
find / -user student -type d 2>/dev/null
find / -perm -4000 -ls 2>/dev/null
find / -perm -2000 -ls 2>/dev/null
mkdir -p /tmp/bk
find . -name 'hello*' -ok cp {} /tmp/bk \;
find . -name 'hello*' -exec cp -r {} /tmp/bk \;
```

## 5. bash

```bash
dnf repolist
dnf search docker
dnf install docker-ce
systemctl enable --now docker
systemctl status docker
```
