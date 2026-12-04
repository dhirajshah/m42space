#!/usr/bin/env bash
# Downloads the site's images from the live WordPress site into assets/img/.
# Run once from this folder:  bash get-images.sh
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p assets/img
BASE="https://m42space.com/wp-content/uploads"
FILES=(
  2024/07/M42_Wordmark_White.png
  2024/07/m42-white.png
  2024/04/hero2.jpg
  2025/11/nasa-hubble.jpg
  2025/11/M42_Final.jpg
  2024/07/eugene_lardizabal_bw_m42.jpg
  2025/10/eugene.jpg
  2024/07/heather_seely_bw_m42.jpg
  2025/11/1751578023212.jpeg
  2025/11/1573581442516.jpeg
  2025/11/1549729684859.jpeg
  2025/12/aerotec-logo.png
  2025/12/nda-logo.png
)
for f in "${FILES[@]}"; do
  name="$(basename "$f")"
  echo "→ $name"
  curl -fsSL "$BASE/$f" -o "assets/img/$name"
done
echo "Done. $(ls assets/img | wc -l | tr -d ' ') files in assets/img/"
