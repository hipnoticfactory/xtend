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
	Private l1 As Label
	Private l10 As Label
	Private l11 As Label
	Private l12 As Label
	Private l13 As Label
	Private l14 As Label
	Private l15 As Label
	Private l16 As Label
	Private l17 As Label
	Private l18 As Label
	Private l19 As Label
	Private l2 As Label
	Private l20 As Label
	Private l3 As Label
	Private l4 As Label
	Private l5 As Label
	Private l6 As Label
	Private l7 As Label
	Private l8 As Label
	Private l9 As Label
		
	Private pnl1 As Panel
	Private pnl10 As Panel
	Private pnl11 As Panel
	Private pnl12 As Panel
	Private pnl13 As Panel
	Private pnl14 As Panel
	Private pnl15 As Panel
	Private pnl16 As Panel
	Private pnl17 As Panel
	Private pnl18 As Panel
	Private pnl19 As Panel
	Private pnl2 As Panel
	Private pnl20 As Panel
	Private pnl3 As Panel
	Private pnl4 As Panel
	Private pnl5 As Panel
	Private pnl6 As Panel
	Private pnl7 As Panel
	Private pnl8 As Panel
	Private pnl9 As Panel
	
	Private Resultado As String
	Private lblResult As Label
	Private spLista As Spinner
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("customlst")
	
	IniciarSpinners
End Sub

Sub IniciarSpinners
	If File.Exists(File.DirInternal, "DirListas.cfg") Then
		Dim lstDir As List
		
		lstDir.Initialize
		lstDir.AddAll(File.ReadList(File.DirInternal, "DirListas.cfg"))
		
		spLista.AddAll(lstDir)
	End If
End Sub

Sub Activity_Resume

End Sub

Sub Activity_Pause (UserClosed As Boolean)

End Sub


Private Sub pnl9_Click
	If l9.Text = "" Then Return
	Resultado = l9.Text
	Lanzar
End Sub

Private Sub pnl8_Click
	If l8.Text = "" Then Return
	Resultado = l8.Text
	Lanzar
End Sub

Private Sub pnl7_Click
	If l7.Text = "" Then Return
	Resultado = l7.Text
	Lanzar
End Sub

Private Sub pnl6_Click
	If l6.Text = "" Then Return
	Resultado = l6.Text
	Lanzar
End Sub

Private Sub pnl5_Click
	If l5.Text = "" Then Return
	Resultado = l5.Text
	Lanzar
End Sub

Private Sub pnl4_Click
	If l4.Text = "" Then Return
	Resultado = l4.Text
	Lanzar
End Sub

Private Sub pnl3_Click
	If l3.Text = "" Then Return
	Resultado = l3.Text
	Lanzar
End Sub

Private Sub pnl20_Click
	If l20.Text = "" Then Return
	Resultado = l20.Text
	Lanzar
End Sub

Private Sub pnl2_Click
	If l2.Text = "" Then Return
	Resultado = l2.Text
	Lanzar
End Sub

Private Sub pnl19_Click
	If l19.Text = "" Then Return
	Resultado = l19.Text
	Lanzar
End Sub

Private Sub pnl18_Click
	If l18.Text = "" Then Return
	Resultado = l18.Text
	Lanzar
End Sub

Private Sub pnl17_Click
	If l17.Text = "" Then Return
	Resultado = l17.Text
	Lanzar
End Sub

Private Sub pnl16_Click
	If l16.Text = "" Then Return
	Resultado = l16.Text
	Lanzar
End Sub

Private Sub pnl15_Click
	If l15.Text = "" Then Return
	Resultado = l15.Text
	Lanzar
End Sub

Private Sub pnl14_Click
	If l14.Text = "" Then Return
	Resultado = l14.Text
	Lanzar
End Sub

Private Sub pnl13_Click
	If l13.Text = "" Then Return
	Resultado = l13.Text
	Lanzar
End Sub

Private Sub pnl12_Click
	If l12.Text = "" Then Return
	Resultado = l12.Text
	Lanzar
End Sub

Private Sub pnl11_Click
	If l11.Text = "" Then Return
	Resultado = l11.Text
	Lanzar
End Sub

Private Sub pnl10_Click
	If l10.Text = "" Then Return
	Resultado = l10.Text
	Lanzar
End Sub

Private Sub pnl1_Click
	If l1.Text = "" Then Return
	Resultado = l1.Text
	Lanzar
End Sub

Sub Lanzar
	Publicar(Resultado)
End Sub

Private Sub spLista_ItemClick (Position As Int, Value As Object)
	Dim lstAux As List
	
	LimpiarLabels
	
	
	lstAux.Initialize
	lstAux.AddAll(File.ReadList(File.DirInternal, Value & ".lst"))
	
	For i = 0 To lstAux.Size - 1
		Select i
			Case 0
				l1.Text = lstAux.Get(i)
			Case 1
				l2.Text = lstAux.Get(i)
			Case 2
				l3.Text = lstAux.Get(i)
			Case 3
				l4.Text = lstAux.Get(i)
			Case 4
				l5.Text = lstAux.Get(i)
			Case 5
				l6.Text = lstAux.Get(i)
			Case 6
				l7.Text = lstAux.Get(i)
			Case 7
				l8.Text = lstAux.Get(i)
			Case 8
				l9.Text = lstAux.Get(i)
			Case 9
				l10.Text = lstAux.Get(i)
			Case 10
				l11.Text = lstAux.Get(i)
			Case 11
				l12.Text = lstAux.Get(i)
			Case 12
				l13.Text = lstAux.Get(i)
			Case 13
				l14.Text = lstAux.Get(i)
			Case 14
				l15.Text = lstAux.Get(i)
			Case 15
				l16.Text = lstAux.Get(i)
			Case 16
				l17.Text = lstAux.Get(i)
			Case 17
				l18.Text = lstAux.Get(i)
			Case 18
				l19.Text = lstAux.Get(i)
			Case 19
				l20.Text = lstAux.Get(i)
		End Select
	Next
End Sub

Sub LimpiarLabels
	l1.Text = ""
	l2.Text = ""
	l3.Text = ""
	l4.Text = ""
	l5.Text = ""
	l6.Text = ""
	l7.Text = ""
	l8.Text = ""
	l9.Text = ""
	l10.Text = ""
	
	l11.Text = ""
	l12.Text = ""
	l13.Text = ""
	l14.Text = ""
	l15.Text = ""
	l16.Text = ""
	l17.Text = ""
	l18.Text = ""
	l19.Text = ""
	l20.Text = ""
End Sub

Sub BotonesActivos (Activo As Boolean)
	pnl1.Enabled = Activo
	pnl2.Enabled = Activo
	pnl3.Enabled = Activo
	pnl4.Enabled = Activo
	pnl5.Enabled = Activo
	pnl6.Enabled = Activo
	pnl7.Enabled = Activo
	pnl8.Enabled = Activo
	pnl9.Enabled = Activo
	pnl10.Enabled = Activo
	
	pnl11.Enabled = Activo
	pnl12.Enabled = Activo
	pnl13.Enabled = Activo
	pnl14.Enabled = Activo
	pnl15.Enabled = Activo
	pnl16.Enabled = Activo
	pnl17.Enabled = Activo
	pnl18.Enabled = Activo
	pnl19.Enabled = Activo
	pnl20.Enabled = Activo
End Sub

Sub Publicar (Word As String)
	Dim dirweb As String = "https://11z.co/_w/" & Help.RegresarID & "/selection"
	
	Dim job As HttpJob

	Dim valor As String =  $"{"value":""$ & Word & $""}"$
	
	BotonesActivos(False)

	job.Initialize("",Me)
        
	job.PostString(dirweb, valor)
	job.GetRequest.SetContentType("body/raw")
	job.GetRequest.SetContentType("application/json")
	
	wait for (job) JobDone(job As HttpJob)
	If job.Success Then
		Dim response As String = job.GetString
		Log(response)
		
		lblResult.Text = "The word " & Word & " be Injected."
		
		Dim pv As PhoneVibrate
		pv.Vibrate(1500)
		
		BotonesActivos(True)
		
		If Help.AbrirBrowser Then
			Dim palabra As String
			
			palabra = Word
			
			If palabra.Contains(" ") Then
				palabra = palabra.Replace(" ", "+")
			End If
			
			
			Private Browser As Intent
			Browser.Initialize(Browser.ACTION_VIEW, "https://www.google.com/search?q=" & palabra)
			StartActivity(Browser)
		End If
	Else
		Log(job.ErrorMessage)
		BotonesActivos(True)
	End If
End Sub