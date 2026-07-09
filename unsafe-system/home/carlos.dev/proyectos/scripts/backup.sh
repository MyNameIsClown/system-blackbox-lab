#!/bin/bash
tar -czf /backups/api-billing_$(date +%F).tar.gz /home/carlos.dev/proyectos/api-billing
echo "Backup creado."
