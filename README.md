# Proyecto Administración de Redes - Gustavo Morales

Este repositorio contiene los scripts y archivos de configuración usados en el proyecto final
de Administración de Redes, basado en una infraestructura Linux tipo cliente-servidor.

## Estructura

- `scripts/`
  - `backup.sh`      → Respaldo comprimido de /srv/proyecto con log en /srv/proyecto/logs.
  - `auditoria.sh`   → Auditoría básica del sistema (uptime, usuarios, disco, RAM, procesos, red).
  - `health.sh`      → Verificación rápida de servicios (apache2, smbd, ssh, conexión a Internet).

- `config/`
  - `smb.conf.example`            → Fragmento de configuración de Samba con recursos publico, privado y docs.
  - `apache-proyecto.conf.example`→ VirtualHost sencillo para el sitio del proyecto.
  - `rc.local`                    → Ejecución automática de health.sh al inicio.
  - `rc-local.service`            → Unidad de systemd para habilitar /etc/rc.local.

- `docs/`
  - `comandos_proyecto.md`        → Lista de comandos principales usados en la práctica.
  - `cron_jobs.txt`               → Entradas recomendadas para crontab.

## Uso rápido

Copiar los scripts a `/usr/local/bin`, dar permisos de ejecución:

```bash
sudo cp scripts/*.sh /usr/local/bin/
sudo chmod +x /usr/local/bin/*.sh
```

Crear estructura del proyecto:

```bash
sudo mkdir -p /srv/proyecto/{publico,privado,docs,logs,respaldos}
sudo chown -R sysadmin:proyecto /srv/proyecto
sudo chmod -R 2770 /srv/proyecto
sudo chmod 775 /srv/proyecto/publico
sudo chmod 770 /srv/proyecto/privado
sudo chmod 700 /srv/proyecto/logs
```

Configurar cron (como root):

```bash
sudo crontab -e
# Añadir:
# 0 3 * * * /usr/local/bin/backup.sh
# 0 */6 * * * /usr/local/bin/auditoria.sh
```

