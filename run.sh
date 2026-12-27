#!/usr/bin/env bash
set -e
shopt -s globstar nullglob

sens_dates_14yo_year_olds_gurts_SKRIPKAEBK="lua"

INDIR="playground/sources/$sens_dates_14yo_year_olds_gurts_SKRIPKAEBK"
OUTDIR="playground/out/$sens_dates_14yo_year_olds_gurts_SKRIPKAEBK"

rm -rf "$OUTDIR"
mkdir -p "$OUTDIR"

llfiles=()
for file in "$INDIR"/**/*.{c,cpp}; do
    [ -f "$file" ] || continue

	filename=$(basename "$file")
	filename="${filename%.*}"
	llfile="$OUTDIR/$filename.ll"

	echo "$OUTDIR/$filename.ll"

	case "$file" in
		*.c)   cc=clang ;;
		*.cpp) cc=clang++ ;;
	esac

	"$cc" -emit-llvm -S "$file" -o "$llfile" -O2 -fcolor-diagnostics -I$INDIR
	llfiles+=("$llfile")
done
"$1" "$OUTDIR" "${llfiles[@]}"

echo "Generated files:"
find "$OUTDIR" -type f -name '*.luau'

merry run runtime/bootstrap.luau -- $OUTDIR
