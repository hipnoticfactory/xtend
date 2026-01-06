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
	Private eName As EditText
	Private lv1 As ListView
	Private eItem As EditText
	Private lGuardarI As Label
	Private lGuardar As Label
	Private lEliminar As Label
	Private spListas As Spinner
	
	Private lNew As Label
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("adlista")
	
	lv1.Color = (Colors.Green)
	
	ResetSpinner
End Sub

Sub Activity_Resume

End Sub

Sub Activity_Pause (UserClosed As Boolean)

End Sub

Sub ResetSpinner
	spListas.Clear
	
	If File.Exists(File.DirInternal, "DirListas.cfg") Then
		Dim lstDir As List
		
		lstDir.Initialize
		lstDir.AddAll(File.ReadList(File.DirInternal, "DirListas.cfg"))
		
		spListas.AddAll(lstDir)
	Else
		File.WriteString(File.DirInternal, "DirListas.cfg", "")
	End If
End Sub

Private Sub lEliminar_Click
	If eName.Text <> "" Then
		If File.Exists(File.DirInternal, eName.Text & ".lst") Then
			File.Delete(File.DirInternal, eName.Text & ".lst")
		End If
			
		If File.Exists(File.DirInternal, "DirListas.cfg") Then
			Dim lstAux2 As List
	
			lstAux2.Initialize
	
			lstAux2.AddAll(File.ReadList(File.DirInternal, "DirListas.cfg"))
	
			For i = 0 To lstAux2.Size - 1
				Dim Busqueda As String = lstAux2.Get(i)
					
				If Busqueda = eName.Text Then
					lstAux2.RemoveAt(i)
					Exit
				End If
			Next
	
			File.Delete(File.DirInternal, "DirListas.cfg")
			File.WriteList(File.DirInternal, "DirListas.cfg", lstAux2)
		End If
		
		eName.Text = ""
		eItem.Text = ""
		lv1.Clear
		ResetSpinner
	End If
	
End Sub

Private Sub lGuardar_Click
	If eName.Text = "" Then
		MsgboxAsync("Please, add a name for the list.", "Atention")
		Return
	End If
	
	If lv1.Size = 0 Then
		MsgboxAsync("Please, add a item to the list.", "Atention")
		Return
	End If
	
	Dim lstAux As List
	
	lstAux.Initialize
	
	For i = 0 To lv1.Size -1
		lstAux.Add(lv1.GetItem(i))
	Next
	
	File.WriteList(File.DirInternal, eName.Text & ".lst", lstAux)
	
	
	If File.Exists(File.DirInternal, "DirListas.cfg") Then
		Dim lstAux2 As List
		
		lstAux2.Initialize
		
		lstAux2.AddAll(File.ReadList(File.DirInternal, "DirListas.cfg"))
		
		For i = 0 To lstAux2.Size - 1
			Dim Busqueda As String = lstAux2.Get(i)
						
			If Busqueda = eName.Text Then
				lstAux2.RemoveAt(i)
				Exit
			End If
		Next
		
		lstAux2.Add(eName.Text)
		
		File.Delete(File.DirInternal, "DirListas.cfg")
		File.WriteList(File.DirInternal, "DirListas.cfg", lstAux2)
	End If
	
	ResetSpinner
	ToastMessageShow("The list has been saved.", False)
End Sub

Private Sub lGuardarI_Click
	If lv1.Size = 20 Then
		MsgboxAsync("The list reached the size limit.", "Atention")
		Return
	End If
	
	If eItem.Text = "" Then Return
	
	lv1.AddSingleLine(eItem.Text)
	
	eItem.Text = ""
End Sub

Private Sub eItem_EnterPressed
	If lv1.Size = 20 Then
		MsgboxAsync("The list reached the size limit.", "Atention")
		Return
	End If
	
	If eItem.Text = "" Then Return
	
	lv1.AddSingleLine(eItem.Text)
	
	eItem.Text = ""
End Sub

Private Sub lv1_ItemLongClick (Position As Int, Value As Object)
	lv1.RemoveAt(Position)
End Sub

Private Sub eName_EnterPressed
	eItem.RequestFocus
End Sub

Private Sub spListas_ItemClick (Position As Int, Value As Object)
	lv1.Clear
	
	Log(Value)
	eName.Text = Value
	
	Dim lstAux As List
	
	lstAux.Initialize
	lstAux.AddAll(File.ReadList(File.DirInternal, Value & ".lst"))
	
	For i = 0 To lstAux.Size - 1
		lv1.AddSingleLine(lstAux.Get(i))
	Next
End Sub

Private Sub lNew_Click
	lv1.Clear
	eItem.Text = ""
	eName.Text = ""
End Sub