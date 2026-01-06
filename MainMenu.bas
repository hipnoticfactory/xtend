B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=13.1
@EndOfDesignText@
Sub Class_Globals
	Private Root As B4XView
	Private xui As XUI
	
	Private aspm_Efectos As ASPopupMenu
	Private aspm_Thumpers As ASPopupMenu
	Private aspm_Classic As ASPopupMenu
	Private aspm_More As ASPopupMenu
	Private aspm_Ajustes As ASPopupMenu
	
	'Declarar una pagina
	Public PageAjustes As Settings	
	Public PageAjustesQr As SettingsQR
		
	Private HexMenu1 As HexMenu
	
	Private ListaO1, ListaO2, ListaO3, ListaO4, ListaO5, ListaO6, ListaO7, ListaO8, ListaO9, ListaO0 As List
	Private ListaAux1, ListaAux2, ListaAux3, ListaAux4, ListaAux5, ListaAux6, ListaAux7, ListaAux8, ListaAux9, ListaAux0 As List
	
	Private chBrowser As CheckBox
	
	Private lActualizaciones As Label
	Private Version As String = "1.6"
	Private LinkDescarga As String
	
	Private bbcAnuncios As BBScrollingLabel
	Private TextEngine As BCTextEngine
	
	Public PageMenu As MainMenu
End Sub

Public Sub Initialize
	
End Sub

Private Sub B4XPage_Created (Root1 As B4XView)
	Root = Root1
	Wait For (ShowSplashScreen) Complete (Unused As Boolean)
	Root.LoadLayout("mainmenu")
	'don't use %y in your code! Use Root.Height instead.
	B4XPages.SetTitle(Me, "Inject Xtend - ID: " & Help.RegresarID)
	
	'Inicializar una pagina
	PageAjustes.Initialize
	B4XPages.AddPage("Ajustes", PageAjustes)
	
	'Inicializar una pagina
	PageAjustesQr.Initialize
	B4XPages.AddPage("AjustesQr", PageAjustesQr)
	
	For Each lbl As B4XView In HexMenu1.labels
		lbl.Font = xui.CreateFontAwesome(15)
	Next
	
	'Menu Panal
	HexMenu1.Items.Add($"${Chr(0xF06E)} Effects & Revelations"$)
	HexMenu1.Items.Add($"${Chr(0xF277)} Transmitter Receiver"$)
	HexMenu1.Items.Add($"${Chr(0xF268)} Classic Browser"$)
	HexMenu1.Items.Add($"${Chr(0xF085)} Settings"$)
	HexMenu1.Items.Add($"${Chr(0xF0F6)} Instructions"$)
	HexMenu1.Items.Add($"${Chr(0xF0D0)} More..."$)
	HexMenu1.Items.Add($"${Chr(0xF082)} Facebook Group"$)
	
	HexMenu1.Update
	
	If File.Exists(Help.Ruta, "Browser.txt") Then
		If Help.AbrirBrowser Then
			chBrowser.Checked = True
		Else
			chBrowser.Checked = False
		End If
	End If
	
	TextEngine.Initialize(Root)
	bbcAnuncios.TextEngine = TextEngine
	
	DescargarAnuncios("inject-xtend.web.app/linkd.txt", "linkd.dat")
	DescargarAnuncios("inject-xtend.web.app/anuncios.txt", "anuncios.dat")
	DescargarAnuncios("inject-xtend.web.app/version.txt", "version.dat")
	
	RellenarEncabezados
	
	IniciarListas
	Comprobar
End Sub

Sub ShowSplashScreen As ResumableSub
	Dim start As Long = DateTime.Now
	Do While Activity2.HeightChangedFired = False And DateTime.Now < start + 500
		Sleep(50)
	Loop
	Root.Height = Activity2.CorrectHeight
	
	Return True
End Sub

Sub HexMenu1_Click (Index As Int, Text As String)
	Log(Index) '1 es 0, 2 es 1, etc
	
	Select Index
		Case 0 'Efectos Reve
			ShowMenuEfectos
		Case 1 'Transmisores Receptores
			ShowMenuThumpers
		Case 2 'Classic
			ShowMenuClassic
		Case 3 'Ajustes
			'B4XPages.ShowPage("Ajustes")
			ShowMenuAjustes
		Case 4 'Instrucc
			StartActivity(Instruct)
		Case 5 'More
			ShowMenuMore			
		Case 6 'Facebook
			Private Browser As Intent
			Browser.Initialize(Browser.ACTION_VIEW, "https://www.facebook.com/share/g/17FhVsV8TC/?mibextid=wwXlfr")
			StartActivity(Browser)
	End Select
End Sub

Sub RellenarEncabezados
	If File.Exists(File.DirInternal, "anuncios.dat") Then
		bbcAnuncios.Text = File.ReadString(File.DirInternal, "anuncios.dat")
	End If
	
	If File.Exists(File.DirInternal, "version.dat") Then
		Private Vers As String = File.ReadString(File.DirInternal, "version.dat")
		
		If Vers = Version Then
			lActualizaciones.Text = ""'"You have the latest version (V" & Version &") of Inject Xtend!"
		Else
			lActualizaciones.Text = "A new version of Inject Xtend has been released."
		End If
	End If
	
	If File.Exists(File.DirInternal, "linkd.dat") Then
		LinkDescarga = File.ReadString(File.DirInternal, "linkd.dat")
	End If
End Sub

Sub DescargarAnuncios(Link As String, ArchivoGuardar As String)
	Dim j As HttpJob
	j.Initialize("", Me)
	j.Download(Link)
	
	Wait For (j) JobDone(j As HttpJob)
	If j.Success Then
		Dim out As OutputStream = File.OpenOutput(File.DirInternal, ArchivoGuardar, False)
		File.Copy2(j.GetInputStream, out)
		out.Close '<------ very important
		
		RellenarEncabezados
	End If
		
	j.Release
End Sub

'Efectos y Revelaciones
Private Sub ShowMenuEfectos
	aspm_Efectos.Initialize(Root,Me,"aspm_Efectos")
 
	aspm_Efectos.MenuCornerRadius = 10dip
	aspm_Efectos.ItemLabelProperties.TextAlignment_Horizontal = aspm_Efectos.OrientationHorizontal_LEFT
	aspm_Efectos.ItemLabelProperties.LeftRightPadding = 10dip
 
	aspm_Efectos.IconProperties.HorizontalAlignment = aspm_Efectos.OrientationHorizontal_RIGHT
 
	aspm_Efectos.AddMenuItemWithIcon("Icon Glitch",aspm_Efectos.FontToBitmap(Chr(0xE24E),True,20,xui.Color_White),"Glitch")
	aspm_Efectos.AddMenuItemWithIcon("Rising Card",aspm_Efectos.FontToBitmap(Chr(0xE43A),True,20,xui.Color_White),"RisingSam")
	aspm_Efectos.AddMenuItemWithIcon("Rising Card Sketchpad",aspm_Efectos.FontToBitmap(Chr(0xE43A),True,20,xui.Color_White),"Rising")
	aspm_Efectos.AddMenuItemWithIcon("Home Screen Prediction",aspm_Efectos.FontToBitmap(Chr(0xE3DF),True,20,xui.Color_White),"Image")
	aspm_Efectos.AddMenuItemWithIcon("Inject 2 Maps",aspm_Efectos.FontToBitmap(Chr(0xE55E),True,20,xui.Color_White),"Maps")
'	aspm_Efectos.AddMenuItemWithIcon("Inject 2 Phone",aspm_Efectos.FontToBitmap(Chr(0xE551),True,20,xui.Color_White),"Phone")
'	aspm_Efectos.AddMenuItemWithIcon("Inject 2 Calc",aspm_Efectos.FontToBitmap(Chr(0xE0BC),True,20,xui.Color_White),"Calc2")
	aspm_Efectos.AddMenuItemWithIcon("Notepad 2 Inject",aspm_Efectos.FontToBitmap(Chr(0xE62B),True,20,xui.Color_White),"Notepad")
'	aspm_Efectos.AddMenuItemWithIcon("Calc Force",aspm_Efectos.FontToBitmap(Chr(0xE0BC),True,20,xui.Color_White),"Force")
	aspm_Efectos.AddMenuItemWithIcon("QR Predict",aspm_Efectos.FontToBitmap(Chr(0xE3B4),True,20,xui.Color_White),"Qr")
	aspm_Efectos.AddMenuItemWithIcon("Star Wars (Beta)",aspm_Efectos.FontToBitmap(Chr(0xE43A),True,20,xui.Color_White),"StarW")
 
	aspm_Efectos.ItemLabelProperties.BackgroundColor = xui.Color_ARGB(200,0,0,0)'black
 
	aspm_Efectos.OpenMenuAdvanced(Root.Width/2 - 200dip/2,Root.Height/2 - aspm_Efectos.MenuHeight/2,200dip)
End Sub

Sub aspm_Efectos_ItemClicked(Index As Int, Tag As Object)
	Log(Tag)
	Select Tag
		Case "Maps"
			StartActivity(Mapas)
		Case "RisingSam"
			StartActivity(RisingSam)
		Case "Rising"
			StartActivity(Rising)
		Case "Image"
			StartActivity(Fondo)
		Case "Glitch"
			StartActivity(GlitchRemix)
		Case "Notepad"
			StartActivity(Noty)		
		Case "Qr"
			StartActivity(QrPredict)
		Case "StarW"
			StartActivity(StarPrev)
	End Select
End Sub

'Transmisores y Receptores
Private Sub ShowMenuThumpers
	aspm_Thumpers.Initialize(Root,Me,"aspm_Thumpers")
 
	aspm_Thumpers.MenuCornerRadius = 10dip
	aspm_Thumpers.ItemLabelProperties.TextAlignment_Horizontal = aspm_Thumpers.OrientationHorizontal_LEFT
	aspm_Thumpers.ItemLabelProperties.LeftRightPadding = 10dip
 
	aspm_Thumpers.IconProperties.HorizontalAlignment = aspm_Thumpers.OrientationHorizontal_RIGHT
 	
	'Transmisores
	aspm_Thumpers.AddMenuItemWithIcon("Voice 2 Inject",aspm_Thumpers.FontToBitmap(Chr(0xE31D),True,20,xui.Color_White),"Voice")
	aspm_Thumpers.AddMenuItemWithIcon("Another Voice 2 Inject",aspm_Thumpers.FontToBitmap(Chr(0xE31D),True,20,xui.Color_White),"VoiceAlt")
	aspm_Thumpers.AddMenuItemWithIcon("Star Sign",aspm_Thumpers.FontToBitmap(Chr(0xE5C3),True,20,xui.Color_White),"Sign")
	aspm_Thumpers.AddMenuItemWithIcon("Custom Thumper",aspm_Thumpers.FontToBitmap(Chr(0xE5C3),True,20,xui.Color_White),"Free")
	aspm_Thumpers.AddMenuItemWithIcon("Optic Thumper",aspm_Thumpers.FontToBitmap(Chr(0xE417),True,20,xui.Color_White),"Optic")
	aspm_Thumpers.AddMenuItemWithIcon("Matrix Peek",aspm_Thumpers.FontToBitmap(Chr(0xE417),True,20,xui.Color_White),"Matrix")
	aspm_Thumpers.AddMenuItemWithIcon("Chinese Zodiac",aspm_Thumpers.FontToBitmap(Chr(0xE5C3),True,20,xui.Color_White),"China")
	aspm_Thumpers.AddMenuItemWithIcon("Widget Peek (BETA)",aspm_Thumpers.FontToBitmap(Chr(0xE417),True,20,xui.Color_White),"Getwidget")
'	aspm_Thumpers.AddMenuItemWithIcon("Phantom Peek",aspm_Thumpers.FontToBitmap(Chr(0xE417),True,20,xui.Color_White),"Phantom")
	
	'Receptores
'	aspm_Thumpers.AddMenuItemWithIcon("Vibration Receiver",aspm_Thumpers.FontToBitmap(Chr(0xE62D),True,20,xui.Color_White),"Telephoto")
'	aspm_Thumpers.AddMenuItemWithIcon("Lockscreen Peek",aspm_Thumpers.FontToBitmap(Chr(0xE1BF),True,20,xui.Color_White),"LSPeek")
 
	aspm_Thumpers.ItemLabelProperties.BackgroundColor = xui.Color_ARGB(200,0,0,0)'black
 
	aspm_Thumpers.OpenMenuAdvanced(Root.Width/2 - 200dip/2,Root.Height/2 - aspm_Thumpers.MenuHeight/2,200dip)
End Sub

Sub aspm_Thumpers_ItemClicked(Index As Int, Tag As Object)
	Select Tag
		Case "Voice"
			If Help.ComprobarInicio = False Or Help.ComprobarFin = False Or Help.ComprobarIdioma = False Then
				MsgboxAsync("You should to fill data in settings.", "Error")
				Return
			Else
				StartActivity(Voice)
			End If
		Case "VoiceAlt"
			If Help.ComprobarInicio = False Or Help.ComprobarFin = False Or Help.ComprobarIdioma = False Then
				MsgboxAsync("You should to fill data in settings.", "Error")
				Return
			Else
				StartActivity(TwoVoice)
			End If
		Case "Sign"
			StartActivity(Zodiac)
		Case "Free"
			StartActivity(ThPersonal)		
		Case "Optic"
			StartActivity(OcrPeek)
		Case "Matrix"
			StartActivity(Matrix)
		Case "China"
			StartActivity(Chinese)
		Case "Getwidget"
			StartActivity(Getwidget)
'		Case "Phantom"			
'			StartActivity(Phantom)
	End Select
End Sub

'Classic
Private Sub ShowMenuClassic
	aspm_Classic.Initialize(Root,Me,"aspm_Classic")
 
	aspm_Classic.MenuCornerRadius = 10dip
	aspm_Classic.ItemLabelProperties.TextAlignment_Horizontal = aspm_Classic.OrientationHorizontal_LEFT
	aspm_Classic.ItemLabelProperties.LeftRightPadding = 10dip
 
	aspm_Classic.IconProperties.HorizontalAlignment = aspm_Classic.OrientationHorizontal_RIGHT
 
	aspm_Classic.AddMenuItemWithIcon("Classic",aspm_Classic.FontToBitmap(Chr(0xE894),True,20,xui.Color_White),"Classic")
	aspm_Classic.AddMenuItemWithIcon("Classic Redirect",aspm_Classic.FontToBitmap(Chr(0xE894),True,20,xui.Color_White),"Redirect")
'	aspm_Classic.AddMenuItemWithIcon("Covert Typing",aspm_Classic.FontToBitmap(Chr(0xE894),True,20,xui.Color_White),"Covert")
	 
	aspm_Classic.ItemLabelProperties.BackgroundColor = xui.Color_ARGB(200,0,0,0)'black
 
	aspm_Classic.OpenMenuAdvanced(Root.Width/2 - 200dip/2,Root.Height/2 - aspm_Classic.MenuHeight/2,200dip)
End Sub

Sub aspm_Classic_ItemClicked(Index As Int, Tag As Object)
	Select Tag
		Case "Classic"
			StartActivity(Wclassic)
		Case "Redirect"
			If Not(File.Exists(Help.Ruta, "redirect.usr")) Then
				MsgboxAsync("Please first fill in the required information in Settings > Classic.", "Error")
			Else
				StartActivity(Rclassic)
			End If
	End Select
End Sub

'Efectos y Revelaciones
Private Sub ShowMenuAjustes
	aspm_Ajustes.Initialize(Root,Me,"aspm_Ajustes")
 
	aspm_Ajustes.MenuCornerRadius = 10dip
	aspm_Ajustes.ItemLabelProperties.TextAlignment_Horizontal = aspm_Ajustes.OrientationHorizontal_LEFT
	aspm_Ajustes.ItemLabelProperties.LeftRightPadding = 10dip
 
	aspm_Ajustes.IconProperties.HorizontalAlignment = aspm_Ajustes.OrientationHorizontal_RIGHT
 
	aspm_Ajustes.AddMenuItemWithIcon("General",aspm_Ajustes.FontToBitmap(Chr(0xE8B8),True,20,xui.Color_White),"General")
	aspm_Ajustes.AddMenuItemWithIcon("Icon Glitch",aspm_Ajustes.FontToBitmap(Chr(0xE8B8),True,20,xui.Color_White),"Icon")
	aspm_Ajustes.AddMenuItemWithIcon("Classic",aspm_Ajustes.FontToBitmap(Chr(0xE8B8),True,20,xui.Color_White),"Classic")
	aspm_Ajustes.AddMenuItemWithIcon("Custom Thumper",aspm_Ajustes.FontToBitmap(Chr(0xE8B8),True,20,xui.Color_White),"Thumper")
	aspm_Ajustes.AddMenuItemWithIcon("QR Prediction",aspm_Ajustes.FontToBitmap(Chr(0xE8B8),True,20,xui.Color_White),"QrPredict")
'	aspm_Ajustes.AddMenuItemWithIcon("Inject 2 Maps",aspm_Ajustes.FontToBitmap(Chr(0xE55E),True,20,xui.Color_White),"Maps")
''	aspm_Ajustes.AddMenuItemWithIcon("Inject 2 Phone",aspm_Ajustes.FontToBitmap(Chr(0xE551),True,20,xui.Color_White),"Phone")
''	aspm_Ajustes.AddMenuItemWithIcon("Inject 2 Calc",aspm_Ajustes.FontToBitmap(Chr(0xE0BC),True,20,xui.Color_White),"Calc2")
'	aspm_Ajustes.AddMenuItemWithIcon("Notepad 2 Inject",aspm_Ajustes.FontToBitmap(Chr(0xE62B),True,20,xui.Color_White),"Notepad")
''	aspm_Ajustes.AddMenuItemWithIcon("Calc Force",aspm_Ajustes.FontToBitmap(Chr(0xE0BC),True,20,xui.Color_White),"Force")
'	aspm_Ajustes.AddMenuItemWithIcon("QR Predict",aspm_Ajustes.FontToBitmap(Chr(0xE3B4),True,20,xui.Color_White),"Qr")
 
	aspm_Ajustes.ItemLabelProperties.BackgroundColor = xui.Color_ARGB(200,0,0,0)'black
 
	aspm_Ajustes.OpenMenuAdvanced(Root.Width/2 - 200dip/2,Root.Height/2 - aspm_Ajustes.MenuHeight/2,200dip)
End Sub

Sub aspm_Ajustes_ItemClicked(Index As Int, Tag As Object)
	Log(Tag)
	Select Tag
		Case "General"
			StartActivity(SettingsGral)		
		Case "Icon"
			B4XPages.ShowPage("Ajustes")
		Case "Classic"
			StartActivity(AjustesClassic)
		Case "Thumper"
			StartActivity(AdPersonal)
		Case "QrPredict"
			B4XPages.ShowPage("AjustesQr")
	End Select
End Sub

'More
Private Sub ShowMenuMore
	aspm_More.Initialize(Root,Me,"aspm_More")
 
	aspm_More.MenuCornerRadius = 10dip
	aspm_More.ItemLabelProperties.TextAlignment_Horizontal = aspm_More.OrientationHorizontal_LEFT
	aspm_More.ItemLabelProperties.LeftRightPadding = 10dip
 
	aspm_More.IconProperties.HorizontalAlignment = aspm_More.OrientationHorizontal_RIGHT
 
	aspm_More.AddMenuItemWithIcon("Last Version",aspm_More.FontToBitmap(Chr(0xE8D7),True,20,xui.Color_White),"Update")
	'aspm_More.AddMenuItemWithIcon("About",aspm_More.FontToBitmap(Chr(0xE43A),True,20,xui.Color_White),"Rising")
	aspm_More.AddMenuItemWithIcon("ChangeLog",aspm_More.FontToBitmap(Chr(0xE88F),True,20,xui.Color_White),"Changelog")
	aspm_More.AddMenuItemWithIcon("Credits",aspm_More.FontToBitmap(Chr(0xE88F),True,20,xui.Color_White),"Credits")
	aspm_More.AddMenuItemWithIcon("About",aspm_More.FontToBitmap(Chr(0xE88F),True,20,xui.Color_White),"About")
	
	aspm_More.ItemLabelProperties.BackgroundColor = xui.Color_ARGB(200,0,0,0)'black
 
	aspm_More.OpenMenuAdvanced(Root.Width/2 - 200dip/2,Root.Height/2 - aspm_More.MenuHeight/2,200dip)
End Sub

Sub aspm_More_ItemClicked(Index As Int, Tag As Object)
	Log(Tag)
	Select Tag
		Case "About"
			MsgboxAsync("Inject Xtend developed: Frank. Creation and Ideation Consultant: Joseph Straight. Rising Card artwork: Sam Jan." & CRLF & CRLF & "" & _
			"Question, comments, suggestions, you can contact us at the following email:" & CRLF & CRLF & "" & _
			"frankmentalista@gmail.com", "About of Inject Xtend")
		Case "Update"
			If LinkDescarga <> "" Then
				Private Browser As Intent
				Browser.Initialize(Browser.ACTION_VIEW, LinkDescarga)
				StartActivity(Browser)
			End If
		Case "Changelog"
			StartActivity(Changelog)
		Case "Credits"
			StartActivity(CreditsPage)
'		Case "Image"
'			StartActivity(Fondo)	
	End Select
End Sub

Private Sub chBrowser_CheckedChange(Checked As Boolean)
	Dim Abrir As String
	
	If Checked Then
		Abrir = "True"
	Else
		Abrir = "False"
	End If
	
	If File.Exists(Help.Ruta, "Browser.txt") Then
		File.Delete(Help.Ruta, "Browser.txt")
	End If
	
	File.WriteString(Help.Ruta, "Browser.txt", Abrir)
End Sub

Sub Comprobar
	If File.Exists(File.DirInternal, "reg.tit") And File.Exists(File.DirInternal, "dii.tit") Then
		ComprobarLicencia
	End If
End Sub

Sub ComprobarLicencia
	'16 Digitos
	IniciarListas
	
	'Dim Licencia As String = eGrupo1.Text & eGrupo2.Text & eGrupo3.Text & eGrupo4.Text
	Dim Licencia As String = File.ReadString(File.DirInternal, "reg.tit")
	Dim Usua As String = File.ReadString(File.DirInternal, "dii.tit")
	
	If Not (Licencia.Length = 16) Then
		MsgboxAsync("The license entered is incorrect, please try one more time.", "Atention")
		Return
	End If
	
	Dim PrimerosCinco As String = Licencia.SubString2(0, 5)
	Dim PrimerosTres As String = Licencia.SubString2(0, 3)
	
	If PrimerosTres <> "SKF" Then 
		MsgboxAsync("The license entered is incorrect, please try one more time.", "Atention")
		Return
	End If
		
	Dim Digito1, Digito2, Digito3, Digito4, Digito5 As String
	
	Digito1 = Licencia.SubString2(3, 5)
	Digito2 = Licencia.SubString2(5, 7)
	Digito3 = Licencia.SubString2(7, 9)
	Digito4 = Licencia.SubString2(9, 11)
	Digito5 = Licencia.SubString2(11, 13)
	
	Dim Num1, Num2, Num3, Num4, Num5 As String
	
	If PrimerosCinco = "SKFFG" Then
		Num1 = ""
	Else
		Num1 = Diccionario(Digito1)
	End If
	
	'Num1 = Diccionario(Digito1)
	Num2 = Diccionario(Digito2)
	Num3 = Diccionario(Digito3)
	Num4 = Diccionario(Digito4)
	Num5 = Diccionario(Digito5)
	
	Dim ClaveArmada As String = Num1 & Num2 & Num3 &Num4 & Num5
	
	If ClaveArmada = Usua Then
		B4XPages.ShowPageAndRemovePreviousPages("MainMenu")
	Else
		MsgboxAsync("The license entered is incorrect, please try again.", "Atention")
	End If
End Sub

Sub Diccionario (Clave As String) As String
	For i = 0 To ListaAux1.Size - 1
'		Log(ListaAux1.Get(i))
		
		If Clave = ListaAux1.Get(i) Then
			ListaAux1.RemoveAt(i)
			Return "1"
		End If
	Next
	
	For i = 0 To ListaAux2.Size - 1
'		Log(ListaAux2.Get(i))
		
		If Clave = ListaAux2.Get(i) Then
			ListaAux2.RemoveAt(i)
			Return "2"
		End If
	Next
	
	For i = 0 To ListaAux3.Size - 1
'		Log(ListaAux3.Get(i))
		
		If Clave = ListaAux3.Get(i) Then
			ListaAux3.RemoveAt(i)
			Return "3"
		End If
	Next
	
	For i = 0 To ListaAux4.Size - 1
'		Log(ListaAux4.Get(i))
		
		If Clave = ListaAux4.Get(i) Then
			ListaAux4.RemoveAt(i)
			Return "4"
		End If
	Next
	
	For i = 0 To ListaAux5.Size - 1
		'Log(ListaAux5.Get(i))
		
		If Clave = ListaAux5.Get(i) Then
			ListaAux5.RemoveAt(i)
			Return "5"
		End If
	Next
	
	For i = 0 To ListaAux6.Size - 1
		'Log(ListaAux6.Get(i))
		
		If Clave = ListaAux6.Get(i) Then
			ListaAux6.RemoveAt(i)
			Return "6"
		End If
	Next
	
	For i = 0 To ListaAux7.Size - 1
		'Log(ListaAux7.Get(i))
		
		If Clave = ListaAux7.Get(i) Then
			ListaAux7.RemoveAt(i)
			Return "7"
		End If
	Next
	
	For i = 0 To ListaAux8.Size - 1
		'Log(ListaAux8.Get(i))
		
		If Clave = ListaAux8.Get(i) Then
			ListaAux8.RemoveAt(i)
			Return "8"
		End If
	Next
	
	For i = 0 To ListaAux9.Size - 1
		'Log(ListaAux9.Get(i))
		
		If Clave = ListaAux9.Get(i) Then
			ListaAux9.RemoveAt(i)
			Return "9"
		End If
	Next
	
	For i = 0 To ListaAux0.Size - 1
		'Log(ListaAux0.Get(i))
		
		If Clave = ListaAux0.Get(i) Then
			ListaAux0.RemoveAt(i)
			Return "0"
		End If
	Next
	
	Return ""
End Sub

Sub IniciarListas
	ListaO1.Initialize
	ListaO2.Initialize
	ListaO3.Initialize
	ListaO4.Initialize
	ListaO5.Initialize
	ListaO6.Initialize
	ListaO7.Initialize
	ListaO8.Initialize
	ListaO9.Initialize
	ListaO0.Initialize
	
	ListaAux1.Initialize
	ListaAux2.Initialize
	ListaAux3.Initialize
	ListaAux4.Initialize
	ListaAux5.Initialize
	ListaAux6.Initialize
	ListaAux7.Initialize
	ListaAux8.Initialize
	ListaAux9.Initialize
	ListaAux0.Initialize
		
	ListaO1.AddAll(Array As String("FB", "DQ", "RL", "CQ", "JA"))
	ListaO2.AddAll(Array As String("GF", "MO", "IV", "TE", "WI"))
	ListaO3.AddAll(Array As String("LA", "BH", "SF", "XI", "NQ"))
	ListaO4.AddAll(Array As String("AM", "KS", "EO", "US", "ZE"))
	ListaO5.AddAll(Array As String("QV", "OD", "HT", "TQ", "YG"))
	ListaO6.AddAll(Array As String("GK", "LI", "MB", "BT", "WS"))
	ListaO7.AddAll(Array As String("OR", "DL", "UK", "RC", "JR"))
	ListaO8.AddAll(Array As String("FM", "IQ", "PG", "CG", "ZL"))
	ListaO9.AddAll(Array As String("AV", "KA", "SH", "XC", "YM"))
	ListaO0.AddAll(Array As String("ED", "PX", "HE", "QP", "NT"))
	
	ListaAux1.AddAll(ListaO1)
	ListaAux2.AddAll(ListaO2)
	ListaAux3.AddAll(ListaO3)
	ListaAux4.AddAll(ListaO4)
	ListaAux5.AddAll(ListaO5)
	ListaAux6.AddAll(ListaO6)
	ListaAux7.AddAll(ListaO7)
	ListaAux8.AddAll(ListaO8)
	ListaAux9.AddAll(ListaO9)
	ListaAux0.AddAll(ListaO0)
End Sub

Private Sub lActualizaciones_LongClick
	StartActivity(Pacm)
End Sub