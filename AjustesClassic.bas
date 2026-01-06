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
	
	Private eBusqueda As EditText
	Private bSave As Button
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("ajustesclassic")
	
	If File.Exists(Help.Ruta, "redirect.usr") Then
		eBusqueda.Text = File.ReadString(Help.Ruta, "redirect.usr")
	End If
End Sub

Sub Activity_Resume

End Sub

Sub Activity_Pause (UserClosed As Boolean)

End Sub

Private Sub bSave_Click
	If eBusqueda.text = "" Then
		MsgboxAsync("Please write a phrase or word in the corresponding field.", "Atention")
		Return
	End If
	
	Dim Cadena As String = ArmarCadena
	
	File.WriteString(Help.Ruta, "redirect.usr", Cadena)
	
	ToastMessageShow("Changes saved successfully.", True)
End Sub

Sub ArmarCadena As String
	Dim hlp As String = eBusqueda.text
	
	If hlp.Contains(" ") Then
		hlp = hlp.Replace(" ", "+")
	Else
		Return hlp
	End If
	
	Return hlp
End Sub