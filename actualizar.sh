#!/bin/bash
LOG_FILE="/var/log/actualizaciones.log"
DATE=$(date "+%Y-%m-%d %H:%M:%S")
echo "=====================================" | sudo tee -a $LOG_FILE
echo "Inicio de actualización: $DATE" | sudo tee -a $LOG_FILE
sudo apt update 2>&1 | sudo tee -a $LOG_FILE
sudo apt upgrade -y 2>&1 | sudo tee -a $LOG_FILE
if [ $? -eq 0 ]; then
    echo "[$DATE] Actualización EXITOSA" | sudo tee -a $LOG_FILE
else
    echo "[$DATE] ERROR en la actualización" | sudo tee -a $LOG_FILE
fi
echo "Fin del proceso" | sudo tee -a $LOG_FILE
echo "=====================================" | sudo tee -a $LOG_FILE
