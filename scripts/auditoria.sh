#!/bin/bash
# Script de auditoría del sistema
LOG="/srv/proyecto/logs/auditoria_$(date +%Y-%m-%d).log"

{
echo "===== AUDITORÍA DIARIA ====="
echo "Fecha: $(date)"
echo "--- Uptime ---"
uptime
echo "--- Usuarios conectados ---"
who
echo "--- Uso de disco ---"
df -h
echo "--- RAM ---"
free -h
echo "--- Procesos más pesados ---"
ps aux --sort=-%cpu | head
echo "--- Conexiones de red ---"
ss -tulnp
echo "============================="
} >> "$LOG"
