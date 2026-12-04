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

После этого в Tools → Programmers появляется CH341A.
Требования

    Windows (скрипт использует cmd/batch).

    Arduino IDE 2.x (проверено на 2.x.x).

    Установленный драйвер CH341PAR от WCH.

    Драйвер WinUSB, установленный через Zadig.

Установка драйвера

    Установите официальный драйвер CH341PAR от WCH:
    https://wch-ic.com/downloads/CH341PAR_ZIP.html
    Это не обязательно для работы, но нужно, чтобы в системе зафиксировалось правильное имя драйвера.

    Запустите Zadig.

    В меню Options → List All Devices.

    Найдите в списке USB-EPP/I2C... CH341A.

    В поле драйвера выберите WinUSB.

    Нажмите Replace Driver.

После этого CH341A будет доступен avrdude как USB-устройство.
Использование

    Скопируйте ch341a.bat в любую папку.

    Запустите от имени администратора (или обычным запуском — зависит от прав на папку Arduino15).

    Скрипт найдёт все programmers.txt в ...\hardware\avr\ и добавит блок CH341A.

    Перезапустите Arduino IDE.

    В Tools → Programmers выберите CH341A.

    Если скрипт запускался, когда Arduino IDE была открыта, закройте и откройте IDE заново — иначе изменения не подхватятся.

avrdude и avrdudess

Стандартный avrdude (MSVC-сборка) не поддерживает CH341A. Нужна сборка с меткой mingw.

    В avrdudess лежит обычная MSVC-сборка avrdude, поэтому «из коробки» CH341A не заработает.

    Нужно заменить файлы avrdude в папке avrdudess на mingw-сборку той же версии (если была 8.1 — ставьте 8.1 mingw).

Файлов два: avrdude.exe и avrdude.conf (или avrdude.conf + avrdude.exe — зависит от сборки).
Ограничения

    AT90S2313 не поддерживается CH341A (как и другие древние AVR).

    Скрипт рассчитан на структуру ...\hardware\avr\<ядро>\programmers.txt. Если ядро лежит иначе — скрипт его не найдёт.

    Скрипт не трогает boards.txt и platform.txt — только programmers.txt.