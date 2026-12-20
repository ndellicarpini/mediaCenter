class TeknoParrotEmulator extends Emulator {
    _tpUIEXE := ""
    _lastRestoredHWND := 0
    enableSinden := false
    
    _launch(rom, args*) {
        profileParam := rom
        if (!InStr(rom, "--profile")) {
            profileParam := "--profile=`"" . Trim(rom, " `"'") . "`""
        }

        if (this.enableSinden) {
            try startSinden()
        }

        Run(this.dir . this.exe . A_Space . joinArray([profileParam, args*]), this.dir)

        this._tpUIEXE := this.exe
        this.ignoreEXEs.Push(this._tpUIEXE)
        this.ignoreShownEXEs.Push(this._tpUIEXE)
        this.exe := ""
    }

    _postLaunch() {
        romPath := StrSplit(this.rom, "\")
        romName := StrLower(romPath[romPath.Length])
        ; i love hardcoding
        if (StrLower(romName) = "bbhhdwild.xml") {
            this.send("{Shift down}")
            this.send("{Ctrl down}")

            Sleep(1000)
            
            this.send("{Shift up}")
            this.send("{Ctrl up}")
        }
    }

    _exit() {
        this.send("{Escape}", 150)
        Sleep(500)

        super._exit()
    }
    
    _postExit() {
        stopSinden()
    }

    _pause() {
        ProcessSuspend(this.getPID())
    }

    _resume() {
        ProcessResume(this.getPID())
    }
}