class BigBoxProgram extends Program {
    _restoreVolume := 100
    _storedVolume := false
    _unfocusTime := 0
    _lastCheckedVolumeTime := 0
    _lastDetectedLaunchTime := 0

    _exists(args*) {
        global globalConfig
        global globalRunning
        global globalStatus
        global globalGuis

        forceActivate := globalConfig["General"].Has("ForceActivateWindow") && globalConfig["General"]["ForceActivateWindow"]

        retVal := super._exists(args*)
        hwnd := this._currHWND

        ; check and disable bigbox audio if bigbox in background
        if (retVal && hwnd && globalRunning.Has(this.id) && !globalStatus["suspendScript"] && !globalStatus["desktopmode"] && WinShown(hwnd)) {            
            currActive := WinActive(hwnd)
            if (forceActivate && currActive && globalStatus["currProgram"]["id"] != this.id) {
                startLoop := A_TickCount
                while ((A_TickCount - startLoop) < 100) {
                    activateLoadScreen()
                }
            }

            if (currActive || (globalStatus["currProgram"]["id"] = this.id && globalGuis.Has("pause"))) {
                this._unfocusTime := 0
                if (this._storedVolume && currActive) {
                    this.setVolume(this._restoreVolume)
                    this._storedVolume := false
                }
            }
            else {
                if (this._unfocusTime = 0) {
                    this._unfocusTime := A_TickCount
                }
                
                if (((A_TickCount - this._unfocusTime) < 30000 && ((A_TickCount - this._lastCheckedVolumeTime) > 500))) {
                    if (!this._storedVolume) {
                        this._restoreVolume := this.volume
                        this._storedVolume := true
                    }
                    
                    ; bigbox actually just ignores setting its volume sometimes, so just keep doing it
                    this.setVolume(0)
                }
            }
            
            this._lastCheckedVolumeTime := A_TickCount
        }

        return retVal
    }

    _restore() {
        restoreTTM := A_TitleMatchMode
        SetTitleMatchMode(3)
        gameStartupHWND := WinShown("LaunchBox Game Startup")
        SetTitleMatchMode(restoreTTM)

        if (gameStartupHWND) {
            this._lastDetectedLaunchTime := A_TickCount
            return WinActivateForeground(gameStartupHWND)
        }
        else {
            if ((this._lastDetectedLaunchTime + 5000) > A_TickCount) {
                activateLoadScreen()
            }
            else {
                if (this._lastDetectedLaunchTime > 0) {
                    this._lastDetectedLaunchTime := 0
                }

                return super._restore()
            }
        }
    }
}