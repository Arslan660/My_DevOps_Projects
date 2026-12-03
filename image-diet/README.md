# Docker Image Optimization: Image Diet

A hands-on DevOps project exploring Docker image optimization techniques using Python, Node.js, and Go applications.

The project compares different Docker build strategies to understand how base image selection, dependency installation, and multi-stage builds affect image size and runtime efficiency.

## Project Objectives

- Compare full, slim, and multi-stage Docker build strategies.
- Measure Docker image sizes using an automated Bash script.
- Understand the benefits of multi-stage builds.
- Scan Python application dependencies for known vulnerabilities using Trivy.
- Practice writing and maintaining Dockerfiles for multiple application stacks.

## Project Structure

```text
image-diet/
├── README.md
├── measure.sh
├── python-app/
│   ├── app.py
│   ├── requirements.txt
│   ├── Dockerfile.v1-native
│   ├── Dockerfile.v2-slim
│   ├── Dockerfile.v3-multistage
│   └── trivy-report-final.txt
├── node-app/
│   ├── server.js
│   ├── package.json
│   ├── Dockerfile.v1-naive
│   ├── Dockerfile.v2-slim
│   └── Dockerfile.v3-multistage
└── go-app/
    ├── main.go
    ├── go.mod
    ├── Dockerfile.v1-naive
    ├── Dockerfile.v2-slim
    └── Dockerfile.v3-multistage
```

## Technologies Used

- Docker
- Bash
- Python and Flask
- Node.js and Express
- Go
- Trivy

## Python Image Optimization Results

The following measurements were obtained from the local Docker environment:

| Build Strategy | Image Size |
|---|---:|
| Native Python base image | 1071.7 MB |
| Slim base image | 127.8 MB |
| Multi-stage build | 124.0 MB |

The multi-stage image was approximately 88.4% smaller than the native image in this measurement.

**Note:** Image sizes may vary depending on base image updates, dependency versions, and the local Docker environment.

## Security Scanning

Trivy was used to scan Python application library packages.

The saved report shows zero vulnerability findings for the scanned Python packages. This result applies only to the packages covered by that scan and does not establish that the entire container image is vulnerability-free.

Report: [`python-app/trivy-report-final.txt`](./python-app/trivy-report-final.txt)

## Run the Applications

Build an individual Python image:

```bash
docker build \
  -f image-diet/python-app/Dockerfile.v3-multistage \
  -t python-app:multistage \
  image-diet/python-app
```

Run the Python application:

```bash
docker run --rm -p 5000:5000 python-app:multistage
```

Build and run commands should be executed from the repository root. The Node.js and Go Dockerfiles must be validated before their builds are considered complete.

## Measure Image Sizes

Once all Dockerfiles have been validated, run:

```bash
bash image-diet/measure.sh
```

The script builds the available image variants and prints their sizes for comparison.

## Key Learnings

- Choosing a smaller base image can significantly reduce container image size.
- Multi-stage builds can separate build-time tools from runtime artifacts.
- Installing only production dependencies helps avoid unnecessary packages.
- Container security scanning helps identify known vulnerabilities in application dependencies.
- Automated scripts make image-size comparisons repeatable.

## Project Status

Python image builds and the recorded Python package scan are available. Node.js and Go Dockerfile builds still require validation.

This project is being developed as part of a hands-on DevOps learning portfolio.
