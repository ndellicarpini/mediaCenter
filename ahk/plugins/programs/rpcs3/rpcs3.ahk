class RPCS3Emulator extends Emulator {
    _fullscreen() {
        this.send("{Alt down}")
        this.send("{Enter}")
        this.send("{Alt up}")
    }
    
    ; custom function
    menu() {
        Sleep(50)
        this.send("{Shift down}")
        this.send("{F10}", 150)
        this.send("{Shift up}")
    }
}