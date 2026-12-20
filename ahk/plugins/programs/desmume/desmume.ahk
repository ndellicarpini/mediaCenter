class DeSmuMEEmulator extends Emulator {
    _fullscreen() {
        this.send("{Alt down}")
        this.send("{Enter}")
        this.send("{Alt up}")
    }

    ; custom function
    swapScreens() {
        this.send("{PgDn}")
    }

    ; custom function
    layoutScreens() {
        this.send("{End}")
    }
}