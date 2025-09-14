#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
#Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.

Menu, Tray, Icon, E:\Downloads\svg\keyboard.ico
DetectHiddenWindows, On

ActivateOrRun(to_run, win_class, win_group, win_cond)
{
	if WinExist(win_cond)
	{
		GroupAdd, %win_group%, ahk_class %win_class%
		GroupActivate, %win_group%
		return
	}
	if (not WinExist(win_cond) && to_run)
	{	
		Run, %to_run%
		return
	}
}

; Windows Terminal
^F1::
{
  f1_group := "WindowsTerminal"
  f1_class := "CASCADIA_HOSTING_WINDOW_CLASS"
  f1_run := "C:\Users\chiha\AppData\Local\Microsoft\WindowsApps\wt.exe"
  f1_cond := "ahk_class CASCADIA_HOSTING_WINDOW_CLASS"
  ActivateOrRun(f1_run, f1_class, f1_group, f1_cond)
  return
}
+^F1::
{
  f1_run := "C:\Users\chiha\AppData\Local\Microsoft\WindowsApps\wt.exe"
  Run, %f1_run%
  return
}

; Windows explorer / FPilot.exe
^F2::
{
  ; f2_group = CabinetWClass f2_class = CabinetWClass f2_run = explorer
  ; f2_cond = ahk_class CabinetWClass
  f2_group := "fpilot"
  f2_class := "File Pilot"
  f2_run   := "C:\Users\chiha\Desktop\appli\FPilot.exe"
  f2_cond  := "ahk_class File Pilot"
  ActivateOrRun(f2_run, f2_class, f2_group, f2_cond)
  return 
}
+^F2::
{
  f2_run := "C:\Users\chiha\Desktop\appli\FPilot.exe"
  Run, %f2_run%
  return
}
	
; Firefox
^F3::
{
  f3_group := "firefox"
  f3_class := "MozillaWindowClass"
  f3_run   := "firefox"
  f3_cond  := "ahk_class MozillaWindowClass"
  ActivateOrRun(f3_run, f3_class, f3_group, f3_cond)
  return
}
+^F3::
{
  f3_run := "firefox"
  Run, %f3_run%
  return
}

; Neovide
^F4::
{
  f4_group := "neovide"
  f4_class := "Window Class"
  f4_run   := "C:\devel\bg_script.vbs"
  f4_cond  := "ahk_class Window Class"
  ActivateOrRun(f4_run, f4_class, f4_group, f4_cond)
  return
}
+^F4::
{
  f4_run := "C:\devel\bg_script.vbs"
  Run, %f4_run%
  return
}

; Win+1 -> vim
#1::
{
  win1_group := "gvim"
  win1_class := "Vim"
  win1_run   := "gvim"
  win1_cond  := "ahk_class Vim"
  if WinExist(win1_cond)
  {
		GroupAdd, %win1_group%, ahk_class %win1_class%
		GroupActivate, %win1_group%
		return
	}
  if (not WinExist(win1_cond) && win1_run)
	{	
		Run, %win1_run%, C:\devel
		return
	}
    return
}
+#1::
{
  win1_run := "gvim"
  Run, %win1_run%, C:\devel
  return
}

; Win+2 -> raddbg
#2::
{
  win2_group := "raddbg"
  win2_class := "graphical-window"
  win2_run := ""
  win2_cond := "ahk_class graphical-window"
  ActivateOrRun(win2_run, win2_class, win2_group, win2_cond)
  return
}

; Win+z -> everything
#z::
{
  winZ_group := "everything"
  winZ_class := "EVERYTHING"
  winZ_run := "C:\Program Files\Everything 1.5a\Everything64.exe"
  winZ_cond := "ahk_class EVERYTHING"
  ActivateOrRun(winZ_run, winZ_class, winZ_group, winZ_cond)
  return
}
