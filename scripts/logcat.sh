#!/usr/bin/env bash
# Pakai: ./scripts/logcat.sh <TAG> <package>
# Rekam logcat terfilter (tag app, crash, ANR) ke logs/. Ctrl+C untuk berhenti.
set -euo pipefail
TAG="${1:?tag app}"; PKG="${2:?package}"
mkdir -p logs
OUT="logs/$(date +%Y%m%d-%H%M%S)-${TAG}.txt"
adb logcat -c
PID="$(adb shell pidof -s "$PKG" || true)"
echo "Merekam ke $OUT (pid app: ${PID:-belum jalan}). Ctrl+C untuk stop."
{
  echo "# device: $(adb shell getprop ro.product.manufacturer) $(adb shell getprop ro.product.model)"
  echo "# android: $(adb shell getprop ro.build.version.release) (sdk $(adb shell getprop ro.build.version.sdk))"
  echo "# app: $(adb shell dumpsys package "$PKG" | grep -m1 versionName || true)"
} > "$OUT"
adb logcat -v threadtime "${TAG}:V" AndroidRuntime:E ActivityManager:W DEBUG:E "*:S" | tee -a "$OUT"
