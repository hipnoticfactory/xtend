B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Activity
Version=13.1
@EndOfDesignText@
#Region  Activity Attributes 
	#FullScreen: False
	#IncludeTitle: False
#End Region

Sub Process_Globals
	
End Sub

Sub Globals	
	Private wbIns As WebView
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("instruct")
	
	wbIns.LoadUrl("https://inject-xtend.web.app/Instructions.html")
End Sub

Sub Activity_Resume
	
End Sub

Sub Activity_Pause (UserClosed As Boolean)

End Sub
