#!/bin/bash
# Script de verificación rápida de servicios
echo "Chequeo de servicios:"
systemctl is-active apache2 || echo "APACHE FALLÓ"
systemctl is-active smbd || echo "SAMBA FALLÓ"
systemctl is-active ssh || echo "SSH FALLÓ"
ping -c 1 google.com >/dev/null 2>&1 || echo "SIN INTERNET"
