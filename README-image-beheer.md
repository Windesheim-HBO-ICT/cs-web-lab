# Beheer: image publiceren via GHCR

Deze map bevat de bestanden voor het containerimage van les 2:

```text
ghcr.io/windesheim-hbo-ict/cs-web-lab:les2
```

De GitHub-repository is:

```text
git@github.com:Windesheim-HBO-ICT/cs-web-lab.git
```

Studenten bouwen het image niet zelf. Zij gebruiken:

```bash
docker pull ghcr.io/windesheim-hbo-ict/cs-web-lab:les2
docker run --rm -d --name cs-web-lab -p 127.0.0.1:8080:80 ghcr.io/windesheim-hbo-ict/cs-web-lab:les2
```

## Bestanden voor de repository

Plaats in de root van `cs-web-lab` minimaal:

```text
Dockerfile
.dockerignore
nginx/default.conf
public/index.html
.github/workflows/publish-ghcr.yml
README.md
```

De workflow publiceert naar:

```text
ghcr.io/windesheim-hbo-ict/cs-web-lab:les2
```

Let op: Docker/GHCR image-referenties worden lowercase gebruikt. Daarom staat in de image-URL `windesheim-hbo-ict`, ook al heet de GitHub-organisatie zichtbaar `Windesheim-HBO-ICT`.

## Lokaal testen voor publicatie

Start Docker Desktop en bouw lokaal:

```bash
docker build -t ghcr.io/windesheim-hbo-ict/cs-web-lab:les2 .
```

Start een testcontainer:

```bash
docker run --rm -d --name cs-web-lab-test -p 127.0.0.1:8080:80 ghcr.io/windesheim-hbo-ict/cs-web-lab:les2
```

Controleer:

```bash
curl -I http://127.0.0.1:8080
curl http://127.0.0.1:8080/health
docker logs --tail 20 cs-web-lab-test
```

Verwacht:

- `curl -I` toont `HTTP/1.1 200 OK`;
- headers bevatten `X-CS-Lab: les2-network-basics`;
- `/health` geeft `ok` terug.

Opruimen:

```bash
docker stop cs-web-lab-test
```

## Publiceren via GitHub Actions

De workflow staat in:

```text
.github/workflows/publish-ghcr.yml
```

De workflow draait bij:

- push naar `main`;
- tags die beginnen met `v`;
- handmatige start via `workflow_dispatch`.

De workflow:

- logt in op `ghcr.io` met `GITHUB_TOKEN`;
- bouwt multi-arch images voor `linux/amd64` en `linux/arm64`;
- publiceert tags `les2`, Git-tags en `sha-...`.

Daarmee werkt hetzelfde image op Intel/AMD-laptops en Apple Silicon.

## Package zichtbaar maken voor studenten

Na de eerste succesvolle workflow-run bestaat het package in GitHub Packages. Controleer daarna in GitHub:

1. Ga naar de organisatie `Windesheim-HBO-ICT`.
2. Open `Packages`.
3. Open package `cs-web-lab`.
4. Zet de visibility op public, tenzij studenten allemaal geauthenticeerd toegang krijgen.
5. Controleer of `ghcr.io/windesheim-hbo-ict/cs-web-lab:les2` zonder login gepulld kan worden.

Test zonder expliciete login:

```bash
docker logout ghcr.io
docker pull ghcr.io/windesheim-hbo-ict/cs-web-lab:les2
```

## Handmatig publiceren als fallback

Als je zonder GitHub Actions wilt publiceren, gebruik dan een GitHub Personal Access Token met package-rechten.

Login:

```bash
echo "<GITHUB_TOKEN>" | docker login ghcr.io -u <GITHUB_GEBRUIKERSNAAM> --password-stdin
```

Multi-arch build en push:

```bash
docker buildx create --name cs-builder --use
docker buildx build \
  --platform linux/amd64,linux/arm64 \
  -t ghcr.io/windesheim-hbo-ict/cs-web-lab:les2 \
  --push .
```

Controleer het image:

```bash
docker buildx imagetools inspect ghcr.io/windesheim-hbo-ict/cs-web-lab:les2
```

In de output moeten minimaal deze platforms zichtbaar zijn:

```text
linux/amd64
linux/arm64
```

