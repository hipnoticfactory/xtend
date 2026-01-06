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
	Private eFirst As EditText
	Private eLast As EditText
	Private spIdioma As Spinner
	Private bSave As Button	
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("settingsgral")
	
	Cargar
	spIdioma.AddAll(Array As String("English", "Español", "Portugues"))
End Sub

Sub Activity_Resume

End Sub

Sub Activity_Pause (UserClosed As Boolean)

End Sub


Private Sub bSave_Click
	Guardar
End Sub

Sub Guardar
	eFirst.Text = eFirst.Text.ToLowerCase
	eFirst.Text = eFirst.Text.Trim
	eLast.Text = eLast.Text.ToLowerCase
	eLast.Text = eLast.Text.Trim
		
	'First
	If eFirst.Text = "" Then
		'nada
	Else
		If File.Exists(Help.Ruta, "Ini.txt") Then
			File.Delete(Help.Ruta, "Ini.txt")
		End If
		File.WriteString(Help.Ruta, "Ini.txt", eFirst.Text)
	End If
	
	'Last
	If eLast.Text = "" Then
		'nada
	Else
		If File.Exists(Help.Ruta, "Fin.txt") Then
			File.Delete(Help.Ruta, "Fin.txt")
		End If
		File.WriteString(Help.Ruta, "Fin.txt", eLast.Text)
	End If
	
	'Idioma
	Dim Lenguaje As String
	
	'fr Frech
	'it Italian
	'pt portuguese
	'nl dutch
	Select spIdioma.SelectedItem
		Case "English"
			Lenguaje = "en"
		Case "Español"
			Lenguaje = "es"
		Case "Portugues"
			Lenguaje = "pt"
	End Select
	
	If File.Exists(Help.Ruta, "Idioma.txt") Then
		File.Delete(Help.Ruta, "Idioma.txt")
	End If
	
	File.WriteString(Help.Ruta, "Idioma.txt", Lenguaje)
	
	ToastMessageShow("Changes saved successfully.", True)
End Sub

Sub Cargar
	'Idioma
	If Help.ComprobarIdioma Then
		Dim idioma As String = Help.RegresarIdioma
		
		If idioma = "en" Then
			spIdioma.SelectedIndex = 0
		Else If idioma = "es" Then
			spIdioma.SelectedIndex = 1
		Else If idioma = "pt" Then
			spIdioma.SelectedIndex = 2
		Else
			'
		End If
	End If
		
	'Primer Palabra
	If Help.ComprobarInicio Then
		eFirst.text = Help.RegresarInicial
	End If
	
	'Segunda Palabra
	If Help.ComprobarFin Then
		eLast.text = Help.RegresarFinal
	End If
End Sub
