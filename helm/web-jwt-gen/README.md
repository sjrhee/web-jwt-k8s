# Web JWT Generator Helm Chart

Kubernetes 환경에서 Web JWT Generator 애플리케이션을 배포하기 위한 Helm 차트입니다.

## 소개

이 차트는 Tomcat 9 기반의 JWT 생성 웹 애플리케이션을 Kubernetes 클러스터에 배포합니다.

## 사전 요구사항

- Kubernetes 1.19+
- Helm 3.0+

## 설치 방법

### Helm Repository 추가

```bash
helm repo add web-jwt-gen https://sjrhee.github.io/
helm repo update
```

### 기본 설치

```bash
helm install my-jwt-app web-jwt-gen/web-jwt-gen
```

### 커스텀 값으로 설치

```bash
helm install my-jwt-app web-jwt-gen/web-jwt-gen \
  --set replicaCount=2 \
  --set service.type=LoadBalancer
```

### values 파일 사용

```bash
helm install my-jwt-app web-jwt-gen/web-jwt-gen -f custom-values.yaml
```

## 설정 옵션

| 파라미터 | 설명 | 기본값 |
|---------|------|--------|
| `replicaCount` | Pod 복제본 수 | `1` |
| `image.repository` | 이미지 저장소 | `ttl.sh/web-jwt-gen-1764032058` |
| `image.tag` | 이미지 태그 | `1h` |
| `image.pullPolicy` | 이미지 Pull 정책 | `IfNotPresent` |
| `service.type` | 서비스 타입 (NodePort/LoadBalancer/ClusterIP) | `NodePort` |
| `service.port` | 서비스 포트 | `80` |
| `service.targetPort` | 컨테이너 포트 | `8080` |
| `resources.limits.cpu` | CPU 제한 | - |
| `resources.limits.memory` | 메모리 제한 | - |
| `resources.requests.cpu` | CPU 요청 | - |
| `resources.requests.memory` | 메모리 요청 | - |

## 삭제 방법

```bash
helm uninstall my-jwt-app
```

## 업그레이드

```bash
helm upgrade my-jwt-app web-jwt-gen/web-jwt-gen
```

## 예제

### LoadBalancer 타입으로 배포

```bash
helm install my-jwt-app web-jwt-gen/web-jwt-gen \
  --set service.type=LoadBalancer
```

### 리소스 제한 설정

```bash
helm install my-jwt-app web-jwt-gen/web-jwt-gen \
  --set resources.limits.cpu=500m \
  --set resources.limits.memory=512Mi \
  --set resources.requests.cpu=250m \
  --set resources.requests.memory=256Mi
```

## 문제 해결

### Pod가 시작되지 않는 경우

```bash
kubectl get pods -l app.kubernetes.io/name=web-jwt-gen
kubectl describe pod <pod-name>
kubectl logs <pod-name>
```

### 서비스 접속 확인

```bash
kubectl get svc
```

## 라이선스

이 프로젝트는 원본 Web_JWT_gen 프로젝트의 라이선스를 따릅니다.

## 기여

이슈 및 Pull Request는 GitHub 저장소에서 환영합니다.
