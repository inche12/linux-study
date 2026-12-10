# 코드 및 설정 발췌

[원본 실습 기록](%EC%8B%A4%EC%8A%B5.md)

원본 문서의 코드 블록 발췌. 실행 결과·예시·오류 재현이 혼재할 수 있으므로 원본 설명을 먼저 확인한다. 일괄 실행 금지. 별도 실행 검증 없음.

## 1. bash

```bash
aws configure --profile lab-user
```

## 2. bash

```bash
aws sts get-caller-identity --profile lab-user
```

## 3. json

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": { "Service": "ec2.amazonaws.com" },
      "Action": "sts:AssumeRole"
    }
  ]
}
```

## 4. json

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "s3:ListAllMyBuckets",
      "Resource": "*"
    }
  ]
}
```

## 5. json

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "sts:AssumeRole",
      "Resource": "arn:aws:iam::222222222222:role/ljyS3-VPC"
    }
  ]
}
```

## 6. json

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": { "AWS": "arn:aws:iam::111111111111:root" },
      "Action": "sts:AssumeRole"
    }
  ]
}
```

## 7. bash

```bash
aws sts assume-role --role-arn arn:aws:iam::222222222222:role/ljyS3-VPC --role-session-name lab-20260922 --profile lab-user
```

## 8. ini

```ini
[profile cross-jyl]
role_arn = arn:aws:iam::222222222222:role/ljyS3-VPC
source_profile = lab-user
role_session_name = lab-20260922
region = ap-northeast-2
```

## 9. bash

```bash
aws sts get-caller-identity --profile cross-jyl
```

## 10. bash

```bash
aws s3 ls --profile cross-jyl
```

## 11. bash

```bash
aws s3 ls
```

## 12. bash

```bash
aws s3 ls
```

## 13. bash

```bash
id
```

## 14. bash

```bash
pwd
```

## 15. bash

```bash
cd ~/.ssh
```

## 16. bash

```bash
ls
```

## 17. bash

```bash
cat authorized_keys
```

## 18. powershell

```powershell
Test-NetConnection 3.39.25.212 -Port 22
```
