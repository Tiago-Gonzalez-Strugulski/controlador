#!/bin/bash
########################################################
#                                                      #
#   Menu de gerenciamento do controlador perifericos   #
#                                                      #
########################################################

export DISPLAY=:0.0

estacao=${HOSTNAME}
#cps=`sudo /opt/local/controlador-perifericos/bin/controlador-perifericos.service status`

gerenciador=`kdialog  --title "Gerenciador Controlador de Perifericos " --menu "${estacao}<br> selecione uma opcao " \
1 " Reiniciar Controlador" \
2 " Iniciar Controlador" \
3 " Parar Controlador" \
4 " Status Controlador"`

case $gerenciador in

1) kdialog --msgbox "Controlador Reiniciado"

sudo service controlador-perifericos stop
sudo service controlador-perifericos start

;;

2) kdialog --msgbox "Controlador Inicializado"

sudo service controlador-perifericos start

;;

3) kdialog --msgbox "Controlador Parado"


sudo service controlador-perifericos stop

;;

4)
cps=`sudo service controlador-perifericos status`
kdialog --msgbox "Status do controlador ${cps}"
;;

esac