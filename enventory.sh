#!/bin/bash
set -e

report=${1:-inventory.txt}
unknown='нет данных'
exec > "$report"

field() {
    printf '%s: %s\n' "$1" "${2:-$unknown}"
}

sys_value() {
    [[ -r $1 ]] && cat "$1"
}

cpu=$(LC_ALL=C lscpu)
cpu_value() {
    awk -F: -v key="$1" '$1 == key {sub(/^[ \t]+/, "", $2); print $2; exit}' <<< "$cpu"
}

field 'Дата' "$(date '+%F %T %z')"
field 'Пользователь' "$(id -un)"
field 'Хост' "$(hostname)"
field 'Ядро' "$(uname -sr)"
field 'Разрядность' "$(getconf LONG_BIT) бит"
if [[ -r /etc/os-release ]]; then
    . /etc/os-release
fi
field 'ОС' "${PRETTY_NAME:-}"
field 'Модель CPU' "$(cpu_value 'Model name')"
mhz=$(awk -F: '/^cpu MHz[[:space:]]*:/ {sub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)
if [[ -z $mhz ]]; then
    khz=$(sys_value /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq || :)
    if [[ $khz =~ ^[0-9]+$ ]]; then
        mhz=$(awk -v khz="$khz" 'BEGIN {printf "%.3f", khz/1000}')
    fi
fi
field 'Текущая частота CPU, МГц' "$mhz"
field 'Логические CPU' "$(cpu_value 'CPU(s)')"
for cache in L1d L1i L2 L3; do
    field "Кеш $cache" "$(cpu_value "$cache cache")"
done
field 'Физическая память, видимая ядру' "$(awk '/^MemTotal:/ {print $2 " " $3}' /proc/meminfo)"
field 'Материнская плата' "$(sys_value /sys/class/dmi/id/board_name || :)"
field 'Версия BIOS' "$(sys_value /sys/class/dmi/id/bios_version || :)"
field 'Дата BIOS' "$(sys_value /sys/class/dmi/id/bios_date || :)"
printf '\nУстройства PCI\n'
if command -v lspci >/dev/null 2>&1; then
    pci=$(lspci 2>/dev/null) || pci=
    printf '%s\n' "${pci:-$unknown}"
else
    printf '%s\n' 'Для списка PCI требуется пакет pciutils.'
fi
