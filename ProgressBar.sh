#!/usr/bin/env bash
# ============================================================
# 🎨 progress-bar.sh — Colorful Progress Bar with Percent
# ============================================================

# Colors
RED="\033[0;31m"
LIGHT_YELLOW="\033[1;33m"
YELLOW="\033[0;33m"
LIGHT_GREEN="\033[1;32m"
GREEN="\033[0;32m"
RESET="\033[0m"

# ============================================================
# Function: get_color_by_percent
# ------------------------------------------------------------
# Returns color based on progress percentage
# ============================================================
get_color_by_percent() {
  local percent=$1
  if (( percent <= 25 )); then
    echo -ne "$RED"
  elif (( percent <= 50 )); then
    echo -ne "$LIGHT_YELLOW"
  elif (( percent <= 75 )); then
    echo -ne "$YELLOW"
  elif (( percent <= 90 )); then
    echo -ne "$LIGHT_GREEN"
  else
    echo -ne "$GREEN"
  fi
}

# ============================================================
# Function: progress_bar
# ------------------------------------------------------------
# Displays an updating progress bar with percentage and color
# ============================================================
progress_bar() {
  local total=100
  local width=40

  for ((i = 0; i <= total; i+=1)); do
    local percent=$i
    local filled=$(( i * width / total ))
    local empty=$(( width - filled ))

    # Select color based on progress
    local color=$(get_color_by_percent "$percent")

    # Build bar sections
    local bar=$(printf "%0.s|" $(seq 1 $filled))
    local space=$(printf "%0.s " $(seq 1 $empty))

    # Print bar and percent (overwrite same line)
    printf "\r${color}[%-*s] %3d%%${RESET}" "$width" "$bar$space" "$percent"
    sleep 0.2
  done

  echo   # newline at the end
}

# ============================================================
# 🧪 Example usage
# ============================================================
echo "Starting process..."
progress_bar
echo "✅ Done!"
