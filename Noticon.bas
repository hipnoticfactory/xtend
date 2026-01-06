B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Receiver
Version=13.1
@EndOfDesignText@
Sub Process_Globals
	Dim rv As RemoteViews
End Sub

'Called when an intent is received. 
'Do not assume that anything else, including the starter service, has run before this method.
Private Sub Receiver_Receive (FirstTime As Boolean, StartingIntent As Intent)
	If FirstTime Then
		rv = ConfigureHomeWidget("widgtresp", "rv", 0, "Xtend", False)', True)
	End If
	rv.HandleWidgetEvents(StartingIntent)
End Sub

Private Sub rv_RequestUpdate
'	SetTime
	rv.UpdateWidget
End Sub

Sub CambiarTexto (Texto As String)
	rv.SetText("Label1", Texto)
	rv.UpdateWidget
End Sub