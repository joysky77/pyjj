#HotIf WinExist("ahk_class ApplicationFrameWindow ahk_exe explorer.exe") || WinExist("ahk_class Microsoft.IME.UIManager.CandidateWindow.Host")
LShift::Send "2"
RShift::Send "3"
#HotIf