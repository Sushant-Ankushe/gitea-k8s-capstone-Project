#!/bin/sh
# Dump the Gitea database to /backups and keep 3 days of dumps.
set -eu
PGPASSWORD="$(cat /run/secrets/postgres/password)"
export PGPASSWORD
file="/backups/gitea-$(date -u +%Y%m%dT%H%M%SZ).dump"
pg_dump -h postgres-0.postgres.gitea.svc.cluster.local -U gitea -d gitea -Fc -f "$file"
echo "wrote $file ($(du -h "$file" | cut -f1))"
find /backups -name 'gitea-*.dump' -mtime +3 -delete
ls -lh /backups
