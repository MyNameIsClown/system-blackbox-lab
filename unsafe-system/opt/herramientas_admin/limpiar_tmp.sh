#!/bin/bash
# Limpia archivos temporales de mas de 7 dias
find /tmp -type f -mtime +7 -delete
echo "Limpieza de /tmp completada."
