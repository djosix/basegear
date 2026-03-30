# basegear

A lightweight Alpine Linux base image bundling essential CLI tools for CI/CD pipelines. Use it as a base image in your CI jobs to avoid repeatedly installing common utilities like `git`, `curl`, `jq`, and `openssh-client`.

## Included Packages

- `bash`
- `openssh-client`
- `git`
- `openssl`
- `curl`
- `jq`
- `yq`
- `zip`
- `tzdata`
- `python3`
- `py3-pip`

## Usage

Pull the image:

```bash
docker pull djosix/basegear:latest
```

Run interactively:

```bash
docker run -it --rm djosix/basegear:latest
```

Use as a base image in your Dockerfile or CI config:

```dockerfile
FROM djosix/basegear:latest
```

## Build and Push

### Prerequisites

Create a buildx builder and log in to Docker Hub:

```bash
docker buildx create --use
docker login
```

### Build and push multi-platform image

```bash
docker buildx build --push --platform linux/amd64,linux/arm64 -t "djosix/basegear:latest" .
```
