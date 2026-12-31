#!/usr/bin/env bash
# Lancé dans l'émulateur par test-installation.yml
set -euo pipefail
P=com.kapdatalabs.kamo
demarre(){ adb shell am start -W -n $P/.MainActivity; sleep 5; adb shell pidof $P; adb shell dumpsys package $P | grep versionName; }
# Attendre que le gestionnaire d'applications réponde vraiment
timeout 180 bash -c 'until adb shell pm path android 2>/dev/null | grep -q package:; do sleep 2; done'
sleep 10
echo "--- Installation neuve"
time timeout 120 adb install /tmp/apk/nouveau.apk
demarre
adb uninstall $P
echo "--- Mise à jour par-dessus la version précédente"
timeout 120 adb install /tmp/apk/precedent.apk
demarre
time timeout 120 adb install -r /tmp/apk/nouveau.apk
demarre
