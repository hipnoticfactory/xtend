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
	Dim tmr As Timer
	
	Dim MP As MediaPlayer 'should be done in Sub Process_Globals
End Sub

Sub Globals
	Private Credits As CreditsRollView
	Dim creditsMax As Int = 30000
	Dim creditsPos As Int = 0
	
	Dim PalabraIn As String
		
	Private pw As PhoneWakeState
	End Sub

Sub Activity_Create(FirstTime As Boolean)
	Activity.LoadLayout("starwars")
	
	credits.TextColor = Colors.Yellow
	Credits.EndScrollMult = 2.5
	
	PalabraIn = File.ReadString(File.DirInternal, "starwars.tit")
	
	Credits.Text = $"A long time ago,
in a galaxy far,
far away....

It is a period of civil war.
Rebel spaceships, striking
from a hidden base, have won
their first victory against
the evil Galactic Empire.

During the battle, rebel
spies managed to steal secret
plans to the Empire's
ultimate weapon, the DEATH
STAR, an armored space
station with enough power to
destroy an entire planet.

Pursued by the Empire's
sinister agents, Princess
Leia races home aboard her
starship, custodian of the
stolen plans that can save
her people and restore
freedom to the galaxy....


	
	
	
	
The Force will be 
with you, always
and don't stop
thinking 
about "$ & PalabraIn & $"
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	"$
	
	tmr.Initialize("timer", 100)
	tmr.Enabled = True
			
	MP.Initialize2("MP")	
	MP.Load(File.DirAssets, "march.mp3")
	MP.Play
End Sub

Sub Activity_Resume
	credits.ScrollPosition = 0
	
	pw.KeepAlive(False)
	pw.PartialLock
End Sub

Sub Activity_Pause (UserClosed As Boolean)
	If MP.IsInitialized Then
		If MP.IsPlaying Then
			MP.Stop
		End If
	End If
	
	credits.ScrollPosition = 0
	
	tmr.Enabled = False
	
	pw.ReleaseKeepAlive
	pw.ReleasePartialLock
	
	Activity.Finish
End Sub

Private Sub MP_Complete
		
End Sub

Sub timer_Tick
	If creditsPos < creditsMax Then
		creditsPos = creditsPos +1
	End If
	'Log((creditsPos/1000))
	If (creditsPos/1000) >= 1 Then
		tmr.Enabled = False
		MP.Stop
		
		Activity.Finish
	End If
	credits.ScrollPosition = (creditsPos/1000)
	credits.DistanceFromText = 50dip
	credits.Angle = 20
	credits.Height = 100%y
	credits.Width = 100%x
	credits.TextSize = 30
End Sub
