startSinden() {
    global globalConfig

    if (!globalConfig.Has("Sinden") || !globalConfig["Sinden"].Has("Path")) {
        return
    }

    stopSinden()

    lightgunPath := validateDir(globalConfig["Sinden"]["Path"])
    lightgunEXE := lightgunPath .  "Lightgun.exe"

    if (FileExist(lightgunEXE)) {
        try {
            RunAsAdmin(lightgunEXE,, lightgunPath)
        }
        catch {
            RunAsUser(lightgunEXE,, lightgunPath)
        }

        count := 0
        maxCount := 50
        while (!WinShown("ahk_exe Lightgun.exe") && count < maxCount) {
            Sleep(100)
            count += 1
        }

        count := 0
        maxCount := 300

        while (WinShown("ahk_exe Lightgun.exe") && count < maxCount) {
            startEnabled := false
            stopEnabled := false
            for ctrl in WinGetControls("ahk_exe Lightgun.exe") {
                if (InStr(ctrl, "button")) {
                    buttonText := StrLower(Trim(ControlGetText(ctrl, "ahk_exe Lightgun.exe")))
                    if (buttonText = "start") {
                        startEnabled := ControlGetEnabled(ctrl, "ahk_exe Lightgun.exe")
                    }
                    else if (buttonText = "stop") {
                        stopEnabled := ControlGetEnabled(ctrl, "ahk_exe Lightgun.exe")
                    }
                }
            }

            if (!startEnabled && stopEnabled) {
                break
            }

            Sleep(100)
            count += 1
        }

        if (WinShown("ahk_exe Lightgun.exe")) {
            Sleep(1000)
            setCursorInvisible()

            Send("{Alt down}")
            Sleep(75)
            Send("b")
            Sleep(75)
            Send("{Alt up}")
        }
    }
}

stopSinden() {
    setCursorVisible()

    count := 0
    maxCount := 5
    while (ProcessExist("Lightgun.exe") && count < maxCount) {
        WinClose("ahk_exe Lightgun.exe")

        Sleep(3000)
        count += 1
    }

    if (count >= maxCount) {
        Sleep(1000)

        if (ProcessExist("Lightgun.exe")) {
            ProcessClose("Lightgun.exe")
        }
    }
}