Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=3.2
@EndOfDesignText@
'Class module
Sub Class_Globals
	Dim Actor As lgScn2DImage
	Private Drawable As lgScn2DSpriteDrawable
	Private Index As Int
	Dim Mode, PreviousMode As Byte
	Dim ModeTime, PreviousModeTime As Float
	Dim ScatterCount As Byte
	Private ScatterTargetX, ScatterTargetY As Int
	Private TargetX, TargetY As Int
	Private MovingDirection As Byte
	Private CurrentTile As lgMapStaticTiledMapTile
	Type typMove(Possible As Boolean, Coordinates As lgMathVector2, Distance As Float)
End Sub

'Initializes the ghost instance
Public Sub Initialize(sprGhost As lgSprite, idxGhost As Int)
	Dim sdwGhost As lgScn2DSpriteDrawable
	sdwGhost.Initialize2(sprGhost)
	Actor.InitializeWithDrawable(sdwGhost, "")
	Drawable = sdwGhost
	Index = idxGhost
End Sub

'Sets the coordinates (in tiles) of the target in Scatter mode
Public Sub SetScatterTarget(TileX As Int, TileY As Int)
	ScatterTargetX = Pacm.Maze.FromTileToPixel_X(TileX)
	ScatterTargetY = Pacm.Maze.FromTileToPixel_Y(TileY)
End Sub

'Resets the ghost mode
Public Sub ResetMode
	ChangeMode(Pacm.Mode_SCATTER)
	ModeTime = 0
	ScatterCount = 3
End Sub

'Resets the ghost target
Public Sub ResetTarget
	MovingDirection = Pacm.Direction_NONE
	TargetX = -1
	TargetY = -1
End Sub

'Changes the behavior and appearance of the ghost
Public Sub ChangeMode(NewMode As Byte)
	If Mode <> NewMode Then
		Actor.ClearActions
		If NewMode = Pacm.Mode_FRIGHTENED Then
			'The ghost turns to blue
			PreviousMode = Mode
			PreviousModeTime = ModeTime
			Actor.Drawable = Pacm.ScaredGhost
		Else If NewMode = Pacm.Mode_RETURN Then
			'The ghost becomes translucent
			Actor.SetColorRGBA(0.5, 0.5, 0.5, 0.75)
		Else If Mode = Pacm.Mode_FRIGHTENED OR Mode = Pacm.Mode_RETURN Then
			'Back to the normal appearance
			Actor.Drawable = Drawable
			Actor.SetColorRGBA(1, 1, 1, 1)

			'Back to the previous mode
			Mode = PreviousMode
			ModeTime = PreviousModeTime
			Return
		End If
		Mode = NewMode
		ModeTime = 0
	End If
End Sub

Private Sub IsNotOccupied(TileX As Int, TileY As Int) As Boolean
	'Checks whether the given tile is not occupied by another ghost
	If Mode = Pacm.Mode_RETURN Then Return True 'No importance in Return mode
	For i = 0 To Pacm.Ghosts.Length - 1
		If i <> Index AND Pacm.Ghosts(i).Mode <> Pacm.Mode_RETURN Then
			Dim tX, tY As Int
			If Pacm.Ghosts(i).TargetX = -1 OR Pacm.Ghosts(i).TargetY = -1 Then
				tX = Pacm.Maze.FromPixelToTile_X(Pacm.Ghosts(i).Actor.X)
				tY = Pacm.Maze.FromPixelToTile_Y(Pacm.Ghosts(i).Actor.Y)
			Else
				tX = Pacm.Maze.FromPixelToTile_X(Pacm.Ghosts(i).TargetX)
				tY = Pacm.Maze.FromPixelToTile_Y(Pacm.Ghosts(i).TargetY)
			End If
			If tX = TileX AND tY = TileY Then
				'Already occupied
				Return False
			End If
		End If
	Next
	Return True
End Sub

Private Sub CanMoveTo(Tile As lgMapStaticTiledMapTile, IsInTheHouse As Boolean) As Boolean
	'Checks whether the given tile is not a wall
	If Tile = Null Then Return False 'Teleportation tile
	Return Pacm.Maze.CanMoveTo(Tile) OR ((IsInTheHouse OR Mode = Pacm.Mode_RETURN) _
	                                 AND (Tile = Pacm.Maze.RefDoorTile OR Tile = Pacm.Maze.RefHouseTile))
End Sub

Private Sub FindPossibleMoves As typMove(4)
	'Creates an array of possible moves with their future coordinates
	Dim Moves(4) As typMove
	Dim TileX As Int = Pacm.Maze.FromPixelToTile_X(Actor.X)
	Dim TileY As Int = Pacm.Maze.FromPixelToTile_Y(Actor.Y)
	CurrentTile = Pacm.Maze.GetTile(TileX, TileY)
	Dim IsInTheHouse As Boolean = (CurrentTile = Pacm.Maze.RefHouseTile)
	Moves(Pacm.Direction_RIGHT).Initialize
	If MovingDirection <> Pacm.Direction_LEFT Then
		'Checks the tile on the right
		Dim Tile As lgMapStaticTiledMapTile = Pacm.Maze.GetTile(TileX + 1, TileY)
		If CanMoveTo(Tile, IsInTheHouse) AND IsNotOccupied(TileX + 1, TileY) Then
			Moves(Pacm.Direction_RIGHT).Possible = True
			Moves(Pacm.Direction_RIGHT).Coordinates.Set(TileX + 1, TileY)
		End If
	End If
	Moves(Pacm.Direction_LEFT).Initialize
	If MovingDirection <> Pacm.Direction_RIGHT Then
		'Checks the tile on the left
		Dim Tile As lgMapStaticTiledMapTile = Pacm.Maze.GetTile(TileX - 1, TileY)
		If CanMoveTo(Tile, IsInTheHouse) AND IsNotOccupied(TileX - 1, TileY) Then
			Moves(Pacm.Direction_LEFT).Possible = True
			Moves(Pacm.Direction_LEFT).Coordinates.Set(TileX - 1, TileY)
		End If
	End If
	Moves(Pacm.Direction_TOP).Initialize
	If MovingDirection <> Pacm.Direction_BOTTOM Then
		'Checks the tile above
		Dim Tile As lgMapStaticTiledMapTile = Pacm.Maze.GetTile(TileX, TileY + 1)
		If CanMoveTo(Tile, IsInTheHouse) AND IsNotOccupied(TileX, TileY + 1) Then
			Moves(Pacm.Direction_TOP).Possible = True
			Moves(Pacm.Direction_TOP).Coordinates.Set(TileX, TileY + 1)
		End If
	End If
	Moves(Pacm.Direction_BOTTOM).Initialize
	If MovingDirection <> Pacm.Direction_TOP Then
		'Checks the tile below
		Dim Tile As lgMapStaticTiledMapTile = Pacm.Maze.GetTile(TileX, TileY - 1)
		If CanMoveTo(Tile, IsInTheHouse) AND IsNotOccupied(TileX, TileY - 1) Then
			Moves(Pacm.Direction_BOTTOM).Possible = True
			Moves(Pacm.Direction_BOTTOM).Coordinates.Set(TileX, TileY - 1)
		End If
	End If
	Return Moves
End Sub

Private Sub Move
	'Moves to the targeted tile
	If MovingDirection = Pacm.Direction_LEFT Then
		Actor.X = Max(Actor.X - Pacm.GhostSpeed * Pacm.DeltaTime, TargetX)
	Else If MovingDirection = Pacm.Direction_RIGHT Then
		Actor.X = Min(Actor.X + Pacm.GhostSpeed * Pacm.DeltaTime, TargetX)
	Else If MovingDirection = Pacm.Direction_BOTTOM Then
		Actor.Y = Max(Actor.Y - Pacm.GhostSpeed * Pacm.DeltaTime, TargetY)
	Else If MovingDirection = Pacm.Direction_TOP Then
		Actor.Y = Min(Actor.Y + Pacm.GhostSpeed * Pacm.DeltaTime, TargetY)
	End If
End Sub

Private Sub ContinueMove As Boolean
	If TargetX = -1 OR TargetY = -1 OR (Actor.X = TargetX AND Actor.Y = TargetY) Then
		'The targeted tile has been reached so the ghost can select a new tile
		Return False
	Else
		'Continues the move to the targeted tile
		Move
		Return True
	End If
End Sub

Private Sub MoveCloserTo(Position As lgMathVector2)
	'Is the current move finished?
	If ContinueMove Then Return

	'Creates an array of possible moves
	Dim Moves(4) As typMove = FindPossibleMoves
	If CurrentTile = Pacm.Maze.RefHouseTile Then
		'If the ghost is in the house, the outside area near the door replaces the given position
		Dim TileDoorX As Int = Pacm.Maze.CurrentLayer.Properties.Get("doorX")
		Dim TileDoorY As Int = Pacm.Maze.CurrentLayer.Properties.Get("doorY")
		If Pacm.Maze.FromPixelToTile_X(Actor.X) > TileDoorX Then TileDoorX = TileDoorX + 1
		Position.Set(Pacm.Maze.FromTileToPixel_X(TileDoorX), _
	   	          Pacm.Maze.FromTileToPixel_InvertedY(TileDoorY - 1))
	Else If CurrentTile = Pacm.Maze.RefTeleportTile Then
		'The ghost is moved to the other side of the tunnel
		Dim TileX As Int = Pacm.Maze.FromPixelToTile_X(Actor.X)
		If MovingDirection = Pacm.Direction_LEFT Then
			TileX = TileX + 26
			TargetX = Pacm.Maze.FromTileToPixel_X(TileX - 1)
		Else
			TileX = TileX - 26
			TargetX = Pacm.Maze.FromTileToPixel_X(TileX + 1)
		End If
		Actor.X = Pacm.Maze.FromTileToPixel_X(TileX)
		Move
		Return
	End If

	'Selects the shortest path between the ghost and the given position
	Dim Shortest_Idx As Int = -1
	For i = 0 To 3
		If Moves(i).Possible Then
			Moves(i).Coordinates.X = Pacm.Maze.FromTileToPixel_X(Moves(i).Coordinates.X)
			Moves(i).Coordinates.Y = Pacm.Maze.FromTileToPixel_Y(Moves(i).Coordinates.Y)
			Moves(i).Distance = Position.Dst2(Moves(i).Coordinates)
			If Shortest_Idx = -1 OR Moves(i).Distance < Moves(Shortest_Idx).Distance Then
				Shortest_Idx = i
			End If
		End If
	Next

	'Moves to the selected tile
	If Shortest_Idx > -1 Then
		MovingDirection = Shortest_Idx
		TargetX = Moves(Shortest_Idx).Coordinates.X
		TargetY = Moves(Shortest_Idx).Coordinates.Y
		Move
	Else
		'The ghost is blocked by another ghost so it is allowed to change direction
		MovingDirection = Pacm.Direction_NONE
	End If
End Sub

Public Sub MoveInChaseMode
	Dim PosDroid As lgMathVector2
	PosDroid.Set(Pacm.PacDroid.Actor.X, Pacm.PacDroid.Actor.Y)
	MoveCloserTo(PosDroid)
End Sub

Public Sub MoveInScatterMode
	Dim PosTarget As lgMathVector2
	PosTarget.Set(ScatterTargetX, ScatterTargetY)
	MoveCloserTo(PosTarget)
End Sub

Public Sub MoveInFrightenedMode
	'Is the current move finished?
	If ContinueMove Then Return

	'Creates an array of possible moves
	Dim Moves(4) As typMove = FindPossibleMoves
	If CurrentTile = Pacm.Maze.RefTeleportTile Then
		'The ghost is moved to the other side of the tunnel
		Dim TileX As Int = Pacm.Maze.FromPixelToTile_X(Actor.X)
		If MovingDirection = Pacm.Direction_LEFT Then
			TileX = TileX + 26
			TargetX = Pacm.Maze.FromTileToPixel_X(TileX - 1)
		Else
			TileX = TileX - 26
			TargetX = Pacm.Maze.FromTileToPixel_X(TileX + 1)
		End If
		Actor.X = Pacm.Maze.FromTileToPixel_X(TileX)
		Move
		Return
	End If

	'Selects the path that leads the ghost away from the droid
	Dim PosDroid As lgMathVector2
	PosDroid.Set(Pacm.PacDroid.Actor.X, Pacm.PacDroid.Actor.Y)
	Dim Farthest_Idx As Int = -1
	For i = 0 To 3
		If Moves(i).Possible Then
			Moves(i).Coordinates.X = Pacm.Maze.FromTileToPixel_X(Moves(i).Coordinates.X)
			Moves(i).Coordinates.Y = Pacm.Maze.FromTileToPixel_Y(Moves(i).Coordinates.Y)
			Moves(i).Distance = PosDroid.Dst2(Moves(i).Coordinates)
			If Farthest_Idx = -1 OR Moves(i).Distance > Moves(Farthest_Idx).Distance Then
				Farthest_Idx = i
			End If
		End If
	Next

	'Moves to the selected tile
	If Farthest_Idx > -1 Then
		MovingDirection = Farthest_Idx
		TargetX = Moves(Farthest_Idx).Coordinates.X
		TargetY = Moves(Farthest_Idx).Coordinates.Y
		Move
	Else
		'The ghost is blocked by another ghost so it is allowed to change direction
		MovingDirection = Pacm.Direction_NONE
	End If
End Sub

Public Sub MoveInReturnMode
	Dim TileDoorX As Int = Pacm.Maze.CurrentLayer.Properties.Get("doorX")
	Dim TileDoorY As Int = Pacm.Maze.CurrentLayer.Properties.Get("doorY")
	If Pacm.Maze.FromPixelToTile_X(Actor.X) > TileDoorX Then TileDoorX = TileDoorX + 1
	Dim PosHouse As lgMathVector2
	PosHouse.Set(Pacm.Maze.FromTileToPixel_X(TileDoorX), _
	             Pacm.Maze.FromTileToPixel_InvertedY(TileDoorY + 1))
	MoveCloserTo(PosHouse)
End Sub
