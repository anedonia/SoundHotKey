# Building Sound HotKey

This guide explains how to build the app and create the installer.

## Project structure

The project should look like this:

```text
SoundHotKey/
├── BUILD.md
├── README.md
├── installer.iss
├── speaker_icon.ico
├── Output/
└── src/
    ├── SoundHotKey.ahk
    ├── config.ini
    └── sounds/
        ├── audio_one.mp3
        ├── audio_two.mp3
        ├── audio_three.mp3
        └── audio_four.mp3
```

The app expects `config.ini` and the `sounds/` folder to be next to the executable after installation.

---

## 1. Install the tools

Install:

```text
AutoHotkey v2
Inno Setup
```

AutoHotkey is used to compile the script into an `.exe`.

Inno Setup is used to create the installer.

---

## 2. Compile the AutoHotkey script

Open **Ahk2Exe**.

Use:

```text
Source:
src\SoundHotKey.ahk

Destination:
src\SoundHotKey.exe

Base file:
C:\Program Files\AutoHotkey\v2\AutoHotkey64.exe
```

Click:

```text
Convert
```

After this, you should have:

```text
src\SoundHotKey.exe
```

---

## 3. Build the installer

Open:

```text
installer.iss
```

with **Inno Setup Compiler**.

Click:

```text
Build → Compile
```

or press:

```text
Ctrl + F9
```

The installer will be created here:

```text
Output\SoundHotKeyInstaller.exe
```

---

## 4. Test the installer

Run:

```text
Output\SoundHotKeyInstaller.exe
```

Check that:

```text
- The app installs correctly
- A desktop shortcut is created
- The app starts after installation
- The hotkeys work
- The app starts again after restarting Windows
```

---

## 5. Share the app

Share only:

```text
Output\SoundHotKeyInstaller.exe
```

The user does **not** need to install AutoHotkey.

---

## Notes

Windows may show a SmartScreen warning because the installer is homemade and unsigned.

The user can click:

```text
More info → Run anyway
```

only if they trust the source.