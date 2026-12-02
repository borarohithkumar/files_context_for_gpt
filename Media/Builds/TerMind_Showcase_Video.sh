#!/usr/bin/env bash
set -Eeuo pipefail

# Source files (keep these beside this script, or update the paths below)
SRC_V1="1_recording_2026-10-22_22-11-59.mp4"
SRC_V2="2_recording_2026-10-22_22-33-26.mp4"
SRC_V3="3_recording_2026-10-22_22-37-14.mp4"
OUTPUT_FILE="TerMind_Showcase_Video.mp4"

# Fail early if a source video is missing.
for f in "$SRC_V1" "$SRC_V2" "$SRC_V3"; do
    if [[ ! -f "$f" ]]; then
        echo "Error: Required input '$f' not found in current directory." >&2
        exit 1
    fi
done

command -v ffmpeg >/dev/null 2>&1 || { echo "Error: ffmpeg is not installed." >&2; exit 1; }

TEMP_DIR=$(mktemp -d -t termind_cut_XXXXXX)
trap 'rm -rf "$TEMP_DIR"' EXIT

render_segment() {
    local src="$1"
    local start="$2"
    local end="$3"
    local pts="$4"
    local dest="$5"

    echo "Rendering $(basename "$src") [$start–$end] -> $(basename "$dest")"
    ffmpeg -nostdin -y \
        -ss "$start" -to "$end" \
        -i "$src" \
        -filter:v "setpts=${pts},fps=60,format=yuv420p" \
        -an \
        -c:v libx264 -crf 18 -preset fast \
        "$dest" >/dev/null
}

echo "--> [1/3] Rendering CLI interaction (Video 1)..."
render_segment "$SRC_V1" "00:00:00.000" "00:00:01.500" "1.0*PTS"    "$TEMP_DIR/seg_01.mp4"
render_segment "$SRC_V1" "00:00:01.500" "00:00:09.500" "0.25*PTS"   "$TEMP_DIR/seg_02.mp4"
render_segment "$SRC_V1" "00:00:09.500" "00:00:13.500" "1.0*PTS"    "$TEMP_DIR/seg_03.mp4"
render_segment "$SRC_V1" "00:00:13.500" "00:00:31.000" "0.1667*PTS" "$TEMP_DIR/seg_04.mp4"
render_segment "$SRC_V1" "00:00:31.000" "00:00:35.000" "1.0*PTS"    "$TEMP_DIR/seg_05.mp4"
render_segment "$SRC_V1" "00:00:35.000" "00:00:46.000" "0.25*PTS"   "$TEMP_DIR/seg_06.mp4"
render_segment "$SRC_V1" "00:00:46.000" "00:00:52.500" "0.6667*PTS" "$TEMP_DIR/seg_07.mp4"

echo "--> [2/3] Rendering cloud API and EC2 Docker (Video 2)..."
render_segment "$SRC_V2" "00:00:00.000" "00:00:01.000"   "0.3333*PTS" "$TEMP_DIR/seg_08.mp4"
render_segment "$SRC_V2" "00:00:01.000" "00:01:22.650" "0.1*PTS"    "$TEMP_DIR/seg_09.mp4"
render_segment "$SRC_V2" "00:01:22.000" "00:01:24.100" "1.0*PTS"    "$TEMP_DIR/seg_10.mp4"
render_segment "$SRC_V2" "00:01:27.200" "00:01:47.000" "0.125*PTS"  "$TEMP_DIR/seg_11.mp4"
render_segment "$SRC_V2" "00:01:47.500" "00:01:49.000" "1.0*PTS"    "$TEMP_DIR/seg_12.mp4"

echo "--> [3/3] Rendering Terraform walkthrough (Video 3)..."
render_segment "$SRC_V3" "00:00:00.000" "00:00:19.000" "0.1667*PTS" "$TEMP_DIR/seg_13.mp4"

# FIX: the original 18–38s segment showed an empty terminal near 39s of the final video.
# The montage reaches source time ~22s at the first clearly readable Terraform frame.
# Start at 22s to cut the blank opening, retaining the readable 22–38s code walkthrough.
render_segment "$SRC_V3" "00:00:22.200" "00:00:38.000" "0.4*PTS" "$TEMP_DIR/seg_14.mp4"
render_segment "$SRC_V3" "00:00:38.000" "00:00:41.000" "1.0*PTS" "$TEMP_DIR/seg_15.mp4"

echo "--> Rendering 2-second closing title card..."
if command -v fc-match >/dev/null 2>&1; then
    FONT_FILE=$(fc-match -f '%{file}' 'DejaVu Sans' | head -n 1)
else
    FONT_FILE="/usr/share/fonts/TTF/DejaVuSans.ttf"
fi
if [[ -z "${FONT_FILE:-}" || ! -f "$FONT_FILE" ]]; then
    echo "Error: Could not locate DejaVu Sans. Install a font (e.g. ttf-dejavu) and fontconfig, then rerun." >&2
    exit 1
fi

OUTRO_FILTER="drawbox=x=230:y=385:w=8:h=430:color=0x38BDF8:t=fill,drawtext=fontfile=${FONT_FILE}:text='BUILDERS LOG 01':fontcolor=0x7DD3FC:fontsize=26:x=280:y=410,drawtext=fontfile=${FONT_FILE}:text='TerMind':fontcolor=white:fontsize=100:x=275:y=465,drawtext=fontfile=${FONT_FILE}:text='Natural Language to Linux Commands':fontcolor=0xCBD5E1:fontsize=42:x=280:y=600,drawtext=fontfile=${FONT_FILE}:text='LINUX  |  CLOUD  |  DEVOPS':fontcolor=0x7DD3FC:fontsize=30:x=280:y=690,drawtext=fontfile=${FONT_FILE}:text='github.com/borarohithkumar/TerMind-CLI':fontcolor=0x94A3B8:fontsize=24:x=280:y=775,format=yuv420p"

ffmpeg -nostdin -y \
    -f lavfi -i "color=c=0x0B1020:s=1920x1280:r=60:d=2" \
    -vf "$OUTRO_FILTER" \
    -frames:v 120 -an \
    -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p \
    "$TEMP_DIR/seg_16.mp4" >/dev/null

CONCAT_MANIFEST="$TEMP_DIR/concat_list.txt"
for idx in $(seq -w 1 16); do
    printf "file '%s/seg_%s.mp4'\n" "$TEMP_DIR" "$idx" >> "$CONCAT_MANIFEST"
done

echo "--> Stitching 16 clips into $OUTPUT_FILE..."
ffmpeg -nostdin -y \
    -f concat -safe 0 \
    -i "$CONCAT_MANIFEST" \
    -c copy \
    -movflags +faststart \
    "$OUTPUT_FILE" >/dev/null

echo "=========================================================="
echo " Showcase video generated: $OUTPUT_FILE"
echo " The blank opening of the Terraform segment is cut."
echo " A 2-second title card has been added at the end."
echo " Original output remains untouched (different filename)."
echo "=========================================================="
