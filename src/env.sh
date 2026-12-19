# === dev ===
# FOLDER="."
# EXPORT_FOLDER="."
# === end ===

FOLDER="/mnt/onboard/.adds/nickel-hs"
LOG_DIR="${FOLDER}/logs"
LOG_FILE="${LOG_DIR}/notes.log"
EXPORT_FOLDER="/mnt/onboard/note"
EXPORT_NAME="$EXPORT_FOLDER/notes.md"
TXT="$EXPORT_FOLDER/筆記.txt"

SQLITE="${FOLDER}/sqlite3"
MY_DB="${FOLDER}/HsKobo.sqlite"

export LD_LIBRARY_PATH="${FOLDER}/lib:${LD_LIBRARY_PATH:-}"
FBINK_NOTIFY="${FOLDER}/bin/fbink-notify"
FBINK_LIBRARY="${FOLDER}/lib/libfbink.so.0"

logNote() {
    mkdir -p "$LOG_DIR"
    printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*" >> "$LOG_FILE"
}

logFailure() {
    status=$?
    if [ "$status" -ne 0 ]; then
        logNote "ERROR ${LOG_ACTION:-kobo-notes} exit=$status"
    fi
}

showStatus() {
    if [ -x "$FBINK_NOTIFY" ]; then
        "$FBINK_NOTIFY" "$FBINK_LIBRARY" "$1" 2>/dev/null || true
    fi
}
