#Requires AutoHotkey v2.0
#SingleInstance Force

configFile := A_ScriptDir "\config.ini"
soundsDir := A_ScriptDir "\sounds"

player := ComObject("WMPlayer.OCX")
isPlaying := false

if !FileExist(configFile) {
    MsgBox("Missing config file:`n" configFile)
    ExitApp
}

if !DirExist(soundsDir) {
    MsgBox("Missing sounds folder:`n" soundsDir)
    ExitApp
}

LoadHotkeys()

exitHotkey := IniRead(configFile, "Settings", "ExitHotkey", "^!q")
Hotkey(exitHotkey, (*) => ExitApp())

LoadHotkeys() {
    global configFile

    hotkeySection := IniRead(configFile, "Hotkeys", , "")

    if hotkeySection = "" {
        MsgBox("No hotkeys found in config.ini")
        ExitApp
    }

    Loop Parse hotkeySection, "`n", "`r" {
        line := Trim(A_LoopField)

        if line = "" || SubStr(line, 1, 1) = ";" {
            continue
        }

        parts := StrSplit(line, "=")

        if parts.Length < 2 {
            continue
        }

        hotkeyName := Trim(parts[1])
        value := Trim(parts[2])

        soundParts := StrSplit(value, "|")
        fileName := Trim(soundParts[1])
        startAtSeconds := soundParts.Length >= 2 ? Number(Trim(soundParts[2])) : 0

        RegisterSoundHotkey(hotkeyName, fileName, startAtSeconds)
    }
}

RegisterSoundHotkey(hotkeyName, fileName, startAtSeconds) {
    global soundsDir

    audioFile := soundsDir "\" fileName

    Hotkey(hotkeyName, PlayOrStop.Bind(audioFile, startAtSeconds))
}

PlayOrStop(audioFile, startAtSeconds, *) {
    global player, isPlaying

    if !FileExist(audioFile) {
        MsgBox("Audio file not found:`n" audioFile)
        return
    }

    if isPlaying {
        player.controls.stop()
        player.controls.currentPosition := 0
        isPlaying := false
        return
    }

    player.URL := audioFile
    player.controls.stop()
    player.controls.currentPosition := startAtSeconds
    player.controls.play()
    isPlaying := true
}