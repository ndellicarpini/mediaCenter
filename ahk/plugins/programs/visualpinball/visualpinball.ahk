class VisualPinballEmulator extends Emulator {
    _firstRestoreTime := 0

    _launch(args*) {
        ; assuming rom is first arg
        super._launch(args*)

        count := 0
        maxCount := 100
        while (count < maxCount && !this.exists()) {
            
            if (this.shouldExit) {
                return false
            }
    
            count += 1
            Sleep(100)
        }

        count := 0
        maxCount := 200
        while (count < maxCount && this.exists() && !WinShown("ahk_class VPPlayer")) {
            if (this.shouldExit) {
                return false
            }
    
            count += 1
            Sleep(100)
        }
    }

    _pause() {
        this._firstRestoreTime := 0
        super._pause()
    }

    _restore() {
        ; wait for board to appear
        playerHWND := WinShown("ahk_class VPPlayer")
        if (!playerHWND) {
            return
        }

        if (this._firstRestoreTime = 0) {
            this._firstRestoreTime := A_TickCount
        }

        ; wait up to 20s for virtual dmd
        if (this._firstRestoreTime > -1 && (A_TickCount - this._firstRestoreTime) < 20000) {
            virtualDMDWNDW := 0
            for win in WinGetList("ahk_exe " . this.exe) {
                if (WinShown(win) && StrLower(WinGetTitle(win)) = "virtual dmd") {
                    WinActivateForeground(win)
                    this._firstRestoreTime := -1
                    virtualDMDWNDW := win

                    Sleep(500)
                    break
                } 
            }

            ; double check and retry
            if (virtualDMDWNDW != 0 && this._firstRestoreTime = -1 && !WinActive(virtualDMDWNDW)) {
                this._firstRestoreTime := A_TickCount
                return
            }
        }

        WinActivateForeground(playerHWND)
    }
    
    menu() {
        Sleep(50)
        this.send("{F12}")
    }
}