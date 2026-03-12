#!/usr/bin/env -u LD_LIBRARY_PATH bash

DIR="$HOME/.local/share/deezer-pwa"
S="$DIR/toggle_deezer.sh"
ICON="$DIR/deezer_icon.png"

/usr/bin/yad --notification \
    --image="$ICON" \
    --text="Contrôle Deezer" \
    --command="$S" \
    --menu="Lancer / Afficher!$S!gtk-execute|---!|Lecture / Pause!$S pause!media-playback-pause|Suivante!$S next!media-skip-forward|Précédente!$S prev!media-skip-backward|---!|Stopper Deezer!$S kill!gtk-stop|Quitter le Tray!quit!gtk-quit" &
