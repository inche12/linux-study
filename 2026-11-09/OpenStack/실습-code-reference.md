# 코드 및 설정 발췌

[원본 실습 기록](%EC%8B%A4%EC%8A%B5.md)

원본 문서의 코드 블록 발췌. 실행 결과·예시·오류 재현이 혼재할 수 있으므로 원본 설명을 먼저 확인한다. 일괄 실행 금지. 별도 실행 검증 없음.

## 1. bash

```bash
ip -br addr
ip route
getenforce
systemctl status NetworkManager
systemctl status network
systemctl status firewalld
cat /etc/hosts
```

## 2. bash

```bash
dnf install -y 'openstack-packstack*'
packstack --gen-answer-file=/root/openstack.txt
cp /root/openstack.txt /root/openstack.ori
vi /root/openstack.txt
time packstack --answer-file=/root/openstack.txt
```

## 3. python

```python
# 설치된 Packstack 특정 버전의 해당 부분
if not hostkey or hostkey.startswith('#'):
    ...
```

## 4. bash

```bash
source /root/keystonerc_admin
openstack token issue -c user_id -c project_id
```
