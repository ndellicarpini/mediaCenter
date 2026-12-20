class AzaharEmulator extends Emulator {
    _fullscreen() {
        this.send("{F11}")
    }
    
    _fastForward() {
         if (this.fastForwarding) {
            loop 40 {
                this.send("-")
            }
        }
        else {
            loop 40 {
                this.send("{Shift down}")
                this.send("=")
                this.send("{Shift up}")
            }
        }
    }

    ; custom function
    swapScreens() {
        this.send("{F9}")
    }

    ; custom function
    layoutScreens() {
        this.send("{F10}")
    }
}