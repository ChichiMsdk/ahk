; https://superuser.com/a/1819950/881662
#Requires AutoHotkey v2.0
#SingleInstance Force

InstallKeybdHook()

; Disable win + l key locking (This line must come before any hotkey assignments in the .ahk file)
RegWrite(1, "REG_DWORD", "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System", "DisableLockWorkstation")

Glaze(command_in) {
	; prg := "C:\Program Files\glzr.io\GlazeWM\glazewm.exe "
	prg := "C:\Program Files\glzr.io\GlazeWM\cli\glazewm.exe "
    command1 := "`"command`" "  ; Start of the command
    command2 := "`"" command_in "`""                 ; End of the command
    ; full_command := command_start command_in command_end
	Run(prg command1 command2)
}

; Nice wrapper function to make it easy to call glazewm with multiword commands
; Glaze(command_in) {
; 	command_start := "glazewm command \`"`"`""
; 	command_end := "\`"`"`""
; 	; MsgBox(command_start command_in command_end)
; 	; Run(command_start command_in command_end)
; 	Run(glz)
; }
; Optional: Remap winKey + <someKey> here:

#Left:: {
	Glaze("focus --workspace 2")
}

#Right:: {
	Glaze("focus --direction right")
}

#Up:: {
	Glaze("focus --direction up")
}

#Down:: {
	Glaze("focus --direction down")
}

#^l:: {
	RegWrite(0, "REG_DWORD", "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System", "DisableLockWorkstation")
	DllCall("LockWorkStation")
	Reload()
}
