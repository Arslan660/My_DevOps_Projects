# Image Diet: Docker image chhoti karo

3 chhoti apps (Python, Node, Go). Har ek ke liye alag-alag Dockerfiles likho aur size compare karo.
App code diya hua hai, **Dockerfiles aap likhoge**.

## Kaise
Har app folder mein `Dockerfile.<naam>` banao, jaise `python-app/Dockerfile.v1-naive`. Phir:
```bash
./measure.sh
```
Ye sab build karke size ki table print karega. Table README mein paste karo.
(Sirf ek version build karna ho: `docker build -f python-app/Dockerfile.v2-slim -t t python-app`)

## Python (python-app/)
| Version | Idea |
|---|---|
| v1-naive | `FROM python:3.12` (full image), `COPY . .`, `pip install` |
| v2-slim | `python:3.12-slim`, `--no-cache-dir`, requirements pehle copy (layer cache) |
| v3-alpine | `python:3.12-alpine` (dekho kya masle aaye) |
| v4-multistage | builder stage mein venv, final stage mein sirf venv + app |
| v5-hardened | v4 + non-root user + gunicorn + HEALTHCHECK |

## Node (node-app/)
| Version | Idea |
|---|---|
| v1-naive | `FROM node:20`, `npm install` |
| v2-slim | `node:20-slim`, `npm ci --omit=dev` (pehle package-lock.json banao: `npm install`) |
| v3-alpine | `node:20-alpine` |
| v4-multistage | deps stage alag, final mein sirf node_modules + server.js, `USER node` |

## Go (go-app/)
| Version | Idea |
|---|---|
| v1-naive | `FROM golang:1.22`, `go build`, wahi image chalao |
| v2-multistage | builder mein build (`CGO_ENABLED=0`), final `FROM alpine` |
| v3-scratch | final stage `FROM scratch` (ya distroless static), sirf binary |

## Sath mein seekho
- `.dockerignore` (node_modules, .git)
- Layer order ka cache par asar (code badalne par kitni layers dobara build hoti hain)
- `docker history <image>` se dekho kaun si layer kitni bari hai
- `trivy image` har version par: size ke sath vulnerabilities bhi kam hoti hain?
- Tool: `dive` (layer explorer)

## Result table (khud bharo)
| App | Version | Size | Trivy HIGH+CRITICAL | Notes |
|---|---|---|---|---|
| python | v1-naive | | | |

## Interview sawal
Image chhoti kaise karte hain? Multi-stage kyun? Alpine kab masla karta hai? scratch image mein shell kyun nahi?
