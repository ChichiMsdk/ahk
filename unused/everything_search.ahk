SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.

#z::
if WinExist("ahk_class EVERYTHING")
{
	GroupAdd, everything, ahk_class EVERYTHING
	GroupActivate, everything
	return
}

if not WinExist("ahk_class EVERYTHING")
{	
	Run, C:\Program Files\Everything\Everything.exe 
	return
}
