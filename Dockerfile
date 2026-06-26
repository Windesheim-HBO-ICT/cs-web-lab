FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="CS Web Lab"
LABEL org.opencontainers.image.description="Lokale webserver voor les 2: Network Basics met Nmap."
LABEL org.opencontainers.image.source="https://github.com/Windesheim-HBO-ICT/cs-web-lab"

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY public/ /usr/share/nginx/html/

EXPOSE 80
