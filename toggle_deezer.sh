#!/bin/bash

WID=$(xdotool search --name "Deezer — Mozilla Firefox" | head -1)
ACTIVE_WID=$(xdotool getactivewindow)

case "$1" in
    "kill")
        [ -n "$WID" ] && kill -9 $(xdotool getwindowpid $WID)
        ;;
    "pause")
        # Simule l'appui physique global (fn + F7)
        xdotool key XF86AudioPlay
        ;;
    "next")
        # Simule l'appui physique global (fn + F8)
        xdotool key XF86AudioNext
        ;;
    "prev")
        # Simule l'appui physique global (fn + F6)
        xdotool key XF86AudioPrev
        ;;
    *)
        if [ -n "$WID" ]; then
            if [ "$WID" == "$ACTIVE_WID" ]; then
                xdotool windowminimize $WID
            else
                xdotool windowactivate $WID
            fi
        else
            # --- Anti-double lancement ---
            # On vérifie si un lancement est déjà en cours (depuis moins de 10s)
            LOCKFILE="/tmp/deezer_launching.lock"
            if [ -f "$LOCKFILE" ]; then
                exit 0 # On ne fait rien, Deezer arrive...
            fi

            # On crée le verrou
            touch "$LOCKFILE"

            # On lance Deezer
            /usr/bin/firefoxpwa site launch 01KKEY544BX2NY9W6K43WBV26N &

            # On attend que la fenêtre apparaisse (max 15 secondes)
            # ou on supprime le verrou après 10 secondes de sécurité
            (sleep 10 && rm -f "$LOCKFILE") &
        fi
        ;;
esac