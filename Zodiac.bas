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
	Private bAries As Panel
	Private bTauro As Panel
	Private bGeminis As Panel
	Private bCancer As Panel
	Private bLeo As Panel
	Private bVirgo As Panel
	Private bLibra As Panel
	Private bEscorpion As Panel
	Private bSagitario As Panel
	Private bCapricornio As Panel
	Private bAcuario As Panel
	Private bPiscis As Panel
	
	Private lResult As Label
	
	Dim pv As PhoneVibrate
	Dim pw As PhoneWakeState
	
	Private l1 As Label
	Private l10 As Label
	Private l11 As Label
	Private l12 As Label
	Private l2 As Label
	Private l3 As Label
	Private l4 As Label
	Private l5 As Label
	Private l6 As Label
	Private l7 As Label
	Private l8 As Label
	Private l9 As Label
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("zodiacnew")
	
	IniciarSignos
End Sub

Sub Activity_Resume
	pw.KeepAlive(True)
	pw.PartialLock
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
End Sub

Private Sub bPiscis_Click
	Dim signo As String = Traductor("Piscis")
	
	Publicar(signo)
End Sub

Private Sub bAcuario_Click
	Dim signo As String = Traductor("Acuario")
	
	Publicar(signo)
End Sub

Private Sub bCapricornio_Click
	Dim signo As String = Traductor("Capricornio")
	
	Publicar(signo)
End Sub

Private Sub bSagitario_Click
	Dim signo As String = Traductor("Sagitario")
	
	Publicar(signo)
End Sub

Private Sub bEscorpion_Click
	Dim signo As String = Traductor("Escorpion")
	
	Publicar(signo)
End Sub

Private Sub bLibra_Click
	Dim signo As String = Traductor("Libra")
	
	Publicar(signo)
End Sub

Private Sub bVirgo_Click
	Dim signo As String = Traductor("Virgo")
	
	Publicar(signo)
End Sub

Private Sub bLeo_Click
	Dim signo As String = Traductor("Leo")
	
	Publicar(signo)
End Sub

Private Sub bCancer_Click
	Dim signo As String = Traductor("Cancer")
	
	Publicar(signo)
End Sub

Private Sub bGeminis_Click
	Dim signo As String = Traductor("Geminis")
	
	Publicar(signo)
End Sub

Private Sub bTauro_Click
	Dim signo As String = Traductor("Tauro")
	
	Publicar(signo)
End Sub

Private Sub bAries_Click
	Dim signo As String = Traductor("Aries")
	
	Publicar(signo)
End Sub

Sub BotonesActivos (Activo As Boolean)
	bAries.Enabled = Activo
	bTauro.Enabled = Activo
	bGeminis.Enabled = Activo
	bCancer.Enabled = Activo
	bLeo.Enabled = Activo
	bVirgo.Enabled = Activo
	bLibra.Enabled = Activo
	bEscorpion.Enabled = Activo
	bSagitario.Enabled = Activo
	bCapricornio.Enabled = Activo
	bAcuario.Enabled = Activo
	bPiscis.Enabled = Activo
End Sub

Sub IniciarSignos
	l1.Text = Traductor("Aries")
	l2.Text = Traductor("Tauro")
	l3.Text = Traductor("Geminis")
	l4.Text = Traductor("Cancer")
	l5.Text = Traductor("Leo")
	l6.Text = Traductor("Virgo")	
	l7.Text = Traductor("Libra")
	l8.Text = Traductor("Escorpion")
	l9.Text = Traductor("Sagitario")
	l10.Text = Traductor("Capricornio")
	l11.Text = Traductor("Acuario")
	l12.Text = Traductor("Piscis")
End Sub

Sub Traductor (Signo As String) As String
	If Help.ComprobarIdioma Then
		Dim Lan As String = Help.RegresarIdioma
	End If
		
	Select Signo
		Case "Aries"
			If Lan = "en" Then
				Return "Aries"
			Else if Lan = "pt" Then
				Return "Áries"
			Else
				Return "Aries"
			End If
		Case "Tauro"
			If Lan = "en" Then
				Return "Taurus"
			Else if Lan = "pt" Then
				Return "Touro"
			Else
				Return "Tauro"
			End If
		Case "Geminis"
			If Lan = "en" Then
				Return "Gemini"
			Else if Lan = "pt" Then
				Return "Gêmeos"
			Else
				Return "Geminis"
			End If
		Case "Cancer"
			If Lan = "en" Then
				Return "Cancer"
			Else if Lan = "pt" Then
				Return "Câncer"
			Else
				Return "Cancer"
			End If
		Case "Leo"
			If Lan = "en" Then
				Return "Leo"
			Else if Lan = "pt" Then
				Return "Leão"
			Else
				Return "Leo"
			End If
		Case "Virgo"
			If Lan = "en" Then
				Return "Virgo"
			Else if Lan = "pt" Then
				Return "Virgem"
			Else
				Return "Virgo"
			End If
		Case "Libra"
			If Lan = "en" Then
				Return "Libra"
			Else if Lan = "pt" Then
				Return "Libra"
			Else
				Return "Libra"
			End If
		Case "Escorpion"
			If Lan = "en" Then
				Return "Scorpio"
			Else if Lan = "pt" Then
				Return "Escorpião"
			Else
				Return "Escorpion"
			End If
		Case "Sagitario"
			If Lan = "en" Then
				Return "Sagittarius"
			Else if Lan = "pt" Then
				Return "Sagitário"
			Else
				Return "Sagitario"
			End If
		Case "Capricornio"
			If Lan = "en" Then
				Return "Capricorn"
			Else if Lan = "pt" Then
				Return "Capricórnio"
			Else
				Return "Capricornio"
			End If
		Case "Acuario"
			If Lan = "en" Then
				Return "Aquarius"
			Else if Lan = "pt" Then
				Return "Aquário"
			Else
				Return "Acuario"
			End If
		Case "Piscis"
			If Lan = "en" Then
				Return "Pisces"
			Else if Lan = "pt" Then
				Return "Peixes"
			Else
				Return "Piscis"
			End If
	End Select
	
	Return ""
End Sub

Sub Publicar (Signo As String)
	Dim dirweb As String = "https://11z.co/_w/" & Help.RegresarID & "/selection"
	
	Dim job As HttpJob

	Dim valor As String =  $"{"value":""$ & Signo & $""}"$
	
	BotonesActivos(False)

	job.Initialize("",Me)
        
	job.PostString(dirweb, valor)
	job.GetRequest.SetContentType("body/raw")
	job.GetRequest.SetContentType("application/json")
	
	wait for (job) JobDone(job As HttpJob)
	If job.Success Then
		Dim response As String = job.GetString
		Log(response)
		
		lResult.Text = "The star sign " & Signo & " be Injected."
		
		pv.Vibrate(1500)
		BotonesActivos(True)
		
		If Help.AbrirBrowser Then
			Private Browser As Intent
			Browser.Initialize(Browser.ACTION_VIEW, "https://www.google.com/search?q=" & Signo)
			StartActivity(Browser)
		End If
	Else
		Log(job.ErrorMessage)
		BotonesActivos(True)
	End If
End Sub