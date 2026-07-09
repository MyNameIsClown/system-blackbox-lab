#!/bin/bash
# Script anadido sin autorizacion el 14/06. NO estaba en el control de versiones.
# Simula exfiltracion periodica de datos cada 5 minutos (contenido de laboratorio, inofensivo).
echo "Recopilando datos internos..." >> /tmp/.oculto_9f2a/datos_extraidos.txt
echo "Enviando a servidor externo 203.0.113.77 (simulado)..." >> /tmp/.oculto_9f2a/datos_extraidos.txt
# FLAG{tarea_cron_maliciosa}
