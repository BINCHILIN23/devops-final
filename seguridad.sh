#!/bin/bash
# ============================================================
# seguridad.sh - Análisis DevSecOps y monitoreo
# Proyecto final DevOps - estudiante02
# Uso:
#   ./seguridad.sh             -> ejecuta escaneos + monitoreo
#   ./seguridad.sh escanear    -> solo escaneos de seguridad
#   ./seguridad.sh monitorear  -> solo monitoreo
# ============================================================

NUM="02"
PUERTO="80${NUM}"
PROYECTO="estudiante${NUM}"
IMAGEN="${PROYECTO}-api"
CONT_API="est${NUM}_api"
REPORTES="reportes"
LOG="monitoreo.log"

mkdir -p "$REPORTES"

escanear() {
  echo "===== Análisis DevSecOps - $(date '+%Y-%m-%d %H:%M:%S') ====="

  echo "[1/5] Gitleaks: búsqueda de secretos en el repositorio..."
  docker run --rm -v "$PWD:/repo" \
    -e GIT_CONFIG_COUNT=1 -e GIT_CONFIG_KEY_0=safe.directory -e GIT_CONFIG_VALUE_0='*' \
    zricethezav/gitleaks:latest detect --source=/repo -v \
    > "$REPORTES/gitleaks.txt" 2>&1 \
    && echo "      OK: no se encontraron secretos" \
    || echo "      ATENCIÓN: revise $REPORTES/gitleaks.txt"

  echo "[2/5] Semgrep: análisis estático del código..."
  docker run --rm -v "$PWD:/src" semgrep/semgrep \
    semgrep scan --config auto /src \
    > "$REPORTES/semgrep.txt" 2>&1
  echo "      Reporte: $REPORTES/semgrep.txt"

  echo "[3/5] Syft: inventario de dependencias (SBOM) de la imagen..."
  docker run --rm -v /var/run/docker.sock:/var/run/docker.sock \
    anchore/syft:latest "$IMAGEN" -o table \
    > "$REPORTES/syft-sbom.txt" 2>&1
  echo "      Reporte: $REPORTES/syft-sbom.txt"

  echo "[4/5] Trivy: vulnerabilidades de la imagen..."
  docker run --rm -v /var/run/docker.sock:/var/run/docker.sock \
    aquasec/trivy:latest image --severity HIGH,CRITICAL "$IMAGEN" \
    > "$REPORTES/trivy.txt" 2>&1
  echo "      Reporte: $REPORTES/trivy.txt"

  echo "[5/5] Hadolint: buenas prácticas del Dockerfile..."
  docker run --rm -i hadolint/hadolint < Dockerfile \
    > "$REPORTES/hadolint.txt" 2>&1 \
    && echo "      OK: Dockerfile sin observaciones" \
    || echo "      Observaciones en $REPORTES/hadolint.txt"

  echo "===== Reportes generados en $REPORTES/ ====="
  ls -lh "$REPORTES"
}

monitorear() {
  FECHA=$(date '+%Y-%m-%d %H:%M:%S')
  echo "===== Monitoreo - $FECHA ====="

  RESPUESTA=$(curl -s -m 5 "http://localhost:${PUERTO}/health")
  CODIGO=$(curl -s -m 5 -o /dev/null -w "%{http_code}" "http://localhost:${PUERTO}/health")

  if [ "$CODIGO" = "200" ]; then
    ESTADO="OK - La API responde (HTTP $CODIGO) $RESPUESTA"
  else
    ESTADO="ERROR - La API no responde (HTTP $CODIGO)"
  fi
  echo "$ESTADO"

  echo "--- Estado de los contenedores ---"
  docker ps -a --filter "name=est${NUM}_" \
    --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

  echo "--- Últimos 10 registros de log de la API ---"
  docker logs --tail 10 "$CONT_API" 2>&1

  echo "[$FECHA] $ESTADO" >> "$LOG"
  echo "Resultado registrado en $LOG"
}

case "$1" in
  escanear)   escanear ;;
  monitorear) monitorear ;;
  *)          escanear; monitorear ;;
esac
