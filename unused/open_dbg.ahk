#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
  ; Ensures a consistent starting directory.

+^F6::
if WinExist("ahk_exe raddbg.exe")
{
	MyActivate("raddbg", "ahk_exe raddbg.exe", "+{F4}")
	; GroupAdd, raddbg, ahk_exe raddbg.exe
	; GroupActivate, raddbg
	; WinWaitActive, ahk_exe raddbg.exe
	; Send, +{F4}
	return
}

if ProcessExist("raddbgw.exe")
{
	MyActivate("raddbg", "ahk_exe raddbg.exe", "+{F4}")
	return
}

if not WinExist("ahk_exe raddbg.exe")
{	
	Run, E:\Downloads\installers\raddbg\debug\raddbg.exe, C:\Users\chiha\Desktop
	WinWaitActive, ahk_exe raddbg.exe 
	Send, +{F4}
	return
}

MyActivate(Group, Process, Key)
{
	GroupAdd, %Group%, %Process%
	GroupActivate, %Group%
	WinWaitActive, %Process%
	Send, %Key%
	return
}

ProcessExist(Name){
	Process,Exist,%Name%
	return Errorlevel
}

; +^F6::
; If ProcessExist("raddbgw.exe")
; 	MsgBox Explorer.exe exists.
;
; If !ProcessExist("raddbgw.exe")
; 	MsgBox Ofcourse it doesn't exist.
;
