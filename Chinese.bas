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
	Dim PalabraInicial As String
	Dim PalabraFinal As String
End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("blackscreen")	
End Sub

Sub Activity_Resume
	Help.LockSleep(True)
	
	Wait For (CheckAndRequestNotificationPermission) Complete (HasPermission As Boolean)
	If HasPermission Then
		FirstListen
	Else
		MsgboxAsync("Please, give the permission.", "Atention")
		CheckAndRequestNotificationPermission
	End If	
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	Help.LockSleep(True)
End Sub

'Make sure that targetSdkVersion >= 33
Private Sub CheckAndRequestNotificationPermission As ResumableSub
	Dim p As Phone
	If p.SdkVersion < 33 Then Return True
	Dim ctxt As JavaObject
	ctxt.InitializeContext
	Dim targetSdkVersion As Int = ctxt.RunMethodJO("getApplicationInfo", Null).GetField("targetSdkVersion")
	If targetSdkVersion < 33 Then Return True
	Dim NotificationsManager As JavaObject = ctxt.RunMethod("getSystemService", Array("notification"))
	Dim NotificationsEnabled As Boolean = NotificationsManager.RunMethod("areNotificationsEnabled", Null)
	If NotificationsEnabled Then Return True
	Dim rp As RuntimePermissions
	rp.CheckAndRequest(rp.PERMISSION_POST_NOTIFICATIONS)
	Wait For B4XPage_PermissionResult (Permission As String, Result As Boolean) 'change to Activity_PermissionResult if non-B4XPages.
	Log(Permission & ": " & Result)
	Return Result
End Sub

Sub FirstListen
	Help.actualWord = ""
	Help.ActualModule = Me
	Help.ListenStep = 1
	
	StartService(ListenService)
End Sub

Sub FirstWordResponse
	If Help.actualWord = "" Then
		FirstListen
	Else
		PalabraInicial = Help.actualWord
		Escucha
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
	
	Help.actualWord = ""
	Help.ActualModule = Me
	Help.ListenStep = 2
	
	StartService(ListenService)
End Sub

Sub SecondWordResponse
	If Help.actualWord = "" Then
		Escucha
	Else If	Help.actualWord = PalabraInicial Then
		Escucha
	Else
		PalabraFinal = Help.actualWord
		FinalAction
	End If
End Sub

Sub FinalAction
	Log("FINAL ACTION")
	If PalabraFinal.Contains("19") Or PalabraFinal.Contains("20") Then
		
		
		Dim position As Int
		Dim year As Int
		
		If PalabraFinal.Contains("1920") Then
			year = 1920
			Log(year)
		Else If PalabraFinal.Contains("2019") Then
			year = 2019
			Log(year)
		Else If PalabraFinal.Contains("19") Then
			position = PalabraFinal.IndexOf("19")
			year = PalabraFinal.SubString2(position, position + 4)
			Log(year)
		Else If PalabraFinal.Contains("20") Then
			position = PalabraFinal.IndexOf("20")
			year = PalabraFinal.SubString2(position, position + 4)
			Log(year)
		Else
			Log("No Match")
			year = 0
		End If
		
		Log(year)
		
		If year = 0 Then 
		
		Else
			Log("TRanslate")
			Dim Sign As String = Translate(year)
			Help.Notification("Chinese: " & Sign)
			
			MostrarEscritorio
			Activity.Finish			
		End If
	End If
End Sub

Sub MostrarEscritorio
	Help.LockSleep(False)
	
	Dim i As Intent
	i.Initialize(i.ACTION_MAIN, "")
	i.AddCategory("android.intent.category.HOME")
	i.Flags = 0x10000000
	StartActivity(i)
End Sub

Sub Translate (Year As Int) As String
	Log("In TRanslate")
	Select Year
		Case 1900, 1912, 1924, 1936, 1948, 1960, 1972, 1984, 1996, 2008, 2020, 2032
			Return "Rat"
		Case 1901, 1913, 1925, 1937, 1949, 1961, 1973, 1985, 1997, 2009, 2021, 2033
			Return "Ox"
		Case 1904, 1916, 1928, 1940, 1952, 1964, 1976, 1988, 2000, 2012, 2024
			Return "Dragon"
		Case 1905, 1917, 1929, 1941, 1953, 1965, 1977, 1989, 2001, 2013, 2025
			Return "Snake"
		Case 1906, 1918, 1930, 1942, 1954, 1966, 1978, 1990, 2002, 2014, 2026
			Return "Horse"
		Case 1907, 1919, 1931, 1943, 1955, 1967, 1979, 1991, 2003, 2015, 2027
			Return "Goat"
		Case 1908, 1920, 1932, 1944, 1956, 1968, 1980, 1992, 2004, 2016, 2028
			Return "Monkey"
		Case 1909, 1921, 1933, 1945, 1957, 1969, 1981, 1993, 2005, 2017, 2029
			Return "Rooster"
		Case 1910, 1922, 1934, 1946, 1958, 1970, 1982, 1994, 2006, 2018, 2030
			Return "Dog"
		Case 1911, 1923, 1935, 1947, 1959, 1971, 1983, 1995, 2007, 2019, 2031
			Return "Pig"
		Case 1903, 1915, 1927, 1939, 1951, 1963, 1975, 1987, 1999, 2011, 2023
			Return "Rabbit"
		Case 1902, 1914, 1926, 1938, 1950, 1962, 1974, 1986, 1998, 2010, 2022, 2034
			Return "Tiger"
		Case Else
			Return ""
	End Select
End Sub