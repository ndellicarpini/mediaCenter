class MelonDSEmulator extends Emulator {
    _fullscreen() {
        this.send("{F11}")
    }

    ; custom function
    swapScreenPos() {
        this.send("n")
    }

    ; custom function
    swapScreenSize() {
        this.send("m")
    }
}