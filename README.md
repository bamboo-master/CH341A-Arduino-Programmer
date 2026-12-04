# CH341A Arduino Programmer Installer

Скрипт для добавления **CH341A** в список программаторов Arduino IDE 2.x.  
Работает с официальным ядром Arduino AVR и популярными сторонними ядрами (MicroCore, MiniCore, TinyCore и т.д.).

> ⚠️ **Не подходит для AT90S2313** и других древних AVR — CH341A их не поддерживает.

---

## Что делает

Скрипт `ch341a.bat` ищет в `%USERPROFILE%\AppData\Local\Arduino15\packages` папки вида `...\hardware\avr\<ядро>` (где лежит `programmers.txt`) и добавляет в каждый `programmers.txt` блок:

```ini
ch341prog.name=CH341A
ch341prog.communication=usb
ch341prog.protocol=ch341a
ch341prog.program.protocol=ch341a
ch341prog.program.tool=avrdude
ch341prog.program.tool.default=avrdude
ch341prog.program.extra_params=-Pusb