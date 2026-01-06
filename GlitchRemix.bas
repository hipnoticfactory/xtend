B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Activity
Version=13.1
@EndOfDesignText@
#Region  Activity Attributes 
	#FullScreen: True
	#IncludeTitle: False
#End Region

Sub Process_Globals
	Private xui As XUI
	
	Dim reloj As Timer
End Sub

Sub Globals
	Private Label1, Label2, Label3, Label4, Label5, Label6, Label7, Label8, Label9, Label10 As Label
	Private Label11, Label12, Label13, Label14, Label15, Label16, Label17, Label18, Label19, Label20 As Label
	Private Label21, Label22, Label23, Label24 As Label
	
	'Letras
	Dim l1, l2, l3, l4, l5, l6, l7, l8, l9, l10 As String
	Dim l11, l12, l13, l14, l15, l16, l17, l18, l19, l20 As String
	Dim l21, l22, l23, l24 As String
	
	Dim ruta As String = File.DirAssets
	
	Private iv1 As ImageView
	Private iv10 As ImageView
	Private iv11 As ImageView
	Private iv12 As ImageView
	Private iv13 As ImageView
	Private iv14 As ImageView
	Private iv15 As ImageView
	Private iv16 As ImageView
	Private iv17 As ImageView
	Private iv18 As ImageView
	Private iv19 As ImageView
	Private iv2 As ImageView
	Private iv20 As ImageView
	Private iv21 As ImageView
	Private iv22 As ImageView
	Private iv23 As ImageView
	Private iv24 As ImageView
	Private iv3 As ImageView
	Private iv4 As ImageView
	Private iv5 As ImageView
	Private iv6 As ImageView
	Private iv7 As ImageView
	Private iv8 As ImageView
	Private iv9 As ImageView
	
	Dim PalabraInicial As String
	Dim PalabraFinal As String
	
	Private pw As PhoneWakeState
	Private pReady As Panel
	Private Panel1 As B4XView
	Private Panel10 As B4XView
	Private Panel11 As B4XView
	Private Panel12 As B4XView
	Private Panel13 As B4XView
	Private Panel14 As B4XView
	Private Panel15 As B4XView
	Private Panel16 As B4XView
	Private Panel17 As B4XView
	Private Panel18 As B4XView
	Private Panel19 As B4XView
	Private Panel2 As B4XView
	Private Panel20 As B4XView
	Private Panel21 As B4XView
	Private Panel22 As B4XView
	Private Panel23 As B4XView
	Private Panel24 As B4XView
	Private Panel3 As B4XView
	Private Panel4 As B4XView
	Private Panel5 As B4XView
	Private Panel6 As B4XView
	Private Panel7 As B4XView
	Private Panel8 As B4XView
	Private Panel9 As B4XView
	
	Private ColorLabels As String = Colors.Black
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Dim p As Phone
	If p.SdkVersion >= 28 Then
		Dim ctxt As JavaObject
		ctxt.InitializeContext
		ctxt.RunMethodJO("getWindow", Null).RunMethodJO("getAttributes", Null).SetField("layoutInDisplayCutoutMode", 1)
	End If
	GetRealSize
	Activity_WindowFocusChanged(True)
	Dim lv As LayoutValues = GetRealSize
	Dim jo As JavaObject = Activity
	jo.RunMethod("setBottom", Array(lv.Height))
	jo.RunMethod("setRight", Array(lv.Width))
	Activity.Height = lv.Height
	Activity.Width = lv.Width
	
	Activity.LoadLayout("glitchremix")
	
	Activity.SetBackgroundImage(LoadBitmap(Help.Ruta, "wall.jpg"))
	
	If File.Exists(Help.Ruta, "coloricon.cfg") Then
		ColorLabels = File.ReadString(Help.Ruta, "coloricon.cfg")
		
		ColorearLabels
	End If
End Sub

Sub Activity_Resume
	pw.KeepAlive(True)
	pw.PartialLock
	
	pReady.Visible = False
	FirstListen
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
End Sub

Sub GetRealSize As LayoutValues
	Dim lv As LayoutValues
	Dim ctxt As JavaObject
	ctxt.InitializeContext
	Dim WindowManager As JavaObject = ctxt.RunMethodJO("getSystemService", Array("window"))
	Dim display As JavaObject = WindowManager.RunMethod("getDefaultDisplay", Null)
	Dim point As JavaObject
	point.InitializeNewInstance("android.graphics.Point", Null)
	display.RunMethod("getRealSize", Array(point))
	lv.Width = point.GetField("x")
	lv.Height = point.GetField("y")
	Log(lv.Height)
	lv.Scale = 100dip / 100
	Return lv
End Sub

Sub Activity_WindowFocusChanged(HasFocus As Boolean)
	Log(HasFocus)
	If HasFocus Then
		Try
			Dim jo As JavaObject = Activity
			Sleep(300)
			jo.RunMethod("setSystemUiVisibility", Array As Object(5894)) '3846 - non-sticky
		Catch
			Log("error")
			'Log(LastException) 'This can cause another error
		End Try 'ignore
		
	End If
End Sub

Sub Activity_KeyPress (KeyCode As Int) As Boolean
	Log(KeyCode)
	
	'If KeyCode = 59 Or KeyCode = 19 Then 'test
	If KeyCode = 24 Or KeyCode = 25 Then
		If pReady.Visible Then
			pReady.Visible = False
			LanzarFade
		End If
		Return True
	End If
	
	Return False
End Sub

Sub LanzarFade
	Sleep(5000)
	SecuenciaFade
End Sub

Sub SecuenciaFade
	Dim rep1, rep2, rep3, rep4, rep5, rep6, rep7 As Int
	
	If File.Exists(Help.Ruta, "Step1.cfg") Then
		rep1 = File.ReadString(Help.Ruta, "Step1.cfg")
	Else
		rep1 = 3
	End If
	
	If File.Exists(Help.Ruta, "Step2.cfg") Then
		rep2 = File.ReadString(Help.Ruta, "Step2.cfg")
	Else
		rep2 = 3
	End If
	
	If File.Exists(Help.Ruta, "Step3.cfg") Then
		rep3 = File.ReadString(Help.Ruta, "Step3.cfg")
	Else
		rep3 = 6
	End If
	
	If File.Exists(Help.Ruta, "Step4.cfg") Then
		rep4 = File.ReadString(Help.Ruta, "Step4.cfg")
	Else
		rep4 = 15
	End If
	
	If File.Exists(Help.Ruta, "Step5.cfg") Then
		rep5 = File.ReadString(Help.Ruta, "Step5.cfg")
	Else
		rep5 = 10
	End If
	
	If File.Exists(Help.Ruta, "Step6.cfg") Then
		rep6 = File.ReadString(Help.Ruta, "Step6.cfg")
	Else
		rep6 = 20
	End If
	
	If File.Exists(Help.Ruta, "Step7.cfg") Then
		rep7 = File.ReadString(Help.Ruta, "Step7.cfg")
	Else
		rep7 = 15
	End If
	
	'1 Fade
		
'	For i = 1 To 3
	For i = 1 To rep1
		Fade (1000)
		Sleep (2000)
	Next
	
	'2 Blink 1/2
	'For i = 1 To 3
	For i = 1 To rep2
		EsconderPaneles
		Sleep(500)
		MostrarPaneles
		Sleep(500)
		EsconderPaneles
	Next
	
	'ChangeColorBase
	If File.Exists(Help.Ruta, "colorbasegl.cfg") Then
		Dim clrTemp As String
		clrTemp = File.ReadString(Help.Ruta, "colorbasegl.cfg")
		
		Activity.SetColorAnimated(3000, Colors.White, clrTemp)
	Else
		Activity.SetColorAnimated(3000, Colors.White, Colors.Red)
	End If	
	
	'3 Blink 200
'	For i = 1 To 6
	For i = 1 To rep3
		EsconderPaneles
		Sleep(200)
		MostrarPaneles
		Sleep(200)
	Next
	
	'4 Blink 100
'	For i = 1 To 15
	For i = 1 To rep4
		EsconderPaneles
		Sleep(100)
		MostrarPaneles
		Sleep(100)
		EsconderPaneles
	Next
	
	'5 Blink Colors 100
	'For i = 1 To 10
	For i = 1 To rep5
		Activity.Color = Colors.Black
		Sleep(100)
		Activity.Color = Colors.White
		Sleep(100)
	Next
	
	'6 Blink Colors 50
'	For i = 1 To 20
	For i = 1 To rep6
		Activity.Color = Colors.Black
		Sleep(50)
		Activity.Color = Colors.White
		Sleep(50)
	Next
	
	'7 Show Hide Icons	
	'For i = 1 To 15
	For i = 1 To rep7
		EsconderPaneles
		Sleep(100)
		MostrarPaneles
		Sleep(100)
		EsconderPaneles
	Next
	
	Sleep (3000)
	
	Activity.SetBackgroundImage(LoadBitmap(Help.Ruta, "wall.jpg"))
	
	SecuenciarPalabra(PalabraFinal.ToLowerCase)
	RellenarLetras
	MostrarPaneles'Secuenciados
End Sub

Sub Fade (Tiempo As Int)
	FadeOut (Panel1, Tiempo)
	FadeOut (Panel2, Tiempo)
	FadeOut (Panel3, Tiempo)
	FadeOut (Panel4, Tiempo)
	FadeOut (Panel5, Tiempo)
	
	FadeOut (Panel6, Tiempo)
	FadeOut (Panel7, Tiempo)
	FadeOut (Panel8, Tiempo)
	FadeOut (Panel9, Tiempo)
	FadeOut (Panel10, Tiempo)
	
	FadeOut (Panel11, Tiempo)
	FadeOut (Panel12, Tiempo)
	FadeOut (Panel13, Tiempo)
	FadeOut (Panel14, Tiempo)
	FadeOut (Panel15, Tiempo)
	
	FadeOut (Panel16, Tiempo)
	FadeOut (Panel17, Tiempo)
	FadeOut (Panel18, Tiempo)
	FadeOut (Panel19, Tiempo)
	FadeOut (Panel20, Tiempo)
	
	FadeOut (Panel21, Tiempo)
	FadeOut (Panel22, Tiempo)
	FadeOut (Panel23, Tiempo)
	FadeOut (Panel24, Tiempo)
End Sub

Sub FadeOut (Panel As B4XView, Tiempo As Int)
	Dim anim As Animation
	anim.InitializeAlpha("anim", 1, 0)
	anim.Duration = Tiempo
	anim.Start(Panel)
End Sub

Sub EsconderPaneles
	Panel1.Visible = False
	Panel2.Visible = False
	Panel3.Visible = False
	Panel4.Visible = False
	Panel5.Visible = False
	
	Panel6.Visible = False
	Panel7.Visible = False
	Panel8.Visible = False
	Panel9.Visible = False
	Panel10.Visible = False
	
	Panel11.Visible = False
	Panel12.Visible = False
	Panel13.Visible = False
	Panel14.Visible = False
	Panel15.Visible = False
	
	Panel16.Visible = False
	Panel17.Visible = False
	Panel18.Visible = False
	Panel19.Visible = False
	Panel20.Visible = False
	
	Panel21.Visible = False
	Panel22.Visible = False
	Panel23.Visible = False
	Panel24.Visible = False
End Sub

Sub MostrarPaneles
	Panel1.Visible = True
	Panel2.Visible = True
	Panel3.Visible = True
	Panel4.Visible = True
	Panel5.Visible = True
	
	Panel6.Visible = True
	Panel7.Visible = True
	Panel8.Visible = True
	Panel9.Visible = True
	Panel10.Visible = True
	
	Panel11.Visible = True
	Panel12.Visible = True
	Panel13.Visible = True
	Panel14.Visible = True
	Panel15.Visible = True
	
	Panel16.Visible = True
	Panel17.Visible = True
	Panel18.Visible = True
	Panel19.Visible = True
	Panel20.Visible = True
	
	Panel21.Visible = True
	Panel22.Visible = True
	Panel23.Visible = True
	Panel24.Visible = True
End Sub

Sub SecuenciarPalabra (Palabra As String)
	Dim Longitud As Int = Palabra.Length
	
	l1 = ""
	l2 = ""
	l3 = ""
	l4 = ""
	l5 = ""
	
	l6 = ""
	l7 = ""
	l8 = ""
	l9 = ""
	l10 = ""
	
	l11 = ""
	l12 = ""
	l13 = ""
	l14 = ""
	l15 = ""
	
	l16 = ""
	l17 = ""
	l18 = ""
	l19 = ""
	l20 = ""
	
	l21 = ""
	l22 = ""
	l23 = ""
	l24 = ""
	
	
	For i = 1 To Longitud
		Log(i & " , " & Palabra.SubString2(i -1, i))
		
		Select i
			Case 1
				l1 = Palabra.SubString2(i -1, i)
			Case 2
				l2 = Palabra.SubString2(i -1, i)
			Case 3
				l3 = Palabra.SubString2(i -1, i)
			Case 4
				l4 = Palabra.SubString2(i -1, i)
			Case 5
				l5 = Palabra.SubString2(i -1, i)
			Case 6
				l6 = Palabra.SubString2(i -1, i)
			Case 7
				l7 = Palabra.SubString2(i -1, i)
			Case 8
				l8 = Palabra.SubString2(i -1, i)
			Case 9
				l9 = Palabra.SubString2(i -1, i)
			Case 10
				l10 = Palabra.SubString2(i -1, i)
				
			Case 11
				l11 = Palabra.SubString2(i -1, i)
			Case 12
				l12 = Palabra.SubString2(i -1, i)
			Case 13
				l13 = Palabra.SubString2(i -1, i)
			Case 14
				l14 = Palabra.SubString2(i -1, i)
			Case 15
				l15 = Palabra.SubString2(i -1, i)
			Case 16
				l16 = Palabra.SubString2(i -1, i)
			Case 17
				l17 = Palabra.SubString2(i -1, i)
			Case 18
				l18 = Palabra.SubString2(i -1, i)
			Case 19
				l19 = Palabra.SubString2(i -1, i)
			Case 20
				l20 = Palabra.SubString2(i -1, i)
			
			Case 21
				l21 = Palabra.SubString2(i -1, i)
			Case 22
				l22 = Palabra.SubString2(i -1, i)
			Case 23
				l23 = Palabra.SubString2(i -1, i)
			Case 24
				l24 = Palabra.SubString2(i -1, i)
		End Select
	Next
End Sub

'Se rellena con las letras correctas
Sub RellenarLetras
	For i = 1 To 24
		Select i
			Case 1
				If Not (l1 = "") Then
					iv1.Bitmap = LoadBitmap(ruta, l1 & ".png")
					Label1.Text = TraducirLabel(l1)
				End If
			Case 2
				If Not (l2 = "") Then
					iv2.Bitmap = LoadBitmap(ruta, l2 & ".png")
					Label2.Text = TraducirLabel(l2)
				End If
			Case 3
				If Not (l3 = "") Then
					iv3.Bitmap = LoadBitmap(ruta, l3 & ".png")
					Label3.Text = TraducirLabel(l3)
				End If
			Case 4
				If Not (l4 = "") Then
					iv4.Bitmap = LoadBitmap(ruta, l4 & ".png")
					Label4.Text = TraducirLabel(l4)
				End If
			Case 5
				If Not (l5 = "") Then
					iv5.Bitmap = LoadBitmap(ruta, l5 & ".png")
					Label5.Text = TraducirLabel(l5)
				End If
			Case 6
				If Not (l6 = "") Then
					iv6.Bitmap = LoadBitmap(ruta, l6 & ".png")
					Label6.Text = TraducirLabel(l6)
				End If
			Case 7
				If Not (l7 = "") Then
					iv7.Bitmap = LoadBitmap(ruta, l7 & ".png")
					Label7.Text = TraducirLabel(l7)
				End If
			Case 8
				If Not (l8 = "") Then
					iv8.Bitmap = LoadBitmap(ruta, l8 & ".png")
					Label8.Text = TraducirLabel(l8)
				End If
			Case 9
				If Not (l9 = "") Then
					iv9.Bitmap = LoadBitmap(ruta, l9 & ".png")
					Label9.Text = TraducirLabel(l9)
				End If
			Case 10
				If Not (l10 = "") Then
					iv10.Bitmap = LoadBitmap(ruta, l10 & ".png")
					Label10.Text = TraducirLabel(l10)
				End If
				
			Case 11
				If Not (l11 = "") Then
					iv11.Bitmap = LoadBitmap(ruta, l11 & ".png")
					Label11.Text = TraducirLabel(l11)
				End If
			Case 12
				If Not (l12 = "") Then
					iv12.Bitmap = LoadBitmap(ruta, l12 & ".png")
					Label12.Text = TraducirLabel(l12)
				End If
			Case 13
				If Not (l13 = "") Then
					iv13.Bitmap = LoadBitmap(ruta, l13 & ".png")
					Label13.Text = TraducirLabel(l13)
				End If
			Case 14
				If Not (l14 = "") Then
					iv14.Bitmap = LoadBitmap(ruta, l14 & ".png")
					Label14.Text = TraducirLabel(l14)
				End If
			Case 15
				If Not (l15 = "") Then
					iv15.Bitmap = LoadBitmap(ruta, l15 & ".png")
					Label15.Text = TraducirLabel(l15)
				End If
			Case 16
				If Not (l16 = "") Then
					iv16.Bitmap = LoadBitmap(ruta, l16 & ".png")
					Label16.Text = TraducirLabel(l16)
				End If
			Case 17
				If Not (l17 = "") Then
					iv17.Bitmap = LoadBitmap(ruta, l17 & ".png")
					Label17.Text = TraducirLabel(l17)
				End If
			Case 18
				If Not (l18 = "") Then
					iv18.Bitmap = LoadBitmap(ruta, l18 & ".png")
					Label18.Text = TraducirLabel(l18)
				End If
			Case 19
				If Not (l19 = "") Then
					iv19.Bitmap = LoadBitmap(ruta, l19 & ".png")
					Label19.Text = TraducirLabel(l19)
				End If
			Case 20
				If Not (l20 = "") Then
					iv20.Bitmap = LoadBitmap(ruta, l20 & ".png")
					Label20.Text = TraducirLabel(l20)
				End If
			
			
			Case 21
				If Not (l21 = "") Then
					iv21.Bitmap = LoadBitmap(ruta, l21 & ".png")
					Label21.Text = TraducirLabel(l21)
				End If
			Case 22
				If Not (l22 = "") Then
					iv22.Bitmap = LoadBitmap(ruta, l22 & ".png")
					Label22.Text = TraducirLabel(l22)
				End If
			Case 23
				If Not (l23 = "") Then
					iv23.Bitmap = LoadBitmap(ruta, l23 & ".png")
					Label23.Text = TraducirLabel(l23)
				End If
			Case 24
				If Not (l24 = "") Then
					iv24.Bitmap = LoadBitmap(ruta, l24 & ".png")
					Label24.Text = TraducirLabel(l24)
				End If
		End Select
	Next
End Sub

Sub ColorearLabels
	Label1.TextColor = ColorLabels
	Label2.TextColor = ColorLabels
	Label3.TextColor = ColorLabels
	Label4.TextColor = ColorLabels
	Label5.TextColor = ColorLabels
	Label6.TextColor = ColorLabels
	Label7.TextColor = ColorLabels
	Label8.TextColor = ColorLabels
	Label9.TextColor = ColorLabels
	Label10.TextColor = ColorLabels
	
	Label11.TextColor = ColorLabels
	Label12.TextColor = ColorLabels
	Label13.TextColor = ColorLabels
	Label14.TextColor = ColorLabels
	Label15.TextColor = ColorLabels
	Label16.TextColor = ColorLabels
	Label17.TextColor = ColorLabels
	Label18.TextColor = ColorLabels
	Label19.TextColor = ColorLabels
	Label20.TextColor = ColorLabels
	
	Label21.TextColor = ColorLabels
	Label22.TextColor = ColorLabels
	Label23.TextColor = ColorLabels
	Label24.TextColor = ColorLabels
End Sub

Sub TraducirLabel (Letra As String) As String
	Select Letra
		Case "a"
			Return "Amazon"
		Case "b"
			Return "Bose"
		Case "c"
			Return "OBD2"
		Case "d"
			Return "Despegar"
		Case "e"
			Return "ESPN"
		Case "f"
			Return "Facebook"
		Case "g"
			Return "Google"
		Case "h"
			Return "Hushed"
		Case "i"
			Return "Indeed"
		Case "j"
			Return "The J"
		Case "k"
			Return "Kick"
		Case "l"
			Return "Lifesum"
		Case "m"
			Return "Gmail"
		Case "n"
			Return "Netflix"
		Case "o"
			Return "Opera"
		Case "p"
			Return "Paypal"
		Case "q"
			Return "Qustodio"
		Case "r"
			Return "Relive"
		Case "s"
			Return "Skype"
		Case "t"
			Return "Tumblr"
		Case "u"
			Return "Udemy"
		Case "v"
			Return "Freenow"
		Case "w"
			Return "Wordpress"
		Case "x"
			Return "X"
		Case "y"
			Return "Yahoo"
		Case "z"
			Return "Z App"
	End Select
	
	Return "Minecraft"
End Sub

'Sub MostrarPanelesSecuenciados
'	EsconderPaneles
'	
'	p1.Visible = True
'	p2.Visible = True
'	p3.Visible = True
'	p4.Visible = True
'	p5.Visible = True
'	
'	p6.Visible = True
'	p7.Visible = True
'	p8.Visible = True
'	p9.Visible = True
'	p10.Visible = True
'	
'	p11.Visible = True
'	p12.Visible = True
'	p13.Visible = True
'	p14.Visible = True
'	p15.Visible = True
'	
'	p16.Visible = True
'	p17.Visible = True
'	p18.Visible = True
'	p19.Visible = True
'	p20.Visible = True
'	
'	p21.Visible = True
'	p22.Visible = True
'	p23.Visible = True
'	p24.Visible = True
'	
'	
'End Sub

Sub FirstListen
	Dim job As HttpJob
	
	job.Initialize("",Me)
	
	job.Download("https://11z.co/_w/" & Help.RegresarID & "/selection")
	
	wait for (job) JobDone(job As HttpJob)
	If job.Success Then
		Dim response As String = job.GetString
		Log(response)
		
		Dim indiceInicio As Int
		Dim indiceFin As Int
		Dim resultado As String
		
		indiceInicio = response.IndexOf("value")
		indiceFin = response.IndexOf("receiveCount")
		
		resultado = response.SubString2(indiceInicio + 8, indiceFin - 3)
		
		PalabraInicial = resultado
		
		Escucha
	Else
		Log(job.ErrorMessage)
	End If
End Sub

Sub Escucha
	If reloj.IsInitialized = False Then
		reloj.Initialize("reloj", 5000)
	End If
	
	reloj.Enabled = True
End Sub

Sub reloj_Tick
	reloj.Enabled = False
	
	Dim job As HttpJob
	
	job.Initialize("",Me)
	
	job.Download("https://11z.co/_w/" & Help.RegresarID & "/selection")
	
	wait for (job) JobDone(job As HttpJob)
	If job.Success Then
		Dim response As String = job.GetString
		Log(response)
		
		Dim indiceInicio As Int
		Dim indiceFin As Int
		Dim resultado As String
		
		indiceInicio = response.IndexOf("value")
		indiceFin = response.IndexOf("receiveCount")
		
		resultado = response.SubString2(indiceInicio + 8, indiceFin - 3)
		
		If resultado = PalabraInicial Then
			Escucha
		Else
			PalabraFinal = resultado
			
			Log("Palabra Posteada: " & resultado)
			
			pReady.Visible = True
			
			'SecuenciaFade
		End If
	Else
		Log(job.ErrorMessage)
	End If
End Sub