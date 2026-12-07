#!/usr/bin/env bash
set -o pipefail

directory=${1:-.}
if [[ ! -d "$directory" ]]; then
    printf 'Каталог не найден: %s\n' "$directory" >&2
    exit 1
fi

count=$(find -- "$directory" -type f -printf '.' | wc -c) || exit 1
printf 'Количество файлов: %d\n' "$count"
