# Практическая работа № 2

Для Debian понадобятся пакеты:

```bash
sudo apt install bc nano vim-tiny links pciutils kmod util-linux
```

Для настройки интерактивной оболочки добавьте в `~/.bashrc` строки из `bashrc.lab` и откройте новый Bash. Алиас вызывается командой `greet`.

| Файл | Пример запуска |
| --- | --- |
| `script221` | `./script221 "a b" "a b"` |
| `script222` | `./script222 -15 8 7` |
| `script223` | `printf 'один\nдва\nq\n' \| ./script223` |
| `script224` | `printf '1\n-3\n8\n' \| ./script224` |
| `script225` | `./script225` |
| `script226` | `./script226 README.md h 3` |
| `script23` | `./script23` |
| `enventory.sh` | `./enventory.sh inventory.txt` |

`inventory.txt` получен в Debian 13 под Docker. Ядро и оборудование в этом отчёте видны из Linux-окружения Docker.

`modprobe.d/disable-snd.conf` — конфигурация для гостевой Debian. Список модулей звуковой карты зависит от оборудования. Перед установкой файла в `/etc/modprobe.d/` проверьте цепочку зависимостей по `lsmod`. Если модули загружаются из initramfs, после изменения конфигурации на гостевой Debian потребуется `sudo update-initramfs -u`.
