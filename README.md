## Configuration

The app is configured through the `config.ini` file.

You do **not** need to edit the source code to change sounds or shortcuts.

---

## Example `config.ini`

```ini
[Settings]
ExitHotkey=^!q

[Hotkeys]
!z=audio_one.mp3|0
!e=audio_one.mp3|10
!r=audio_two.mp3|0
!t=audio_three.mp3|0
!y=audio_four.mp3|0
```

---

## How the config works

Each line in the `[Hotkeys]` section uses this format:

```ini
shortcut=audio_file|start_time
```

Example:

```ini
!e=audio_one.mp3|10
```

This means:

```text
Alt + E plays audio_one.mp3 starting at 10 seconds.
```

The audio file must be inside the `sounds/` folder:

```text
SoundHotkey/
├── SoundHotkey.ahk
├── config.ini
└── sounds/
    └── audio_one.mp3
```

---

## Shortcut syntax

The shortcut syntax uses AutoHotkey symbols:

```text
! = Alt
^ = Ctrl
# = Windows key
+ = Shift
```

Examples:

```text
!z   = Alt + Z
!e   = Alt + E
^!q  = Ctrl + Alt + Q
#r   = Windows + R
+F1  = Shift + F1
```

---

## Start time

The number after `|` is the start time in seconds.

```ini
!z=audio_one.mp3|0
```

Starts from the beginning.

```ini
!e=audio_one.mp3|10
```

Starts at 10 seconds.

```ini
!r=audio_two.mp3|2.5
```

Starts at 2.5 seconds.

---

## Exit shortcut

The `[Settings]` section controls the shortcut used to close the app:

```ini
[Settings]
ExitHotkey=^!q
```

This means:

```text
Ctrl + Alt + Q closes the app.
```

You can change it if needed:

```ini
ExitHotkey=^!x
```

This would make the close shortcut:

```text
Ctrl + Alt + X
```

---

## Adding a new sound

1. Put the audio file inside the `sounds/` folder.
2. Add a new line in `config.ini`.

Example:

```ini
!a=my_new_sound.mp3|0
```

This means:

```text
Alt + A plays my_new_sound.mp3 from the beginning.
```

---

## Changing an existing shortcut

Change the shortcut on the left side of the `=`.

Before:

```ini
!z=audio_one.mp3|0
```

After:

```ini
!a=audio_one.mp3|0
```

Now the sound uses:

```text
Alt + A
```

instead of:

```text
Alt + Z
```

---

## Changing the audio file

Change the filename on the right side of the `=`.

Before:

```ini
!z=audio_one.mp3|0
```

After:

```ini
!z=funny_sound.mp3|0
```

Make sure `funny_sound.mp3` is inside the `sounds/` folder.

---

## Important notes

After editing `config.ini`, close and reopen the app for the changes to apply.

Do not remove these section names:

```ini
[Settings]
[Hotkeys]
```

Avoid using important Windows shortcuts such as:

```text
Win + E
Win + R
Alt + Tab
Ctrl + Alt + Delete
```