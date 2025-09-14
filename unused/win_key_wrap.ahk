#Requires AutoHotkey v2.0
#SingleInstance Force
InstallKeybdHook()

#HotIf ProcessExist("glazewm.exe")

;; Win + w 

#y::{
	Reload
}

; # = rwin
; ^ = ctrl
; + = shift
; ! = alt

;; shift focus in given direction
#Left:: {
	Send "^{F7}"
}
#Right:: {
	Send "^{F8}"
}
#c:: {
	Send "^{F9}"
}
#v:: {
	Send "^{F10}"
}

;; move focused window in a given direction
#+Left:: {
	Send "^+{F7}"
}
#+Right:: {
	Send "+^{F8}"
}
#+c:: {
	Send "^+{F9}"
}
#+v:: {
	Send "^+{F10}"
}

;; Focus the workspace that last had focus
#d::{
	Send "!D" 
}

;; Change focus to a workspace defined in `workspaces` config.
#0::{
	Send "!0"
}
#1::{
	Send "!1"
}
#2::{
	Send "!2"
}
#3::{
	Send "!3"
}
#4::{
	Send "!4"
}
#5::{
	Send "!5"
}
#6::{
	Send "!6"
}
#7::{
	Send "!7"
}
#8::{
	Send "!8"
}
#9::{
	Send "!9"
}

#HotIf
