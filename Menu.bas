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
	
	'Declarar una pagina
	Public PageAjustes As Settings
		
	Private HexMenu1 As HexMenu
End Sub

Public Sub Initialize
	
End Sub

Private Sub B4XPage_Created (Root1 As B4XView)
	Root = Root1
	Wait For (ShowSplashScreen) Complete (Unused As Boolean)
	Root.LoadLayout("menu")
	'don't use %y in your code! Use Root.Height instead.
	B4XPages.SetTitle(Me, "Inject Xtend")
	
	'Inicializar una pagina
	PageAjustes.Initialize
	B4XPages.AddPage("Ajustes", PageAjustes)
	
	For Each lbl As B4XView In HexMenu1.labels
		lbl.Font = xui.CreateFontAwesome(15)
	Next
	
	'Menu Panal
	HexMenu1.Items.Add($"${Chr(0xF06E)} Effects & Revelations"$)
	HexMenu1.Items.Add($"${Chr(0xF277)} Transmitter Receiver"$)
	HexMenu1.Items.Add($"${Chr(0xF268)} Classic In Browser"$)
	HexMenu1.Items.Add($"${Chr(0xF085)} Settings"$)
	HexMenu1.Items.Add($"${Chr(0xF0F6)} Instructions"$)
	HexMenu1.Items.Add($"${Chr(0xF0D0)} About"$)
	HexMenu1.Items.Add($"${Chr(0xF082)} Facebook Group"$)
	
	HexMenu1.Update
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
			B4XPages.ShowPage("Ajustes")
		Case 4 'Instrucc
			
		Case 5 'Acerca
			MsgboxAsync("Inject Xtend has been developed by Frank." & CRLF & CRLF & "" & _
			"Question, comments, suggestions, you can contact us at the following email:" & CRLF & CRLF & "" & _
			"frankmentalista@gmail.com", "About of Inject Xtend")
		Case 6 'Facebook
			
	End Select	
End Sub

'Efectos y Revelaciones
Private Sub ShowMenuEfectos
	aspm_Efectos.Initialize(Root,Me,"aspm_Efectos")
 
	aspm_Efectos.MenuCornerRadius = 10dip
	aspm_Efectos.ItemLabelProperties.TextAlignment_Horizontal = aspm_Efectos.OrientationHorizontal_LEFT
	aspm_Efectos.ItemLabelProperties.LeftRightPadding = 10dip
 
	aspm_Efectos.IconProperties.HorizontalAlignment = aspm_Efectos.OrientationHorizontal_RIGHT
 
	aspm_Efectos.AddMenuItemWithIcon("Icon Glitch",aspm_Efectos.FontToBitmap(Chr(0xE24E),True,20,xui.Color_White),"Glitch")
	aspm_Efectos.AddMenuItemWithIcon("Rising Card",aspm_Efectos.FontToBitmap(Chr(0xE43A),True,20,xui.Color_White),"Rising")
	aspm_Efectos.AddMenuItemWithIcon("Image Predict",aspm_Efectos.FontToBitmap(Chr(0xE3DF),True,20,xui.Color_White),"Image")
	aspm_Efectos.AddMenuItemWithIcon("Inject 2 Maps",aspm_Efectos.FontToBitmap(Chr(0xE55E),True,20,xui.Color_White),"Maps")
	aspm_Efectos.AddMenuItemWithIcon("Inject 2 Phone",aspm_Efectos.FontToBitmap(Chr(0xE551),True,20,xui.Color_White),"Phone")
	aspm_Efectos.AddMenuItemWithIcon("Inject 2 Calc",aspm_Efectos.FontToBitmap(Chr(0xE0BC),True,20,xui.Color_White),"Calc2")
	aspm_Efectos.AddMenuItemWithIcon("Notepad 2 Inject",aspm_Efectos.FontToBitmap(Chr(0xE62B),True,20,xui.Color_White),"Notepad")
	aspm_Efectos.AddMenuItemWithIcon("Calc Force",aspm_Efectos.FontToBitmap(Chr(0xE0BC),True,20,xui.Color_White),"Force")
	aspm_Efectos.AddMenuItemWithIcon("QR Predict",aspm_Efectos.FontToBitmap(Chr(0xE3B4),True,20,xui.Color_White),"Qr")
 
	aspm_Efectos.ItemLabelProperties.BackgroundColor = xui.Color_ARGB(200,0,0,0)'black
 
	aspm_Efectos.OpenMenuAdvanced(Root.Width/2 - 200dip/2,Root.Height/2 - aspm_Efectos.MenuHeight/2,200dip)
End Sub

Sub aspm_Efectos_ItemClicked(Index As Int, Tag As Object)
	Log(Index)
	Log(Tag)
End Sub

'Transmisores y Receptores
Private Sub ShowMenuThumpers
	aspm_Thumpers.Initialize(Root,Me,"aspm_Efectos")
 
	aspm_Thumpers.MenuCornerRadius = 10dip
	aspm_Thumpers.ItemLabelProperties.TextAlignment_Horizontal = aspm_Thumpers.OrientationHorizontal_LEFT
	aspm_Thumpers.ItemLabelProperties.LeftRightPadding = 10dip
 
	aspm_Thumpers.IconProperties.HorizontalAlignment = aspm_Thumpers.OrientationHorizontal_RIGHT
 	
	'Transmisores
	aspm_Thumpers.AddMenuItemWithIcon("Voice Thumper",aspm_Thumpers.FontToBitmap(Chr(0xE31D),True,20,xui.Color_White),"Voice")
	aspm_Thumpers.AddMenuItemWithIcon("Star Sign",aspm_Thumpers.FontToBitmap(Chr(0xE5C3),True,20,xui.Color_White),"Sign")
	aspm_Thumpers.AddMenuItemWithIcon("Custom Thumper",aspm_Thumpers.FontToBitmap(Chr(0xE5C3),True,20,xui.Color_White),"Free")
	aspm_Thumpers.AddMenuItemWithIcon("Optic Thumper",aspm_Thumpers.FontToBitmap(Chr(0xE8F4),True,20,xui.Color_White),"Optic")
	
	'Receptores
	aspm_Thumpers.AddMenuItemWithIcon("Vibration Receiver",aspm_Thumpers.FontToBitmap(Chr(0xE62D),True,20,xui.Color_White),"Telephoto")
	aspm_Thumpers.AddMenuItemWithIcon("Lockscreen Peek",aspm_Thumpers.FontToBitmap(Chr(0xE1BF),True,20,xui.Color_White),"LSPeek")
 
	aspm_Thumpers.ItemLabelProperties.BackgroundColor = xui.Color_ARGB(200,0,0,0)'black
 
	aspm_Thumpers.OpenMenuAdvanced(Root.Width/2 - 200dip/2,Root.Height/2 - aspm_Thumpers.MenuHeight/2,200dip)
End Sub

Sub aspm_Thumpers_ItemClicked(Index As Int, Tag As Object)
	Log(Tag)
	Select Tag
		Case "Voice"
			If Help.ComprobarInicio = False Or Help.ComprobarFin = False Or Help.ComprobarIdioma = False Then
				MsgboxAsync("You should to fill data in settings.", "Error")
				Return
			Else
'				StartActivity(Voice)
			End If
		Case "Sign"
			StartActivity(Zodiac)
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
	aspm_Classic.AddMenuItemWithIcon("The Gift",aspm_Classic.FontToBitmap(Chr(0xE894),True,20,xui.Color_White),"Gift")
	aspm_Classic.AddMenuItemWithIcon("Covert Typing",aspm_Classic.FontToBitmap(Chr(0xE894),True,20,xui.Color_White),"Covert")
	 
	aspm_Classic.ItemLabelProperties.BackgroundColor = xui.Color_ARGB(200,0,0,0)'black
 
	aspm_Classic.OpenMenuAdvanced(Root.Width/2 - 200dip/2,Root.Height/2 - aspm_Classic.MenuHeight/2,200dip)
End Sub

Sub aspm_Classic_ItemClicked(Index As Int, Tag As Object)
	Log(Index)
	Log(Tag)
End Sub