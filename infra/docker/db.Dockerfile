# PostgreSQL 16 + PostGIS + H3 (todas open source). Misma base para desarrollo, CI y el primer despliegue.
FROM postgis/postgis:18-3.7@sha256:5444531ee802df86c55f9c9b36f95b1c56b99768278c48105e9e927fe8359a7a
RUN apt-get update \
 && apt-get install -y --no-install-recommends postgresql-16-h3 \
 && rm -rf /var/lib/apt/lists/*
# Sin root (ADR 0266): el entrypoint oficial admite correr como `postgres` si el directorio de datos es suyo, como en
# un volumen nuevo creado desde la imagen.
USER postgres
