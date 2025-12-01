#!/bin/bash
# Script de respaldo automático del proyecto de redes
FECHA=$(date +"%Y-%m-%d_%H-%M")
DESTINO="/srv/proyecto/respaldos/respaldo_${FECHA}.tar.gz"
ORIGEN="/srv/proyecto"

tar -czf "$DESTINO" "$ORIGEN" 2>> /srv/proyecto/logs/errores.log
echo "$(date) - Respaldo generado en $DESTINO" >> /srv/proyecto/logs/backup.log
