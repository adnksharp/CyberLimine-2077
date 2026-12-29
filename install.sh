#!/bin/sh
set -eu

THEME_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
LANG_CODE=$(printf '%.2s' "${LANG:-en}")
SYS_LANG="${THEME_DIR}/lang/${LANG_CODE}.sh"

. "${THEME_DIR}/scripts/outs.sh"

if [ -f "$SYS_LANG" ]; then
	. "$SYS_LANG"
else
	. "${THEME_DIR}/lang/en.sh"
fi

printf "$OUT_TITLE"

TARGET_DIR=""
BG_FILE="${THEME_DIR}/background.png"

while [ $# -gt 0 ]; do
	case "$1" in
		-h|--help)
			printf "$LNG_HELP"
			exit 0
			;;
		-d|--dir)
			[ -n "${2:-}" ] || { printf "$LNG_ERR_DIR"; exit 1; }
			TARGET_DIR="$2"
			shift 2
			;;
		--dir=*)
			TARGET_DIR="${1#*=}"
			[ -n "$TARGET_DIR" ] || { printf "$LNG_ERR_DIR"; exit 1; }
			shift
			;;
		-b|--background)
			[ -n "${2:-}" ] || { printf "$LNG_ERR_BG"; exit 1; }
			BG_FILE="$2"
			shift 2
			;;
		--background=*)
			BG_FILE="${1#*=}"
			[ -n "$BG_FILE" ] || { printf "$LNG_ERR_BG"; exit 1; }
			shift
			;;
		--)
			shift
			break
			;;
		*)
			printf "$LNG_HELP"
			exit 1
			;;
	esac
done

printf "$LNG_BG_CHECK"
if [ ! -f "$BG_FILE" ] || [ ! -f "${THEME_DIR}/Terminus.bin" ]; then
	printf "$LNG_ERR_BG"
	exit 1
fi
printf "$LNG_BG_OK"

CONF_PATH=""
if [ -n "$TARGET_DIR" ]; then
	for candidate in \
		"${TARGET_DIR%/}/limine.conf" \
		"${TARGET_DIR%/}/limine/limine.conf" \
		"${TARGET_DIR%/}/EFI/limine/limine.conf" \
		"${TARGET_DIR%/}/EFI/BOOT/limine.conf"
	do
		if [ -f "$candidate" ]; then
			CONF_PATH="$candidate"
			break
		fi
	done
else
	for candidate in \
		/boot/limine.conf \
		/boot/limine/limine.conf \
		/boot/EFI/limine/limine.conf \
		/boot/EFI/BOOT/limine.conf \
		/boot/efi/EFI/limine/limine.conf \
		/boot/efi/EFI/BOOT/limine.conf \
		/efi/limine/limine.conf
	do
		if [ -f "$candidate" ]; then
			CONF_PATH="$candidate"
			break
		fi
	done
fi

printf "$LNG_DIR_CHECK"
if [ -z "$CONF_PATH" ] || [ ! -f "$CONF_PATH" ]; then
	printf "$LNG_NO_LIMINE"
	exit 1
fi
printf "$LNG_DIR_OK"

CONF_DIR="$(dirname -- "$CONF_PATH")"
printf "$LNG_ROOT_CHECK"
if [ "$(id -u)" -ne 0 ] && [ ! -w "$CONF_PATH" ]; then
	printf "$LNG_ROOT_FAIL"
	exit 1
fi
printf "$LNG_ROOT_OK"

case "$CONF_DIR" in
	*/EFI/limine|*/EFI/BOOT) ESP_ROOT="${CONF_DIR%/EFI/*}" ;;
	*/limine) ESP_ROOT="${CONF_DIR%/limine}" ;;
	*) ESP_ROOT="$CONF_DIR" ;;
esac
ASSET_DIR="${ESP_ROOT}/limine"

BG_EXT="${BG_FILE##*.}"
case "$BG_EXT" in
	png|PNG|jpg|JPG|jpeg|JPEG|bmp|BMP) ;;
	*) BG_EXT="png" ;;
esac
BG_NAME="background.${BG_EXT}"

printf "$LNG_CP_CHECK"
if ! mkdir -p "$ASSET_DIR" || \
   ! cp -f "$BG_FILE" "${ASSET_DIR}/${BG_NAME}" || \
   ! cp -f "${THEME_DIR}/Terminus.bin" "${ASSET_DIR}/Terminus.bin"; then
	printf "$LNG_CP_FAIL"
	exit 1
fi
printf "$LNG_CP_OK"

printf "$LNG_EDIT_CHECK"
TMP_OUT="$(mktemp)"
trap 'rm -f "$TMP_OUT"' EXIT

grep -Ev '^(timeout|default_entry|verbose)[[:space:]:]' "${THEME_DIR}/limine.conf" | \
	sed -E "s|^wallpaper:.*|wallpaper: boot():/limine/${BG_NAME}|" > "$TMP_OUT"
printf '\n' >> "$TMP_OUT"

awk '
	BEGIN { in_entries = 0 }
	/^#?[[:space:]]*\// { in_entries = 1 }
	in_entries { print; next }
	/^(timeout|default_entry|verbose|remember_last_entry|quiet|hash_mismatch_panic|kaslr|randomise_hhdm_base)[[:space:]:]/ { print }
' "$CONF_PATH" >> "$TMP_OUT"

cp -f "$CONF_PATH" "${CONF_PATH}.bak"
cp -f "$TMP_OUT" "$CONF_PATH"
printf "$LNG_EDIT_OK"

printf "$LNG_FINISH"

