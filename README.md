# CS Web Lab

Containerimage voor les 2 van CS Basics: Network Basics met Nmap.

Het image bevat een kleine Nginx-webserver met:

- een herkenbare startpagina;
- een `/health` endpoint;
- labheaders voor herkenning met `curl -I`;
- interne containerpoort `80`.

## Gebruik door studenten

```bash
docker pull ghcr.io/windesheim-hbo-ict/cs-web-lab:les2
docker run --rm -d --name cs-web-lab -p 127.0.0.1:8080:80 ghcr.io/windesheim-hbo-ict/cs-web-lab:les2
```

Controle:

```bash
curl -I http://127.0.0.1:8080
curl http://127.0.0.1:8080/health
```

Opruimen:

```bash
docker stop cs-web-lab
```

## Lokaal bouwen

```bash
docker build -t ghcr.io/windesheim-hbo-ict/cs-web-lab:les2 .
```

## Publicatie

De GitHub Actions workflow in `.github/workflows/publish-ghcr.yml` publiceert automatisch naar GitHub Container Registry:

```text
ghcr.io/windesheim-hbo-ict/cs-web-lab:les2
```

De workflow bouwt voor:

- `linux/amd64`
- `linux/arm64`

