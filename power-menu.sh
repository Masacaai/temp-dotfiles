#!/usr/bin/env bash
    chosen=$(echo -e "Lock\nLogout\nSuspend\nReboot\nShutdown" | wofi --dmenu --prompt "Power Menu" --hide-search --width 150 --height 170)
    case $chosen in
      Lock) hyprlock ;;
      Logout) hyprctl dispatch exit ;;
      Suspend) systemctl suspend ;;
      Reboot) systemctl reboot ;;
      Shutdown) systemctl poweroff ;;
    esac
