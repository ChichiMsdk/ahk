#Requires AutoHotkey v2.0
SendMode "Input"  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir A_ScriptDir

Numpad0::Send "0"
Numpad1::Send "{F1}"
Numpad2::Send "{F2}"
Numpad3::Send "{F3}"
Numpad4::Send "{F4}"
Numpad5::Send "{F5}"
Numpad6::Send "{F6}"
Numpad7::Send "{F7}"
Numpad8::Send "{F8}"
Numpad9::Send "{F9}"
NumpadDot::Send "."

NumpadDel::Send "{Del}"
NumpadIns::Run "cmon.exe 0 0", , "Min"
NumpadEnd::Run "cmon.exe 1 0", , "Min"
NumpadDown::Send "{Down}"
NumpadPgDn::Send "{PgDn}"
NumpadLeft::Send "{Left}"
NumpadClear::return
NumpadRight::Send "{Right}"
NumpadUp::Send "{Up}"
NumpadHome::Send "{Home}"
NumpadPgUp::Send "{PgUp}"

NumpadDiv::Send "/"
NumpadAdd::Send "{+}"
NumpadSub::Send "-"
NumpadMult::Send "*"
NumpadEnter::Send "{Enter}"
