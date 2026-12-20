class RetroArchEmulator extends Emulator {
    core := ""
    enableDelfinovin := false
    enableSinden := false

    _launch(args*) {
        retArgs := []
        if (this.HasOwnProp("core") && this.core != "") {
            retArgs.Push("-L", "cores\" . this.core . "_libretro.dll")
        }
        
        if (args.Length > 0) {
            retArgs.Push(args*)
        }

        if (this.enableDelfinovin) {
            try startDelfinovin()
        }

        if (this.enableSinden) {
            try startSinden()
        }

        super._launch(retArgs*)
    }
    
    _postExit() {
        stopDelfinovin()
        stopSinden()
    }

    _fullscreen() {
        this.send("{Alt down}")
        this.send("{Enter}")
        this.send("{Alt up}")
    }

    ; custom function
    menu() {
        Sleep(50)
        this.send("{F1}")
    }

    ; custom function
    mameMenu() { 
        Sleep(50)       
        this.send("{Tab}")
    }
}