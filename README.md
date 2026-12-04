# CH341A Arduino Programmer Installer

Добавляет **CH341A** в список программаторов Arduino IDE 2.x.  
Работает с официальным ядром Arduino AVR и популярными сторонними ядрами (MicroCore, MiniCore, TinyCore и т.д.).

> ⚠️ **Не подходит для AT90S2313** и других древних AVR — CH341A их не поддерживает.

---

## Требования

- Windows.
- Arduino IDE 2.x.
- Драйвер **CH341PAR** от WCH.
- Драйвер **WinUSB**, установленный через [Zadig](https://zadig.akeo.ie/).

---

## Установка драйвера

1. Установите официальный драйвер **CH341PAR** от WCH:  
   [https://wch-ic.com/downloads/CH341PAR_ZIP.html](https://wch-ic.com/downloads/CH341PAR_ZIP.html)
2. Запустите **Zadig**.
3. **Options → List All Devices**.
4. Найдите **USB-EPP/I2C... CH341A**.
5. Выберите **WinUSB**.
6. Нажмите **Replace Driver**.

---

## Использование

1. Запустите `ch341a.bat` (от имени администратора).
2. Перезапустите Arduino IDE.
3. В **Tools → Programmers** выберите **CH341A**.

> Если IDE была открыта во время запуска скрипта — закройте и откройте заново.

---

## avrdude и avrdudess

Стандартный **avrdude** (MSVC-сборка) **не поддерживает CH341A**. Нужна сборка с меткой **mingw**.

- В **avrdudess** лежит MSVC-сборка, поэтому «из коробки» CH341A не заработает.
- Замените файлы avrdude в папке avrdudess на mingw-сборку **той же версии** (была 8.1 — ставьте 8.1 mingw).

---

## Ограничения

- **AT90S2313 не поддерживается** CH341A (как и другие древние AVR).
- Скрипт рассчитан на структуру `...\hardware\avr\<ядро>\programmers.txt`.
- Скрипт не трогает `boards.txt` и `platform.txt` — только `programmers.txt`.