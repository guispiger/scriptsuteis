#!/bin/bash
#Desabilitar mouse touchpad no linux quando usa wayland que nao permite uso do comando xinput
status=$(gsettings get org.gnome.desktop.peripherals.touchpad send-events) 

if [ "$status" == "'enabled'" ];then 
  gsettings set org.gnome.desktop.peripherals.touchpad send-events 'disabled'
  notify-send -i emblem-nowrite "Touchpad" "Disabled"
else
  gsettings set org.gnome.desktop.peripherals.touchpad send-events 'enabled'
  notify-send -i emblem-nowrite "Touchpad" "Enabled"
fi
