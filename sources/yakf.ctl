; Copyright Imagine Software, Konami 1985, 2027 ArcadeGeek LTD.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $4000 @org=$4000
> $4000 @rom
> $4000 @writer=:linking.YieArKungFuAsmWriter
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#POKE()(anchor,text) #LINK(Pokes#$anchor)($text))
> $4000 @expand=#DEF(#BOOT #PUSHS #SIM(start=$1219,stop=$128B,hl=$6AFF,sp=$6AFE)#SIM(start=$128E,stop=$12AC)#SIM(start=$FDAE,stop=$B7D7,execint=$01))
b $4000 Loading Screen
@ $4000 label=Loading
D $4000 Shown while the game is loading.
E $4000 View the equivalent data in;
. #LIST
. { #YAKFOTHER$4000 }
. { #YAKFTWO$4000 }
. LIST#
N $4000 #UDGTABLE
. { =h Yie Ar Kung-Fu Loading Screen. }
. { #SCR$02(loading) }
. UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

b $5B00 Table: Mirrored Bytes
@ $5B00 label=Table_MirroredBytes
D $5B00 Every byte value with its bits in reverse order, used to flip graphics
. so that they face the other way.
E $5B00 View the equivalent data in;
. #LIST
. { #YAKFOTHER$8000 }
. LIST#
  $5B00,$0100,$10

i $5C00

b $5D00 Graphics: Waterfall Backdrop
@ $5D00 label=Graphics_WaterfallBackdrop
D $5D00 The compressed backdrop for the first four opponents. The first #N$0800
. bytes are copied here from #R$F400 when the game starts.
E $5D00 View the equivalent data in;
. #LIST
. { #YAKFOTHER$C000@bank6 }
. { #YAKFOTHER$E600@bank6 }
. LIST#
N $5D00 #PUSHS #POKES$4000,$00,$1800#SIM(start=$6AB3,stop=$6ABE)#SIM(start=$7461,stop=$748B,sp=$6B00)#SCR$02(waterfall)#POPS
  $5D00,$0C93,$10 Pixels.
@ $6993 label=Graphics_WaterfallBackdrop_Attributes
  $6993,$AA,$10 Attributes.

u $6A3D
B $6A3D,$03

t $6A40 Table: Fighter Names
@ $6A40 label=Table_FighterNames
D $6A40 The names printed above the energy bars, starting with the player. Bit 7
. is set on the last character of each name.
E $6A40 View the equivalent data in;
. #LIST
. { #YAKFOTHER$DEE8@bank7 }
. { #YAKFTWO$ACF0 }
. LIST#
B $6A40,$01
  $6A41,$06,$05:$01 "#STR(#PC)".
  $6A47,$06,$05:$01 "#STR(#PC)".
  $6A4D,$06,$05:$01 "#STR(#PC)".
  $6A53,$06,$05:$01 "#STR(#PC)".
  $6A59,$06,$05:$01 "#STR(#PC)".
  $6A5F,$06,$05:$01 "#STR(#PC)".
  $6A65,$06,$05:$01 "#STR(#PC)".
  $6A6B,$06,$05:$01 "#STR(#PC)".
  $6A71,$06,$05:$01 "#STR(#PC)".
  $6A77,$06,$05:$01 "#STR(#PC)".

u $6A7D
B $6A7D,$03

c $6A80 Initialise Game
@ $6A80 label=InitialiseGame
D $6A80 Resets the memory which BASIC uses, then puts the start of the first
. backdrop into place.
E $6A80 View the equivalent code in;
. #LIST
. { #YAKFOTHER$A8E8 }
. { #YAKFTWO$ACA8 }
. LIST#
N $6A80 Leave just an empty BASIC program and an empty editing area behind.
  $6A80,$06 Write #N$8080 to *#N$5CCB.
  $6A86,$06 Write #N$800D to *#N$5CCD.
  $6A8C,$06 Write #N($000D,$04,$04) to *#N$5CCF.
N $6A92 Point the system variables at the new areas.
  $6A92,$09 Write #N$5CCB to *#SKOOLKID$5C53(PROG) and
. *#SKOOLKID$5C92,$5CAF(MEMBOT).
  $6A9B,$04 Write #N$5CCC to *#SKOOLKID$5C59(E_LINE).
  $6A9F,$01 Move on by one byte.
N $6AA0 #R$B7AA moves the calculator stack here, as this code has finished by
. then.
@ $6AA0 label=CalculatorStack
  $6AA0,$04 Write #N$5CCE to *#SKOOLKID$5C61(WORKSP).
  $6AA4,$07 Write #N$5CCF to *#SKOOLKID$5C63(STKBOT) and
. *#SKOOLKID$5C65(STKEND).
N $6AAB Set the top of the memory which BASIC can use, and mark the end of it.
  $6AAB,$03 #REGhl=#N$5CFF.
  $6AAE,$02 Write #N$3E to *#REGhl.
  $6AB0,$03 Write #REGhl to *#SKOOLKID$5CB2(RAMTOP).
N $6AB3 The first part of the waterfall backdrop was loaded somewhere else, so
. move it into place. This has to happen now, as the original is overwritten
. when the first fight begins.
  $6AB3,$0B Copy #N$0800 bytes of data from #R$F400 to #R$5D00.
  $6ABE,$03 Jump to #R$B7AA.

g $6AC1 Stack
@ $6AC1 label=Stack
D $6AC1 The game sets the stack pointer to #R$6B00, so the stack grows down
. through here.
E $6AC1 View the equivalent data in;
. #LIST
. { #YAKFOTHER$BE63 }
. LIST#
  $6AC1,$3F

b $6B00 Graphics: Temple Backdrop
@ $6B00 label=Graphics_TempleBackdrop
D $6B00 The tile map for the backdrop used from the fifth opponent onwards. It
. has #N$13 rows of #N$20 tiles, and bit 7 of a tile flips it.
E $6B00 View the equivalent data in;
. #LIST
. { #YAKFOTHER$D300@bank6 }
. LIST#
N $6B00 #PUSHS #POKES$4000,$00,$1800#SIM(start=$6AB3,stop=$6ABE)#SIM(start=$7477,stop=$748B,sp=$6B00)#SCR$02(temple)#POPS
  $6B00,$0260,$20

b $6D60 Graphics: Temple Tiles
@ $6D60 label=Graphics_TempleTiles
D $6D60 The tiles used to draw #R$6B00.
  $6D60,$08 #N((#PC-$6D60)/$08): #UDG(#PC)
L $6D60,$08,$80

b $7160 Temple Backdrop Attributes
@ $7160 label=TempleBackdrop_Attributes
D $7160 The compressed attributes for #R$6B00.
E $7160 View the equivalent data in;
. #LIST
. { #YAKFOTHER$E900@bank6 }
. LIST#
  $7160,$B3,$10

u $7213
B $7213,$61,$10

b $7274 Jingle: Stage Start
@ $7274 label=Jingle_StageStart
D $7274 Played before a fight begins.
E $7274 View the equivalent data in;
. #LIST
. { #YAKFOTHER$D003@bank1 }
. LIST#
  $7274,$01 Number of notes: #N$0E.
N $7275 Each note has a pitch (two bytes), a duration and a repeat count.
N $7275 Note #N$01.
W $7275,$02 Pitch: #N$016C (C#6).
  $7277,$01 Duration: #N$0B.
  $7278,$01 Times to play it: #N$0C.
N $7279 Note #N$02.
W $7279,$02 Pitch: #N$0141 (D#6).
  $727B,$01 Duration: #N$0C.
  $727C,$01 Times to play it: #N$03.
N $727D Note #N$03.
W $727D,$02 Pitch: #N$016C (C#6).
  $727F,$01 Duration: #N$0B.
  $7280,$01 Times to play it: #N$03.
N $7281 Note #N$04.
W $7281,$02 Pitch: #N$01B7 (A#5).
  $7283,$01 Duration: #N$09.
  $7284,$01 Times to play it: #N$06.
N $7285 Note #N$05.
W $7285,$02 Pitch: #N$01F1 (G#5).
  $7287,$01 Duration: #N$08.
  $7288,$01 Times to play it: #N$06.
N $7289 Note #N$06.
W $7289,$02 Pitch: #N$01B7 (A#5).
  $728B,$01 Duration: #N$09.
  $728C,$01 Times to play it: #N$06.
N $728D Note #N$07.
W $728D,$02 Pitch: #N$016C (C#6).
  $728F,$01 Duration: #N$0B.
  $7290,$01 Times to play it: #N$06.
N $7291 Note #N$08.
W $7291,$02 Pitch: #N$01F1 (G#5).
  $7293,$01 Duration: #N$08.
  $7294,$01 Times to play it: #N$03.
N $7295 Note #N$09.
W $7295,$02 Pitch: #N$01B7 (A#5).
  $7297,$01 Duration: #N$09.
  $7298,$01 Times to play it: #N$03.
N $7299 Note #N$0A.
W $7299,$02 Pitch: #N$01F1 (G#5).
  $729B,$01 Duration: #N$08.
  $729C,$01 Times to play it: #N$03.
N $729D Note #N$0B.
W $729D,$02 Pitch: #N$0231 (F#5).
  $729F,$01 Duration: #N$07.
  $72A0,$01 Times to play it: #N$03.
N $72A1 Note #N$0C.
W $72A1,$02 Pitch: #N$02A1 (D#5).
  $72A3,$01 Duration: #N$06.
  $72A4,$01 Times to play it: #N$06.
N $72A5 Note #N$0D.
W $72A5,$02 Pitch: #N$0231 (F#5).
  $72A7,$01 Duration: #N$07.
  $72A8,$01 Times to play it: #N$0C.
N $72A9 Note #N$0E.
W $72A9,$02 Pitch: #N$0231 (F#5).
  $72AB,$01 Duration: #N$07.
  $72AC,$01 Times to play it: #N$18.

b $72AD Jingle: Stage Won
@ $72AD label=Jingle_StageWon
D $72AD Played when the opponent has been beaten.
E $72AD View the equivalent data in;
. #LIST
. { #YAKFOTHER$CE70@bank1 }
. LIST#
  $72AD,$01 Number of notes: #N$0E.
N $72AE Each note has a pitch (two bytes), a duration and a repeat count.
N $72AE Note #N$01.
W $72AE,$02 Pitch: #N$016C (C#6).
  $72B0,$01 Duration: #N$0B.
  $72B1,$01 Times to play it: #N$06.
N $72B2 Note #N$02.
W $72B2,$02 Pitch: #N$016C (C#6).
  $72B4,$01 Duration: #N$0B.
  $72B5,$01 Times to play it: #N$06.
N $72B6 Note #N$03.
W $72B6,$02 Pitch: #N$019D (B5).
  $72B8,$01 Duration: #N$0A.
  $72B9,$01 Times to play it: #N$06.
N $72BA Note #N$04.
W $72BA,$02 Pitch: #N$019D (B5).
  $72BC,$01 Duration: #N$0A.
  $72BD,$01 Times to play it: #N$06.
N $72BE Note #N$05.
W $72BE,$02 Pitch: #N$01F1 (G#5).
  $72C0,$01 Duration: #N$08.
  $72C1,$01 Times to play it: #N$06.
N $72C2 Note #N$06.
W $72C2,$02 Pitch: #N$01F1 (G#5).
  $72C4,$01 Duration: #N$08.
  $72C5,$01 Times to play it: #N$06.
N $72C6 Note #N$07.
W $72C6,$02 Pitch: #N$019D (B5).
  $72C8,$01 Duration: #N$0A.
  $72C9,$01 Times to play it: #N$0C.
N $72CA Note #N$08.
W $72CA,$02 Pitch: #N$016C (C#6).
  $72CC,$01 Duration: #N$0B.
  $72CD,$01 Times to play it: #N$03.
N $72CE Note #N$09.
W $72CE,$02 Pitch: #N$012E (E6).
  $72D0,$01 Duration: #N$0D.
  $72D1,$01 Times to play it: #N$03.
N $72D2 Note #N$0A.
W $72D2,$02 Pitch: #N$016C (C#6).
  $72D4,$01 Duration: #N$0B.
  $72D5,$01 Times to play it: #N$03.
N $72D6 Note #N$0B.
W $72D6,$02 Pitch: #N$019D (B5).
  $72D8,$01 Duration: #N$0A.
  $72D9,$01 Times to play it: #N$03.
N $72DA Note #N$0C.
W $72DA,$02 Pitch: #N$016C (C#6).
  $72DC,$01 Duration: #N$0B.
  $72DD,$01 Times to play it: #N$06.
N $72DE Note #N$0D.
W $72DE,$02 Pitch: #N$016C (C#6).
  $72E0,$01 Duration: #N$0B.
  $72E1,$01 Times to play it: #N$06.
N $72E2 Note #N$0E.
W $72E2,$02 Pitch: #N$016C (C#6).
  $72E4,$01 Duration: #N$0B.
  $72E5,$01 Times to play it: #N$0B.

b $72E6 Jingle: Life Lost
@ $72E6 label=Jingle_LifeLost
D $72E6 Played when the player has been beaten.
E $72E6 View the equivalent data in;
. #LIST
. { #YAKFOTHER$CEE6@bank1 }
. LIST#
  $72E6,$01 Number of notes: #N$0D.
N $72E7 Each note has a pitch (two bytes), a duration and a repeat count.
N $72E7 Note #N$01.
W $72E7,$02 Pitch: #N$016C (C#6).
  $72E9,$01 Duration: #N$0B.
  $72EA,$01 Times to play it: #N$0C.
N $72EB Note #N$02.
W $72EB,$02 Pitch: #N$019D (B5).
  $72ED,$01 Duration: #N$0A.
  $72EE,$01 Times to play it: #N$0C.
N $72EF Note #N$03.
W $72EF,$02 Pitch: #N$01D3 (A5).
  $72F1,$01 Duration: #N$09.
  $72F2,$01 Times to play it: #N$03.
N $72F3 Note #N$04.
W $72F3,$02 Pitch: #N$019D (B5).
  $72F5,$01 Duration: #N$0A.
  $72F6,$01 Times to play it: #N$03.
N $72F7 Note #N$05.
W $72F7,$02 Pitch: #N$016C (C#6).
  $72F9,$01 Duration: #N$0B.
  $72FA,$01 Times to play it: #N$03.
N $72FB Note #N$06.
W $72FB,$02 Pitch: #N$019D (B5).
  $72FD,$01 Duration: #N$0A.
  $72FE,$01 Times to play it: #N$03.
N $72FF Note #N$07.
W $72FF,$02 Pitch: #N$01D3 (A5).
  $7301,$01 Duration: #N$09.
  $7302,$01 Times to play it: #N$06.
N $7303 Note #N$08.
W $7303,$02 Pitch: #N$0231 (F#5).
  $7305,$01 Duration: #N$07.
  $7306,$01 Times to play it: #N$06.
N $7307 Note #N$09.
W $7307,$02 Pitch: #N$0279 (E5).
  $7309,$01 Duration: #N$07.
  $730A,$01 Times to play it: #N$06.
N $730B Note #N$0A.
W $730B,$02 Pitch: #N$0231 (F#5).
  $730D,$01 Duration: #N$07.
  $730E,$01 Times to play it: #N$06.
N $730F Note #N$0B.
W $730F,$02 Pitch: #N$01D3 (A5).
  $7311,$01 Duration: #N$09.
  $7312,$01 Times to play it: #N$06.
N $7313 Note #N$0C.
W $7313,$02 Pitch: #N$019D (B5).
  $7315,$01 Duration: #N$0A.
  $7316,$01 Times to play it: #N$06.
N $7317 Note #N$0D.
W $7317,$02 Pitch: #N$01D3 (A5).
  $7319,$01 Duration: #N$09.
  $731A,$01 Times to play it: #N$18.

u $731B
B $731B,$01

c $731C Start Game
@ $731C label=StartGame
D $731C Sets up both players, then runs each stage in turn and keeps track of
. the lives, until nobody has any lives left.
E $731C View the equivalent code in;
. #LIST
. { #YAKFOTHER$ABAA }
. { #YAKFOTHER$F3F0@bank7 }
. { #YAKFTWO$B203 }
. { #YAKFTWO$DB2B }
. LIST#
N $731C Set up player one. Player one goes first, on stage #N$01 against the
. first opponent.
M $731C,$0E Write #N$01 to *#R$F2FF, *#R$F300, *#R$F301 and *#R$F302.
  $731C,$06 Point #REGhl at #R$F2FF and #REGde at #R$F300.
  $7322,$01 Stash the start of the player one data on the stack.
  $7323,$03 There are three more bytes to fill.
  $7326,$02 Write the first #N$01.
  $7328,$02 Copy it to the other three.
N $732A See #POKE(lives,Lives).
  $732A,$05 Write #N$05 to *#R$F303.
  $732F,$0D Clear all seven digits of *#R$F304.
N $733C Player two starts with exactly the same settings.
  $733C,$01 Restore the start of the player one data from the stack.
  $733D,$07 Copy all #N$0B bytes of the player one data to *#R$F30B.
N $7344 Every fight starts here, whether it's a new stage or another try at the
. same one.
@ $7344 label=StartGame_FightStage
  $7344,$03 Call #R$7418.
  $7347,$03 Call #R$E38C.
  $734A,$06 Jump to #R$7386 if *#R$F2FD shows that the player lost.
N $7350 The player won, so move them on to the next stage. After the last
. opponent, they go back to the first one but the stage number keeps on rising.
N $7350 #HTML(#AUDIO0(stage-won.wav)(#INCLUDE(StageWon)))
  $7350,$03 Call #R$BA32.
  $7353,$07 Jump to #R$7370 if *#R$F2FF isn't player one.
  $735A,$07 Increment *#R$F300 by one.
  $7361,$04 Fetch the next opponent for player one.
  $7365,$04 Jump to #R$736B if this isn't past the last opponent.
  $7369,$02 Go back to the first opponent.
N $736B #REGa holds the next opponent for player one.
@ $736B label=StartGame_StorePlayerOneOpponent
  $736B,$03 Write the opponent to *#R$F301.
  $736E,$02 Jump to #R$7344.
N $7370 Do the same for player two.
@ $7370 label=StartGame_NextStagePlayerTwo
  $7370,$07 Increment *#R$F30B by one.
  $7377,$04 Fetch the next opponent for player two.
  $737B,$04 Jump to #R$7381 if this isn't past the last opponent.
  $737F,$02 Go back to the first opponent.
N $7381 #REGa holds the next opponent for player two.
@ $7381 label=StartGame_StorePlayerTwoOpponent
  $7381,$03 Write the opponent to *#R$F30C.
  $7384,$02 Jump to #R$7344.
N $7386 The player lost the fight, so they lose a life.
N $7386 #HTML(#AUDIO0(life-lost.wav)(#INCLUDE(LifeLost)))
@ $7386 label=StartGame_LoseLife
  $7386,$03 Call #R$BA38.
  $7389,$07 Jump to #R$7398 if *#R$F2FF isn't player one.
N $7390 See #POKE(infinite_lives,Infinite Lives).
  $7390,$06 Jump to #R$73BF if player one still has any lives left.
  $7396,$02 Jump to #R$739E.
N $7398 Take a life from player two instead.
N $7398 See #POKE(infinite_lives,Infinite Lives).
@ $7398 label=StartGame_LoseLifePlayerTwo
  $7398,$06 Jump to #R$73C4 if player two still has any lives left.
N $739E That was the last life, so the game is over for this player.
@ $739E label=StartGame_PlayerOut
  $739E,$07 Jump to #R$73AE if *#R$F2FF isn't player one.
  $73A5,$04 Write #N$00 to *#R$F302.
  $73A9,$03 Call #R$73B7.
  $73AC,$02 Jump to #R$73ED.
N $73AE Player two is out of the game.
@ $73AE label=StartGame_PlayerTwoOut
  $73AE,$04 Write #N$00 to *#R$F30D.
  $73B2,$03 Call #R$73B7.
  $73B5,$02 Jump to #R$73ED.
N $73B7 Tell the player that their game is over. In a two player game, this
. makes it clear which of them is out.
N $73B7 #UDGTABLE
. { #BOOT#SIM(start=$B816,stop=$752C,execint=$01)#SIM(start=$73B7,stop=$7447,execint=$01)#SCR$02(game-over)#POPS }
. UDGTABLE#
@ $73B7 label=Print_GameOver
  $73B7,$05 Print #R$AE3D using #R$B8F0.
  $73BC,$03 Jump to #R$743A.
N $73BF Player one can carry on, so keep the new number of lives.
N $73BF See #POKE(infinite_lives_alt,Infinite Lives (alt)).
@ $73BF label=StartGame_StorePlayerOneLives
  $73BF,$03 Write the remaining lives to *#R$F303.
  $73C2,$02 Jump to #R$73C7.
N $73C4 Player two can carry on, so keep the new number of lives.
N $73C4 See #POKE(infinite_lives_alt,Infinite Lives (alt)).
@ $73C4 label=StartGame_StorePlayerTwoLives
  $73C4,$03 Write the remaining lives to *#R$F30E.
N $73C7 Players take turns, swapping over each time one of them loses a life. A
. player who is out of the game is skipped.
@ $73C7 label=StartGame_SwapPlayers
  $73C7,$08 Jump to #R$7344 if this is a one player game.
M $73CF,$08 Switch *#R$F2FF to the other player.
  $73CF,$03 Fetch *#R$F2FF.
  $73D2,$02,b$01 Flip between player one and player two.
  $73D4,$03 Write it back to *#R$F2FF.
  $73D7,$04 Jump to #R$73E4 if it's now the turn of player two.
  $73DB,$07 Jump to #R$7344 if player one is still in the game.
  $73E2,$02 Jump to #R$73C7.
N $73E4 It's the turn of player two, as long as they're still in the game.
@ $73E4 label=StartGame_TestPlayerTwo
  $73E4,$07 Jump to #R$7344 if player two is still in the game.
  $73EB,$02 Jump to #R$73C7.
N $73ED Somebody has just run out of lives, so see if there's anyone left to
. play.
@ $73ED label=StartGame_TestGameOver
  $73ED,$07 Jump to #R$73FA if *#R$F2FE isn't #N$01.
  $73F4,$03 Call #R$7635.
  $73F7,$03 Jump to #R$B7AA.
N $73FA In a two player game, the other player carries on alone.
@ $73FA label=StartGame_FindRemainingPlayer
  $73FA,$06 Jump to #R$740C if player one is still in the game.
  $7400,$06 Jump to #R$7410 if player two is still in the game.
  $7406,$03 Call #R$7635.
  $7409,$03 Jump to #R$B7AA.
N $740C Only player one is left.
@ $740C label=StartGame_SelectPlayerOne
  $740C,$02 Select player one.
  $740E,$02 Jump to #R$7412.
N $7410 Only player two is left.
@ $7410 label=StartGame_SelectPlayerTwo
  $7410,$02 Select player two.
N $7412 This player takes every turn from now on.
@ $7412 label=StartGame_StorePlayer
  $7412,$03 Write the player to *#R$F2FF.
  $7415,$03 Jump to #R$7344.

c $7418 Prepare Stage
@ $7418 label=PrepareStage
D $7418 Announces the stage and the player, draws the backdrop, then sets up the
. opponent and the energy bars.
E $7418 View the equivalent code in;
. #LIST
. { #YAKFOTHER$B025 }
. { #YAKFTWO$D1BA }
. LIST#
N $7418 #UDGTABLE
. { #BOOT#SIM(start=$B816,stop=$7447,execint=$01)#SCR$02(stage)#POPS }
. { #BOOT#SIM(start=$B816,stop=$752C,execint=$01)#SCR$02(fight)#POPS }
. UDGTABLE#
  $7418,$03 Call #R$B9E1.
N $741B Announce which stage this is.
  $741B,$05 Print #R$AE1D using #R$B8F0.
  $7420,$07 Jump to #R$742C if *#R$F2FF isn't player one.
  $7427,$03 Fetch *#R$F300.
  $742A,$02 Jump to #R$742F.
N $742C It's the turn of player two, so use their stage number.
@ $742C label=PrepareStage_PlayerTwoStage
  $742C,$03 Fetch *#R$F30B.
N $742F The ROM prints the stage number, as it can have more than one digit.
@ $742F label=PrepareStage_PrintStage
  $742F,$03 Call #SKOOLKID$2D28(STACK_A).
  $7432,$03 Call #SKOOLKID$2DE3(PRINT_FP).
  $7435,$03 Call #R$743A.
  $7438,$02 Jump to #R$744B.
N $743A Print the number of the current player, then pause for about two
. seconds.
@ $743A label=PrintPlayer
  $743A,$05 Print #R$AE13 using #R$B8F0.
  $743F,$06 Convert *#R$F2FF to an ASCII digit and print it using
. #SKOOLKID$0010(PRINT_A_1).
  $7445,$02 Set a counter for #N$64 frames.
N $7447 Wait here, so that there's time to read the message.
@ $7447 label=PrintPlayer_Pause
  $7447,$01 Wait for the next frame.
  $7448,$02 Decrease the frame counter by one and loop back to #R$7447 until it
. is zero.
  $744A,$01 Return.
N $744B Hide the screen while the backdrop is being drawn.
@ $744B label=PrepareStage_DrawBackdrop
  $744B,$03 Call #R$BA1B.
  $744E,$07 Jump to #R$745A if *#R$F2FF isn't player one.
  $7455,$03 Fetch *#R$F301.
  $7458,$02 Jump to #R$745D.
N $745A It's the turn of player two, so use their opponent.
@ $745A label=PrepareStage_PlayerTwoOpponent
  $745A,$03 Fetch *#R$F30C.
N $745D The first four opponents fight by the waterfall, and the rest fight at
. the temple.
@ $745D label=PrepareStage_ChooseBackdrop
  $745D,$04 Jump to #R$7477 if this is the fifth opponent or later.
  $7461,$03 Point #REGhl at #R$5D00.
  $7464,$03 Point #REGde at #N$4000 (screen buffer).
N $7467 Tell the unpacker to stop when it gets to the end of the screen buffer.
  $7467,$08 Write #N$58 to *#R$B955(#N$B956) and *#R$B96A(#N$B96B).
  $746F,$03 Call #R$B946.
  $7472,$03 Point #REGhl at the waterfall attributes at #R$6993.
  $7475,$02 Jump to #R$747D.
N $7477 The temple is made from tiles, so only its attributes need unpacking.
@ $7477 label=PrepareStage_Temple
  $7477,$03 Call #R$B975.
  $747A,$03 Point #REGhl at #R$7160.
N $747D Now that the pixels are finished, unpack the attributes to reveal the
. backdrop.
@ $747D label=PrepareStage_Attributes
  $747D,$03 Point #REGde at #N$5800 (attribute buffer).
N $7480 This time, stop at the end of the attribute buffer.
  $7480,$08 Write #N$5B to *#R$B955(#N$B956) and *#R$B96A(#N$B96B).
  $7488,$03 Call #R$B946.
  $748B,$03 Call #R$752F.
N $748E Flash the "1UP" or "2UP" heading to show whose turn it is.
  $748E,$07 Jump to #R$749A if *#R$F2FF isn't player one.
  $7495,$03 Point #REGhl at #N$5801 (attribute buffer).
  $7498,$02 Jump to #R$749D.
N $749A It's the turn of player two, so flash "2UP" instead.
@ $749A label=PrepareStage_PlayerTwoHeading
  $749A,$03 Point #REGhl at #N$581C (attribute buffer).
N $749D #REGhl points at the heading for the current player.
@ $749D label=PrepareStage_FlashHeading
  $749D,$02 Set a counter for the three characters in the heading.
N $749F Only the attributes change, as the heading has already been printed.
@ $749F label=PrepareStage_FlashHeading_Loop
  $749F,$02 Write #COLOUR$87 to *#REGhl.
  $74A1,$01 Move on to the next attribute.
  $74A2,$02 Decrease the character counter by one and loop back to #R$749F until
. it is zero.
  $74A4,$03 Call #R$F347.
N $74A7 Take a clean copy of the area where the fighters move, so that they can
. be drawn over it. The table starts with the bottom row, so work backwards
. through it to go down the screen.
  $74A7,$04 Point #REGix at #R$772E, which is just past the end of #R$766E.
  $74AB,$03 Point #REGde at #R$F400.
N $74AE Each row is copied straight after the last one, even though they aren't
. next to each other in the screen buffer.
@ $74AE label=PrepareStage_CopyBackdrop_Loop
  $74AE,$04 Move back to the previous entry in the table.
  $74B2,$06 Fetch the screen buffer address of this row.
  $74B8,$05 Copy all #N$20 bytes of the row.
  $74BD,$04 Jump back to #R$74AE until the copy reaches the end of memory.
N $74C1 Look up the opponent. The result of comparing the stage with #N$0A is
. kept for later, as the timings depend on it.
  $74C1,$07 Jump to #R$74D2 if *#R$F2FF isn't player one.
  $74C8,$05 Compare *#R$F300 with #N$0A.
  $74CD,$03 Fetch *#R$F301.
  $74D0,$02 Jump to #R$74DA.
N $74D2 Do the same for player two.
@ $74D2 label=PrepareStage_PlayerTwoSettings
  $74D2,$05 Compare *#R$F30B with #N$0A.
  $74D7,$03 Fetch *#R$F30C.
N $74DA #REGa holds the opponent for the current player.
@ $74DA label=PrepareStage_FindOpponent
  $74DA,$01 Stash the result of the comparison on the stack.
N $74DB Each opponent has four bytes of settings. The first opponent is number
. #N($01), so the base address is four bytes before #R$B8F8.
  $74DB,$0B Point #REGhl at the settings for this opponent.
  $74E6,$0A Copy the address of their entry in #R$772E to *#R$ED7D.
  $74F0,$01 Restore the result of the comparison from the stack.
  $74F1,$02 Jump to #R$74FE if this is stage #N$0A or later.
N $74F3 For the first nine stages, use the timings just as they are.
  $74F3,$04 Write how long an attack lasts to *#R$E53C(#N$E53D).
  $74F7,$05 Write how long to wait between decisions to *#R$ED6F.
  $74FC,$02 Jump to #R$7515.
N $74FE From stage #N$0A onwards, the opponents act twice as fast. The timings
. are halved, but are never less than #N$01.
@ $74FE label=PrepareStage_FasterOpponent
  $74FE,$03 Fetch how long an attack lasts, and halve it.
  $7501,$03 Jump to #R$7506 if there is any time left.
  $7504,$02 Use the shortest time instead.
N $7506 #REGa holds the new attack time.
@ $7506 label=PrepareStage_StoreAttackTime
  $7506,$03 Write the attack time to *#R$E53C(#N$E53D).
  $7509,$04 Fetch how long to wait between decisions, and halve it.
  $750D,$03 Jump to #R$7512 if there is any time left.
  $7510,$02 Use the shortest time instead.
N $7512 #REGa holds the new time between decisions.
@ $7512 label=PrepareStage_StoreDecisionTime
  $7512,$03 Write the time between decisions to *#R$ED6F.
N $7515 Both fighters start with full energy.
N $7515 See #POKE(strength,Strength).
@ $7515 label=PrepareStage_ResetEnergy
  $7515,$08 Write #N$08 to *#R$EDC3 and *#R$EDC4.
N $751D The energy bars drain from their outer ends towards the middle.
  $751D,$06 Write #N$5887 (attribute buffer) to *#R$F0CE.
  $7523,$06 Write #N$5898 (attribute buffer) to *#R$F0D0.
  $7529,$03 Call #R$7605.
N $752C #HTML(#AUDIO0(stage-start.wav)(#INCLUDE(StageStart)))
  $752C,$03 Jump to #R$BA2C.

c $752F Print Status Panel
@ $752F label=PrintStatusPanel
D $752F Prints the scores, the lives, the energy bars and the names of both
. fighters.
E $752F View the equivalent code in;
. #LIST
. { #YAKFOTHER$B32E }
. { #YAKFOTHER$B7F4 }
. { #YAKFOTHER$B962 }
. { #YAKFOTHER$B987 }
. { #YAKFTWO$B188 }
. { #YAKFTWO$CF86 }
. { #YAKFTWO$D0C9 }
. LIST#
  $752F,$05 Print #R$AE26 using #R$B8F0.
  $7534,$05 Print #R$AE2C using #R$B8F0.
  $7539,$07 Jump to #R$7545 if this is a one player game.
  $7540,$05 Print #R$AE37 using #R$B8F0.
N $7545 Print the markers for the lives of player one. They can't be seen until
. #R$F347 colours in the right number of them.
@ $7545 label=PrintStatusPanel_Lives
  $7545,$06 Call #R$754D for row #N$02 and column #N$01.
  $754B,$02 Jump to #R$7555.
N $754D Move the print position to row #REGc and column #REGb.
@ $754D label=SetPrintPosition
  $754D,$03 Print the "AT" control code using #SKOOLKID$0010(PRINT_A_1).
  $7550,$02 Print the row using #SKOOLKID$0010(PRINT_A_1).
  $7552,$02 Print the column using #SKOOLKID$0010(PRINT_A_1).
  $7554,$01 Return.
N $7555 Leave the attributes on the screen alone while the markers are being
. printed.
@ $7555 label=PrintStatusPanel_PlayerOneLives
  $7555,$05 Write #N$FF to *#SKOOLKID$5C90(MASK_T).
  $755A,$07 Print eight life markers using #R$7563.
  $7561,$02 Jump to #R$7571.
N $7563 Print the character in #REGa from the status panel tiles, #REGb times.
@ $7563 label=PrintPanelTiles
  $7563,$06 Point *#SKOOLKID$5C7B(UDG) at #R$7BD0.
N $7569 The print position moves along by itself, so this prints a whole line of
. tiles.
@ $7569 label=PrintPanelTiles_Loop
  $7569,$02 Stash the tile counter and the character on the stack.
  $756B,$01 Print the character using #SKOOLKID$0010(PRINT_A_1).
  $756C,$02 Restore the character and the tile counter from the stack.
  $756E,$02 Decrease the tile counter by one and loop back to #R$7569 until it
. is zero.
  $7570,$01 Return.
N $7571 Print the life markers for player two. These are always printed, but are
. only coloured in for a two player game.
@ $7571 label=PrintStatusPanel_PlayerTwoLives
  $7571,$06 Call #R$754D for row #N$02 and column #N$17.
  $7577,$07 Print eight life markers using #R$7563.
N $757E Print the energy bar for the player.
  $757E,$06 Call #R$754D for row #N$04 and column #N$07.
  $7584,$05 Write #N$01 to *#R$7BD0(#N$7BD1), which adds a dividing mark on the
. right of the tile.
  $7589,$07 Print eight energy bar tiles using #R$7563.
N $7590 Print "KO" between the two bars, in the normal colours.
  $7590,$04 Write #N$00 to *#SKOOLKID$5C90(MASK_T).
  $7594,$03 Print "K" using #SKOOLKID$0010(PRINT_A_1).
  $7597,$03 Print "O" using #SKOOLKID$0010(PRINT_A_1).
N $759A Print the energy bar for the opponent, which is a mirror image of the
. first one.
  $759A,$05 Write #N$FF to *#SKOOLKID$5C90(MASK_T).
  $759F,$05 Write #N$80 to *#R$7BD0(#N$7BD1), which moves the dividing mark to
. the left of the tile.
  $75A4,$07 Print eight energy bar tiles using #R$7563.
N $75AB Go back to the normal colours. Every stage starts with the hit key set
. to punch.
  $75AB,$04 Write #N$00 to *#SKOOLKID$5C90(MASK_T).
  $75AF,$03 Write #N$00 to *#R$ED78.
  $75B2,$03 Call #R$ED24.
N $75B5 #R$F2D7 only prints the score of the current player, so pretend to be
. each player in turn.
  $75B5,$04 Stash *#R$F2FF on the stack.
  $75B9,$05 Write #N$01 to *#R$F2FF.
  $75BE,$03 Call #R$F2D7.
  $75C1,$07 Jump to #R$75D0 if this is a one player game.
  $75C8,$05 Write #N$02 to *#R$F2FF.
  $75CD,$03 Call #R$F2D7.
N $75D0 The scores have been printed, so go back to the current player. The high
. score comes next.
@ $75D0 label=PrintStatusPanel_HighScore
  $75D0,$04 Restore *#R$F2FF from the stack.
  $75D4,$09 Print #R$765D at row #N$01 and column #N$0D using #R$F2EC.
N $75DD Print the name of the player, who is always Oolong.
  $75DD,$06 Call #R$754D for row #N$03 and column #N$01.
  $75E3,$07 Print the first name from #R$6A40 using #SKOOLKID$0C0A(PO_MSG).
N $75EA Print the name of the opponent.
  $75EA,$06 Call #R$754D for row #N$03 and column #N$19.
  $75F0,$07 Jump to #R$75FC if *#R$F2FF isn't player one.
  $75F7,$03 Fetch *#R$F301.
  $75FA,$02 Jump to #R$75FF.
N $75FC It's the turn of player two, so use their opponent.
@ $75FC label=PrintStatusPanel_PlayerTwoOpponent
  $75FC,$03 Fetch *#R$F30C.
N $75FF #REGa holds the opponent for the current player.
@ $75FF label=PrintStatusPanel_OpponentName
  $75FF,$06 Print the matching name from #R$6A40 using #SKOOLKID$0C0A(PO_MSG).

c $7605 Initialise Fighters
@ $7605 label=InitialiseFighters
D $7605 Puts both fighters at their starting positions and draws them.
E $7605 View the equivalent code in;
. #LIST
. { #YAKFOTHER$B025 }
. { #YAKFTWO$BEC1 }
. LIST#
N $7605 The player starts on the left, facing right.
  $7605,$04 Point #REGix at #R$792C.
  $7609,$08 Put the player on the ground at the left of the screen.
  $7611,$04 Use the standing frame.
  $7615,$04 Clear all of the flags, so the player faces right.
N $7619 The opponent starts on the right, facing left.
  $7619,$04 Point #REGix at #R$7936.
  $761D,$08 Put the opponent on the ground at the right of the screen.
  $7625,$04 Use the standing frame.
  $7629,$04 Only set the flag which makes the opponent face left.
N $762D Neither fighter is in the middle of an action.
  $762D,$04 Write #N$00 to *#R$ED76.
  $7631,$03 Call #R$E6CF.
  $7634,$01 Return.

c $7635 Update High Score
@ $7635 label=UpdateHighScore
D $7635 Checks the scores of both players against the high score.
E $7635 View the equivalent code in;
. #LIST
. { #YAKFOTHER$F8E4@bank7 }
. { #YAKFTWO$D06D }
. LIST#
  $7635,$06 Call #R$763E for *#R$F304.
N $763B Carry on into the same check for player two. In a one player game this
. score is always zero, so it changes nothing.
  $763B,$03 Point #REGhl at #R$F30F.
N $763E Compare the score at #REGhl with the high score, starting with the first
. digit.
@ $763E label=UpdateHighScore_TestScore
  $763E,$03 Point #REGde at #R$765D.
  $7641,$03 Write the address of the score to *#R$7664.
  $7644,$02 Set a counter for the seven digits.
N $7646 The first digit which is different decides which score is higher.
@ $7646 label=UpdateHighScore_Loop
  $7646,$02 Compare this digit of the high score with the same digit of the
. score.
  $7648,$02 Jump to #R$764B if they are the same.
  $764A,$01 Return if the high score is higher.
N $764B Either both digits are the same, or the score has the higher one.
@ $764B label=UpdateHighScore_TestHigher
  $764B,$02 Jump to #R$7651 if the high score is lower.
  $764D,$02 Move on to the next digit of both scores.
  $764F,$02 Decrease the digit counter by one and loop back to #R$7646 until it
. is zero.
N $7651 This is a new high score. The code also gets here if the scores are the
. same, but then the copy makes no difference.
@ $7651 label=UpdateHighScore_Store
  $7651,$0B Copy all seven digits of the score to *#R$765D.
  $765C,$01 Return.

g $765D High Score
@ $765D label=HighScore
D $765D One digit in each byte.
E $765D View the equivalent data in;
. #LIST
. { #YAKFOTHER$BE39 }
. { #YAKFTWO$D148 }
. LIST#
  $765D,$07,$07

g $7664 Score Pointer
@ $7664 label=ScorePointer
D $7664 Points to the score being checked against the high score.
W $7664,$02

u $7666
B $7666,$08

b $766E Table: Screen Rows
@ $766E label=Table_ScreenRows
D $766E The screen buffer address of each pixel row which the fighters use, from
. the bottom row upwards.
E $766E View the equivalent data in;
. #LIST
. { #YAKFOTHER$6B00 }
. { #YAKFTWO$AD60 }
. LIST#
W $766E,$C0,$10

b $772E Table: Fighters
@ $772E label=Table_Fighters
D $772E Each fighter has a header, a list of actions and a list of routines. An
. action with bit 7 set uses a routine, #N$FF does nothing, and any other action
. shows a single attack frame.
E $772E View the equivalent data in;
. #LIST
. { #YAKFOTHER$BA11 }
. { #YAKFOTHER$BAFC }
. { #YAKFTWO$B33A }
. { #YAKFTWO$C127 }
. LIST#
N $772E Oolong, who is also used for Blues.
W $772E,$02 Frames: #R$7898.
  $7730,$01 Number of actions to choose from when close.
  $7731,$01 Number of actions to choose from when far away.
W $7732,$02 Action routines: #R$774D.
W $7734,$02 Collision data: #R$7940.
@ $7736 label=Fighter_Oolong_Actions
  $7736,$17,$08 Actions.
@ $774D label=Fighter_Oolong_Routines
W $774D,$02 #R$EC0C.
W $774F,$02 #R$EAA4.
W $7751,$02 #R$EADE.
W $7753,$02 #R$EAF2.
W $7755,$02 #R$EB3D.
W $7757,$02 #R$EB6F.
W $7759,$02 #R$ECA4.
W $775B,$02 #R$EB8F.
W $775D,$02 #R$EB88.
W $775F,$02 #R$EB51.
  $7761,$09
N $776A Buchu.
@ $776A label=Fighter_Buchu
W $776A,$02 Frames: #R$78C4.
  $776C,$01 Number of actions to choose from when close.
  $776D,$01 Number of actions to choose from when far away.
W $776E,$02 Action routines: #R$7777.
W $7770,$02 Collision data: #R$79F0.
  $7772,$05,$08 Actions.
@ $7777 label=Fighter_Buchu_Routines
W $7777,$02 #R$EC0C.
W $7779,$02 #R$F0D4.
  $777B,$03
N $777E Star.
@ $777E label=Fighter_Star
W $777E,$02 Frames: #R$78D0.
  $7780,$01 Number of actions to choose from when close.
  $7781,$01 Number of actions to choose from when far away.
W $7782,$02 Action routines: #R$778C.
W $7784,$02 Collision data: #R$7A20.
  $7786,$06,$08 Actions.
@ $778C label=Fighter_Star_Routines
W $778C,$02 #R$EC0C.
W $778E,$02 #R$F241.
W $7790,$02 #R$F25D.
  $7792,$0A
N $779C Nuncha.
@ $779C label=Fighter_Nuncha
W $779C,$02 Frames: #R$78E0.
  $779E,$01 Number of actions to choose from when close.
  $779F,$01 Number of actions to choose from when far away.
W $77A0,$02 Action routines: #R$77A9.
W $77A2,$02 Collision data: #R$7A60.
  $77A4,$05,$08 Actions.
@ $77A9 label=Fighter_Nuncha_Routines
W $77A9,$02 #R$EC0C.
  $77AB,$05
N $77B0 Pole.
@ $77B0 label=Fighter_Pole
W $77B0,$02 Frames: #R$78F0.
  $77B2,$01 Number of actions to choose from when close.
  $77B3,$01 Number of actions to choose from when far away.
W $77B4,$02 Action routines: #R$77BD.
W $77B6,$02 Collision data: #R$7AA0.
  $77B8,$05,$08 Actions.
@ $77BD label=Fighter_Pole_Routines
W $77BD,$02 #R$EC0C.
  $77BF,$05
N $77C4 Club.
@ $77C4 label=Fighter_Club
W $77C4,$02 Frames: #R$78FC.
  $77C6,$01 Number of actions to choose from when close.
  $77C7,$01 Number of actions to choose from when far away.
W $77C8,$02 Action routines: #R$77D1.
W $77CA,$02 Collision data: #R$7AD0.
  $77CC,$05,$08 Actions.
@ $77D1 label=Fighter_Club_Routines
W $77D1,$02 #R$EC0C.
  $77D3,$05
N $77D8 Fan.
@ $77D8 label=Fighter_Fan
W $77D8,$02 Frames: #R$7908.
  $77DA,$01 Number of actions to choose from when close.
  $77DB,$01 Number of actions to choose from when far away.
W $77DC,$02 Action routines: #R$77E5.
W $77DE,$02 Collision data: #R$7B00.
  $77E0,$05,$08 Actions.
@ $77E5 label=Fighter_Fan_Routines
W $77E5,$02 #R$EC0C.
W $77E7,$02 #R$F139.
  $77E9,$03
N $77EC Sword.
@ $77EC label=Fighter_Sword
W $77EC,$02 Frames: #R$7914.
  $77EE,$01 Number of actions to choose from when close.
  $77EF,$01 Number of actions to choose from when far away.
W $77F0,$02 Action routines: #R$77F9.
W $77F2,$02 Collision data: #R$7B30.
  $77F4,$05,$08 Actions.
@ $77F9 label=Fighter_Sword_Routines
W $77F9,$02 #R$EC0C.
  $77FB,$05
N $7800 Tonfun.
@ $7800 label=Fighter_Tonfun
W $7800,$02 Frames: #R$7920.
  $7802,$01 Number of actions to choose from when close.
  $7803,$01 Number of actions to choose from when far away.
W $7804,$02 Action routines: #R$780D.
W $7806,$02 Collision data: #R$7B60.
  $7808,$05,$08 Actions.
@ $780D label=Fighter_Tonfun_Routines
W $780D,$02 #R$EC0C.
  $780F,$05

b $7814 Controls: Sinclair Joystick
@ $7814 label=Controls_Sinclair
D $7814 Each entry starts with a port selector and the bit to test.
E $7814 View the equivalent data in;
. #LIST
. { #YAKFOTHER$DF97@bank7 }
. LIST#
  $7814,$02 The key which switches between punching and kicking.
  $7816,$02 Hit.
N $7818 Each direction also has the actions to use by itself, with a punch and
. with a kick.
  $7818,$05 Up left.
  $781D,$05 Up right.
  $7822,$05 Down left.
  $7827,$05 Down right.
  $782C,$05 Up.
  $7831,$05 Left.
  $7836,$05 Right.
  $783B,$05 Down.

b $7840 Controls: Kempston Joystick
@ $7840 label=Controls_Kempston
D $7840 Each entry starts with a port selector and the bit to test.
E $7840 View the equivalent data in;
. #LIST
. { #YAKFOTHER$DF97@bank7 }
. LIST#
  $7840,$02 The key which switches between punching and kicking.
  $7842,$02 Hit.
N $7844 Each direction also has the actions to use by itself, with a punch and
. with a kick.
  $7844,$05 Up left.
  $7849,$05 Up right.
  $784E,$05 Down left.
  $7853,$05 Down right.
  $7858,$05 Up.
  $785D,$05 Left.
  $7862,$05 Right.
  $7867,$05 Down.

g $786C Controls: Keyboard
@ $786C label=Controls_Keyboard
D $786C Each entry starts with a port selector and the bit to test. Redefining
. the keys changes this table.
E $786C View the equivalent data in;
. #LIST
. { #YAKFOTHER$DF83@bank7 }
. LIST#
  $786C,$02 The key which switches between punching and kicking.
@ $786E label=Controls_Keyboard_Hit
  $786E,$02 "HIT".
N $7870 Each direction also has the actions to use by itself, with a punch and
. with a kick.
@ $7870 label=Controls_Keyboard_Directions
  $7870,$05 Up left.
  $7875,$05 Up right.
  $787A,$05 Down left.
  $787F,$05 Down right.
  $7884,$05 Up.
  $7889,$05 Left.
  $788E,$05 Right.
  $7893,$05 Down.

b $7898 Table: Fighter Frames
@ $7898 label=Table_FighterFrames
D $7898 Pointers to the graphics for every fighter.
E $7898 View the equivalent data in;
. #LIST
. { #YAKFOTHER$BC8A }
. { #YAKFTWO$BCD9 }
. LIST#
N $7898 Oolong.
W $7898,$02 Frame #N$00: #R$8000.
W $789A,$02 Frame #N$01: #R$8175.
W $789C,$02 Frame #N$02: #R$82EA.
W $789E,$02 Frame #N$03: #R$83C9.
W $78A0,$02 Frame #N$04: #R$849E.
W $78A2,$02 Frame #N$05: #R$85A5.
W $78A4,$02 Frame #N$06: #R$86AC.
W $78A6,$02 Frame #N$07: #R$87E5.
W $78A8,$02 Frame #N$08: #R$8978.
W $78AA,$02 Frame #N$09: #R$8ABB.
W $78AC,$02 Frame #N$0A: #R$8C30.
W $78AE,$02 Frame #N$0B: #R$8D69.
W $78B0,$02 Frame #N$0C: #R$8EC0.
W $78B2,$02 Frame #N$0D: #R$8FE5.
W $78B4,$02 Frame #N$0E: #R$9164.
W $78B6,$02 Frame #N$0F: #R$929D.
W $78B8,$02 Frame #N$10: #R$93FE.
W $78BA,$02 Frame #N$11: #R$957D.
W $78BC,$02 Frame #N$12: #R$9710.
W $78BE,$02 Frame #N$13: #R$9885.
W $78C0,$02 Frame #N$14: #R$99C8.
W $78C2,$02 Frame #N$15: #R$9B87.
N $78C4 Buchu.
@ $78C4 label=Frames_Buchu
W $78C4,$02 Frame #N$00: #R$9CB6.
W $78C6,$02 Frame #N$01: #R$9E8F.
W $78C8,$02 Frame #N$02: #R$A068.
W $78CA,$02 Frame #N$03: #R$A151.
W $78CC,$02 Frame #N$04: #R$A32A.
W $78CE,$02 Frame #N$05: #R$A46D.
N $78D0 Star.
@ $78D0 label=Frames_Star
W $78D0,$02 Frame #N$00: #R$A560.
W $78D2,$02 Frame #N$01: #R$A6D5.
W $78D4,$02 Frame #N$02: #R$A84A.
W $78D6,$02 Frame #N$03: #R$A8F7.
W $78D8,$02 Frame #N$04: #R$AA6C.
W $78DA,$02 Frame #N$05: #R$ABCD.
W $78DC,$02 Frame #N$06 isn't used. #R$AD42 isn't a graphic.
W $78DE,$02 Frame #N$07: #R$AE8F.
N $78E0 Nuncha.
@ $78E0 label=Frames_Nuncha
W $78E0,$02 Frame #N$00: #R$AFB4.
W $78E2,$02 Frame #N$01: #R$B133.
W $78E4,$02 Frame #N$02: #R$B2B2.
W $78E6,$02 Frame #N$03: #R$B391.
W $78E8,$02 Frame #N$04: #R$B538.
W $78EA,$02 Frame #N$05: #R$B653.
W $78EC,$02 Frame #N$06 isn't used. #R$B7AA isn't a graphic.
W $78EE,$02 Frame #N$07 isn't used. #R$B8F6(#N$B915) isn't a graphic.
N $78F0 Pole.
@ $78F0 label=Frames_Pole
W $78F0,$02 Frame #N$00: #R$BA80.
W $78F2,$02 Frame #N$01: #R$BBF5.
W $78F4,$02 Frame #N$02: #R$BD6A.
W $78F6,$02 Frame #N$03: #R$BE3F.
W $78F8,$02 Frame #N$04: #R$BFB4.
W $78FA,$02 Frame #N$05: #R$C12B.
N $78FC Club.
@ $78FC label=Frames_Club
W $78FC,$02 Frame #N$00: #R$C2EA.
W $78FE,$02 Frame #N$01: #R$C45F.
W $7900,$02 Frame #N$02: #R$C5D4.
W $7902,$02 Frame #N$03: #R$C6B3.
W $7904,$02 Frame #N$04: #R$C836.
W $7906,$02 Frame #N$05: #R$C979.
N $7908 Fan.
@ $7908 label=Frames_Fan
W $7908,$02 Frame #N$00: #R$CA9E.
W $790A,$02 Frame #N$01: #R$CC13.
W $790C,$02 Frame #N$02: #R$CD88.
W $790E,$02 Frame #N$03: #R$CE2B.
W $7910,$02 Frame #N$04: #R$CFA0.
W $7912,$02 Frame #N$05: #R$D115.
N $7914 Sword.
@ $7914 label=Frames_Sword
W $7914,$02 Frame #N$00: #R$D28A.
W $7916,$02 Frame #N$01: #R$D409.
W $7918,$02 Frame #N$02: #R$D588.
W $791A,$02 Frame #N$03: #R$D65D.
W $791C,$02 Frame #N$04: #R$D804.
W $791E,$02 Frame #N$05: #R$D987.
N $7920 Tonfun.
@ $7920 label=Frames_Tonfun
W $7920,$02 Frame #N$00: #R$DAFE.
W $7922,$02 Frame #N$01: #R$DC87.
W $7924,$02 Frame #N$02: #R$DE10.
W $7926,$02 Frame #N$03: #R$DEE5.
W $7928,$02 Frame #N$04: #R$E06E.
W $792A,$02 Frame #N$05: #R$E209.

g $792C Player State
@ $792C label=PlayerState
D $792C Holds the position, frame and flags of the player.
E $792C View the equivalent data in;
. #LIST
. { #YAKFOTHER$BD82 }
. LIST#
  $792C,$01 Horizontal position.
  $792D,$01 Vertical position.
  $792E,$01 Steps left in the jump.
  $792F,$01 Horizontal position before lunging.
  $7930,$01 Frame.
  $7931,$01 Flags: bit 0 is facing left, bit 1 is lunging and bit 7 is
. attacking.
  $7932,$01 #N$00 for the player or #N$02 for the opponent.
W $7933,$02 Pointer into #R$EDC5.
  $7935,$01 Horizontal speed.

g $7936 Opponent State
@ $7936 label=OpponentState
D $7936 Holds the position, frame and flags of the opponent.
E $7936 View the equivalent data in;
. #LIST
. { #YAKFOTHER$BD82 }
. LIST#
  $7936,$01 Horizontal position.
  $7937,$01 Vertical position.
  $7938,$01 Steps left in the jump.
  $7939,$01 Horizontal position before lunging.
  $793A,$01 Frame.
  $793B,$01 Flags: bit 0 is facing left, bit 1 is lunging and bit 7 is
. attacking.
  $793C,$01 #N$00 for the player or #N$02 for the opponent.
W $793D,$02 Pointer into #R$EDC5.
  $793F,$01 Horizontal speed.

b $7940 Table: Collisions
@ $7940 label=Table_Collisions
D $7940 Eight bytes for each frame of every fighter, used by #R$EDD3 to see who
. has been hit.
. #TABLE(default,centre,centre)
. { =h Bytes | =h Meaning }
. { #N$00 to #N$01 | Two ranges where a high attack hits this fighter }
. { #N$02 to #N$03 | Two ranges where a middle attack hits this fighter }
. { #N$04 to #N$05 | Two ranges where a low attack hits this fighter }
. { #N$06 | Bits 4-7: attack height. Bits 0-3: heights it can't be hit at }
. { #N$07 | How far the attack reaches, compared to a normal one }
. TABLE#
. The ranges are distances in pixels. Each one is stored in a single byte, in
. steps of four pixels, with the start in bits 0-3 and the end in bits 4-7. They
. are only listed once below if both of them are the same.
E $7940 View the equivalent data in;
. #LIST
. { #YAKFOTHER$C3C6@bank0 }
. { #YAKFTWO$BE51 }
. { #YAKFTWO$C81C }
. LIST#
N $7940 Oolong.
N $7940 Frame #N$00: #R$8000.
  $7940,$02 High: #N$18 to #N$1C or #N$08 to #N$10.
  $7942,$02 Middle: #N$00 to #N$10.
  $7944,$02 Low: #N$10 to #N$14 or #N$00 to #N$04.
  $7946,$01 Attack height: none.
  $7947,$01 Reach: normal.
N $7948 Frame #N$01: #R$8175.
  $7948,$02 High: #N$18 to #N$1C or #N$08 to #N$10.
  $794A,$02 Middle: #N$04 to #N$10.
  $794C,$02 Low: #N$04 to #N$10.
  $794E,$01 Attack height: none.
  $794F,$01 Reach: normal.
N $7950 Frame #N$02: #R$82EA.
  $7950,$02 High: #N$00.
  $7952,$02 Middle: #N$00.
  $7954,$02 Low: #N$00.
  $7956,$01 Attack height: none.
  $7957,$01 Reach: normal.
N $7958 Frame #N$03: #R$83C9.
  $7958,$02 High: #N$00.
  $795A,$02 Middle: #N$00.
  $795C,$02 Low: #N$00.
  $795E,$01 Attack height: none.
  $795F,$01 Reach: normal.
N $7960 Frame #N$04: #R$849E.
  $7960,$02 High: #N$08 to #N$1C.
  $7962,$02 Middle: #N$04 to #N$14.
  $7964,$02 Low: #N$00.
  $7966,$01 Attack height: high. Can't be hit by low attacks.
  $7967,$01 Reach: normal.
N $7968 Frame #N$05: #R$85A5.
  $7968,$02 High: #N$04 to #N$1C.
  $796A,$02 Middle: #N$00 to #N$14.
  $796C,$02 Low: #N$00.
  $796E,$01 Attack height: high. Can't be hit by low attacks.
  $796F,$01 Reach: normal.
N $7970 Frame #N$06: #R$86AC.
  $7970,$02 High: #N$00.
  $7972,$02 Middle: #N$00.
  $7974,$02 Low: #N$00.
  $7976,$01 Attack height: high. Can't be hit at any height.
  $7977,$01 Reach: normal.
N $7978 Frame #N$07: #R$87E5.
  $7978,$02 High: #N$18 to #N$1C or #N$0C to #N$10.
  $797A,$02 Middle: #N$08 to #N$14.
  $797C,$02 Low: #N$0C to #N$10.
  $797E,$01 Attack height: high.
  $797F,$01 Reach: normal.
N $7980 Frame #N$08: #R$8978.
  $7980,$02 High: #N$00.
  $7982,$02 Middle: #N$08 to #N$1C.
  $7984,$02 Low: #N$14 to #N$18 or #N$00 to #N$08.
  $7986,$01 Attack height: middle. Can't be hit by high attacks.
  $7987,$01 Reach: normal.
N $7988 Frame #N$09: #R$8ABB.
  $7988,$02 High: #N$00 to #N$08.
  $798A,$02 Middle: #N$04 to #N$1C.
  $798C,$02 Low: #N$00.
  $798E,$01 Attack height: middle.
  $798F,$01 Reach: normal.
N $7990 Frame #N$0A: #R$8C30.
  $7990,$02 High: #N$00.
  $7992,$02 Middle: #N$00 to #N$18.
  $7994,$02 Low: #N$00 to #N$18.
  $7996,$01 Attack height: middle. Can't be hit by high attacks.
  $7997,$01 Reach: normal.
N $7998 Frame #N$0B: #R$8D69.
  $7998,$02 High: #N$00.
  $799A,$02 Middle: #N$00 to #N$0C.
  $799C,$02 Low: #N$00 to #N$1C.
  $799E,$01 Attack height: low. Can't be hit by high attacks.
  $799F,$01 Reach: normal.
N $79A0 Frame #N$0C: #R$8EC0.
  $79A0,$02 High: #N$00.
  $79A2,$02 Middle: #N$08 to #N$14.
  $79A4,$02 Low: #N$08 to #N$1C.
  $79A6,$01 Attack height: low. Can't be hit by high attacks.
  $79A7,$01 Reach: normal.
N $79A8 Frame #N$0D: #R$8FE5.
  $79A8,$02 High: #N$0C to #N$18.
  $79AA,$02 Middle: #N$04 to #N$14.
  $79AC,$02 Low: #N$18 to #N$1C or #N$04 to #N$08.
  $79AE,$01 Attack height: low.
  $79AF,$01 Reach: normal.
N $79B0 Frame #N$0E: #R$9164.
  $79B0,$02 High: #N$00.
  $79B2,$02 Middle: #N$08 to #N$10.
  $79B4,$02 Low: #N$00 to #N$1C.
  $79B6,$01 Attack height: high. Can't be hit by high attacks.
  $79B7,$01 Reach: #N$0C pixels shorter than normal.
N $79B8 Frame #N$0F: #R$929D.
  $79B8,$02 High: #N$00.
  $79BA,$02 Middle: #N$10 to #N$14.
  $79BC,$02 Low: #N$00 to #N$18.
  $79BE,$01 Attack height: high. Can't be hit by high attacks.
  $79BF,$01 Reach: #N$08 pixels shorter than normal.
N $79C0 Frame #N$10: #R$93FE.
  $79C0,$02 High: #N$18 to #N$1C or #N$0C to #N$10.
  $79C2,$02 Middle: #N$04 to #N$14.
  $79C4,$02 Low: #N$14 to #N$18 or #N$04 to #N$08.
  $79C6,$01 Attack height: high.
  $79C7,$01 Reach: normal.
N $79C8 Frame #N$11: #R$957D.
  $79C8,$02 High: #N$18 to #N$1C or #N$08 to #N$0C.
  $79CA,$02 Middle: #N$08 to #N$18.
  $79CC,$02 Low: #N$08 to #N$0C.
  $79CE,$01 Attack height: high.
  $79CF,$01 Reach: normal.
N $79D0 Frame #N$12: #R$9710.
  $79D0,$02 High: #N$18 to #N$1C or #N$0C to #N$10.
  $79D2,$02 Middle: #N$04 to #N$10.
  $79D4,$02 Low: #N$14 to #N$18 or #N$04 to #N$08.
  $79D6,$01 Attack height: high.
  $79D7,$01 Reach: normal.
N $79D8 Frame #N$13: #R$9885.
  $79D8,$02 High: #N$18 to #N$1C or #N$04 to #N$0C.
  $79DA,$02 Middle: #N$08 to #N$14.
  $79DC,$02 Low: #N$00.
  $79DE,$01 Attack height: high. Can't be hit by low attacks.
  $79DF,$01 Reach: normal.
N $79E0 Frame #N$14: #R$99C8.
  $79E0,$02 High: #N$04 to #N$18.
  $79E2,$02 Middle: #N$04 to #N$18.
  $79E4,$02 Low: #N$04 to #N$18.
  $79E6,$01 Attack height: none. Can't be hit at any height.
  $79E7,$01 Reach: normal.
N $79E8 Frame #N$15: #R$9B87.
  $79E8,$02 High: #N$00.
  $79EA,$02 Middle: #N$0C to #N$14.
  $79EC,$02 Low: #N$04 to #N$14.
  $79EE,$01 Attack height: none. Can't be hit by high attacks.
  $79EF,$01 Reach: normal.
N $79F0 Buchu.
N $79F0 Frame #N$00: #R$9CB6.
@ $79F0 label=Collisions_Buchu
  $79F0,$02 High: #N$00 to #N$14.
  $79F2,$02 Middle: #N$00 to #N$10.
  $79F4,$02 Low: #N$0C to #N$14 or #N$00 to #N$04.
  $79F6,$01 Attack height: none.
  $79F7,$01 Reach: normal.
N $79F8 Frame #N$01: #R$9E8F.
  $79F8,$02 High: #N$00 to #N$14.
  $79FA,$02 Middle: #N$00 to #N$10.
  $79FC,$02 Low: #N$10 to #N$18 or #N$00 to #N$04.
  $79FE,$01 Attack height: none.
  $79FF,$01 Reach: normal.
N $7A00 Frame #N$02: #R$A068.
  $7A00,$02 High: #N$00.
  $7A02,$02 Middle: #N$00.
  $7A04,$02 Low: #N$00.
  $7A06,$01 Attack height: none.
  $7A07,$01 Reach: normal.
N $7A08 Frame #N$03: #R$A151.
  $7A08,$02 High: #N$00 to #N$1C.
  $7A0A,$02 Middle: #N$00 to #N$14.
  $7A0C,$02 Low: #N$00 to #N$08.
  $7A0E,$01 Attack height: high.
  $7A0F,$01 Reach: normal.
N $7A10 Frame #N$04: #R$A32A.
  $7A10,$02 High: #N$00.
  $7A12,$02 Middle: #N$00 to #N$10.
  $7A14,$02 Low: #N$00 to #N$1C.
  $7A16,$01 Attack height: low. Can't be hit by high attacks.
  $7A17,$01 Reach: normal.
N $7A18 Frame #N$05: #R$A46D.
  $7A18,$02 High: #N$00 to #N$20.
  $7A1A,$02 Middle: #N$00.
  $7A1C,$02 Low: #N$00.
  $7A1E,$01 Attack height: high. Can't be hit by middle or low attacks.
  $7A1F,$01 Reach: #N$08 pixels further than normal.
N $7A20 Star.
N $7A20 Frame #N$00: #R$A560.
@ $7A20 label=Collisions_Star
  $7A20,$02 High: #N$08 to #N$14.
  $7A22,$02 Middle: #N$08 to #N$14.
  $7A24,$02 Low: #N$08 to #N$10.
  $7A26,$01 Attack height: none.
  $7A27,$01 Reach: normal.
N $7A28 Frame #N$01: #R$A6D5.
  $7A28,$02 High: #N$08 to #N$14.
  $7A2A,$02 Middle: #N$08 to #N$14.
  $7A2C,$02 Low: #N$14 to #N$18 or #N$08 to #N$0C.
  $7A2E,$01 Attack height: none.
  $7A2F,$01 Reach: normal.
N $7A30 Frame #N$02: #R$A84A.
  $7A30,$02 High: #N$00.
  $7A32,$02 Middle: #N$00.
  $7A34,$02 Low: #N$00.
  $7A36,$01 Attack height: none.
  $7A37,$01 Reach: normal.
N $7A38 Frame #N$03: #R$A8F7.
  $7A38,$02 High: #N$1C to #N$20 or #N$08 to #N$10.
  $7A3A,$02 Middle: #N$08 to #N$1C.
  $7A3C,$02 Low: #N$08 to #N$0C.
  $7A3E,$01 Attack height: high.
  $7A3F,$01 Reach: normal.
N $7A40 Frame #N$04: #R$AA6C.
  $7A40,$02 High: #N$04 to #N$08.
  $7A42,$02 Middle: #N$04 to #N$1C.
  $7A44,$02 Low: #N$00 to #N$04.
  $7A46,$01 Attack height: middle.
  $7A47,$01 Reach: normal.
N $7A48 Frame #N$05: #R$ABCD.
  $7A48,$02 High: #N$18 to #N$1C or #N$08 to #N$0C.
  $7A4A,$02 Middle: #N$08 to #N$10.
  $7A4C,$02 Low: #N$14 to #N$18 or #N$08 to #N$0C.
  $7A4E,$01 Attack height: none.
  $7A4F,$01 Reach: normal.
N $7A50 Frame #N$06 isn't used.
  $7A50,$02 High: #N$08 to #N$0C.
  $7A52,$02 Middle: #N$00 to #N$18.
  $7A54,$02 Low: #N$0C to #N$14.
  $7A56,$01 Attack height: none.
  $7A57,$01 Reach: normal.
N $7A58 Frame #N$07: #R$AE8F.
  $7A58,$02 High: #N$00.
  $7A5A,$02 Middle: #N$04 to #N$10.
  $7A5C,$02 Low: #N$00 to #N$18.
  $7A5E,$01 Attack height: none.
  $7A5F,$01 Reach: normal.
N $7A60 Nuncha.
N $7A60 Frame #N$00: #R$AFB4.
@ $7A60 label=Collisions_Nuncha
  $7A60,$02 High: #N$18 to #N$1C or #N$08 to #N$10.
  $7A62,$02 Middle: #N$08 to #N$1C.
  $7A64,$02 Low: #N$14 to #N$18 or #N$00 to #N$04.
  $7A66,$01 Attack height: none.
  $7A67,$01 Reach: normal.
N $7A68 Frame #N$01: #R$B133.
  $7A68,$02 High: #N$18 to #N$1C or #N$08 to #N$10.
  $7A6A,$02 Middle: #N$08 to #N$1C.
  $7A6C,$02 Low: #N$08 to #N$14.
  $7A6E,$01 Attack height: none.
  $7A6F,$01 Reach: normal.
N $7A70 Frame #N$02: #R$B2B2.
  $7A70,$02 High: #N$00.
  $7A72,$02 Middle: #N$00.
  $7A74,$02 Low: #N$00.
  $7A76,$01 Attack height: none.
  $7A77,$01 Reach: normal.
N $7A78 Frame #N$03: #R$B391.
  $7A78,$02 High: #N$08 to #N$10.
  $7A7A,$02 Middle: #N$00 to #N$14.
  $7A7C,$02 Low: #N$10 to #N$14 or #N$00 to #N$04.
  $7A7E,$01 Attack height: high.
  $7A7F,$01 Reach: #N$08 pixels further than normal.
N $7A80 Frame #N$04: #R$B538.
  $7A80,$02 High: #N$00.
  $7A82,$02 Middle: #N$04 to #N$08.
  $7A84,$02 Low: #N$00 to #N$14.
  $7A86,$01 Attack height: middle. Can't be hit by high attacks.
  $7A87,$01 Reach: normal.
N $7A88 Frame #N$05: #R$B653.
  $7A88,$02 High: #N$08 to #N$0C.
  $7A8A,$02 Middle: #N$04 to #N$10.
  $7A8C,$02 Low: #N$14 to #N$18 or #N$04 to #N$08.
  $7A8E,$01 Attack height: low.
  $7A8F,$01 Reach: normal.
N $7A90 Frame #N$06 isn't used.
  $7A90,$02 High: #N$08 to #N$10.
  $7A92,$02 Middle: #N$00 to #N$14.
  $7A94,$02 Low: #N$10 to #N$14 or #N$00 to #N$04.
  $7A96,$01 Attack height: none.
  $7A97,$01 Reach: normal.
N $7A98 Frame #N$07 isn't used.
  $7A98,$02 High: #N$08 to #N$10.
  $7A9A,$02 Middle: #N$04 to #N$18.
  $7A9C,$02 Low: #N$10 to #N$14 or #N$00 to #N$04.
  $7A9E,$01 Attack height: none.
  $7A9F,$01 Reach: normal.
N $7AA0 Pole.
N $7AA0 Frame #N$00: #R$BA80.
@ $7AA0 label=Collisions_Pole
  $7AA0,$02 High: #N$04 to #N$0C.
  $7AA2,$02 Middle: #N$04 to #N$18.
  $7AA4,$02 Low: #N$10 to #N$14 or #N$00 to #N$08.
  $7AA6,$01 Attack height: none.
  $7AA7,$01 Reach: normal.
N $7AA8 Frame #N$01: #R$BBF5.
  $7AA8,$02 High: #N$04 to #N$0C.
  $7AAA,$02 Middle: #N$04 to #N$18.
  $7AAC,$02 Low: #N$04 to #N$10.
  $7AAE,$01 Attack height: none.
  $7AAF,$01 Reach: normal.
N $7AB0 Frame #N$02: #R$BD6A.
  $7AB0,$02 High: #N$00.
  $7AB2,$02 Middle: #N$00.
  $7AB4,$02 Low: #N$00.
  $7AB6,$01 Attack height: none.
  $7AB7,$01 Reach: normal.
N $7AB8 Frame #N$03: #R$BE3F.
  $7AB8,$02 High: #N$00.
  $7ABA,$02 Middle: #N$08 to #N$14.
  $7ABC,$02 Low: #N$00 to #N$18.
  $7ABE,$01 Attack height: high. Can't be hit by high attacks.
  $7ABF,$01 Reach: normal.
N $7AC0 Frame #N$04: #R$BFB4.
  $7AC0,$02 High: #N$00.
  $7AC2,$02 Middle: #N$00 to #N$14.
  $7AC4,$02 Low: #N$00 to #N$14.
  $7AC6,$01 Attack height: middle. Can't be hit by high attacks.
  $7AC7,$01 Reach: #N$08 pixels further than normal.
N $7AC8 Frame #N$05: #R$C12B.
  $7AC8,$02 High: #N$08 to #N$0C.
  $7ACA,$02 Middle: #N$08 to #N$10.
  $7ACC,$02 Low: #N$00 to #N$18.
  $7ACE,$01 Attack height: low.
  $7ACF,$01 Reach: #N$08 pixels further than normal.
N $7AD0 Club.
N $7AD0 Frame #N$00: #R$C2EA.
@ $7AD0 label=Collisions_Club
  $7AD0,$02 High: #N$08 to #N$10.
  $7AD2,$02 Middle: #N$04 to #N$10.
  $7AD4,$02 Low: #N$10 to #N$14 or #N$04 to #N$08.
  $7AD6,$01 Attack height: none.
  $7AD7,$01 Reach: normal.
N $7AD8 Frame #N$01: #R$C45F.
  $7AD8,$02 High: #N$08 to #N$10.
  $7ADA,$02 Middle: #N$04 to #N$10.
  $7ADC,$02 Low: #N$04 to #N$14.
  $7ADE,$01 Attack height: none.
  $7ADF,$01 Reach: normal.
N $7AE0 Frame #N$02: #R$C5D4.
  $7AE0,$02 High: #N$00.
  $7AE2,$02 Middle: #N$00.
  $7AE4,$02 Low: #N$00.
  $7AE6,$01 Attack height: none.
  $7AE7,$01 Reach: normal.
N $7AE8 Frame #N$03: #R$C6B3.
  $7AE8,$02 High: #N$00.
  $7AEA,$02 Middle: #N$00 to #N$1C.
  $7AEC,$02 Low: #N$00 to #N$18.
  $7AEE,$01 Attack height: middle. Can't be hit by high attacks.
  $7AEF,$01 Reach: #N$08 pixels further than normal.
N $7AF0 Frame #N$04: #R$C836.
  $7AF0,$02 High: #N$00.
  $7AF2,$02 Middle: #N$04 to #N$18.
  $7AF4,$02 Low: #N$00 to #N$1C.
  $7AF6,$01 Attack height: low. Can't be hit by high attacks.
  $7AF7,$01 Reach: normal.
N $7AF8 Frame #N$05: #R$C979.
  $7AF8,$02 High: #N$00.
  $7AFA,$02 Middle: #N$0C to #N$14.
  $7AFC,$02 Low: #N$08 to #N$18.
  $7AFE,$01 Attack height: none. Can't be hit by high attacks.
  $7AFF,$01 Reach: normal.
N $7B00 Fan.
N $7B00 Frame #N$00: #R$CA9E.
@ $7B00 label=Collisions_Fan
  $7B00,$02 High: #N$08 to #N$10.
  $7B02,$02 Middle: #N$04 to #N$10.
  $7B04,$02 Low: #N$08 to #N$10.
  $7B06,$01 Attack height: none.
  $7B07,$01 Reach: normal.
N $7B08 Frame #N$01: #R$CC13.
  $7B08,$02 High: #N$08 to #N$10.
  $7B0A,$02 Middle: #N$04 to #N$10.
  $7B0C,$02 Low: #N$08 to #N$10.
  $7B0E,$01 Attack height: none.
  $7B0F,$01 Reach: normal.
N $7B10 Frame #N$02: #R$CD88.
  $7B10,$02 High: #N$00.
  $7B12,$02 Middle: #N$00.
  $7B14,$02 Low: #N$00.
  $7B16,$01 Attack height: none.
  $7B17,$01 Reach: normal.
N $7B18 Frame #N$03: #R$CE2B.
  $7B18,$02 High: #N$1C to #N$20 or #N$08 to #N$0C.
  $7B1A,$02 Middle: #N$08 to #N$18.
  $7B1C,$02 Low: #N$08 to #N$0C.
  $7B1E,$01 Attack height: high.
  $7B1F,$01 Reach: normal.
N $7B20 Frame #N$04: #R$CFA0.
  $7B20,$02 High: #N$04 to #N$08.
  $7B22,$02 Middle: #N$04 to #N$1C.
  $7B24,$02 Low: #N$08 to #N$0C.
  $7B26,$01 Attack height: middle.
  $7B27,$01 Reach: normal.
N $7B28 Frame #N$05: #R$D115.
  $7B28,$02 High: #N$08 to #N$10.
  $7B2A,$02 Middle: #N$04 to #N$18.
  $7B2C,$02 Low: #N$04 to #N$10.
  $7B2E,$01 Attack height: none.
  $7B2F,$01 Reach: normal.
N $7B30 Sword.
N $7B30 Frame #N$00: #R$D28A.
@ $7B30 label=Collisions_Sword
  $7B30,$02 High: #N$08 to #N$10.
  $7B32,$02 Middle: #N$04 to #N$14.
  $7B34,$02 Low: #N$10 to #N$14 or #N$04 to #N$08.
  $7B36,$01 Attack height: none.
  $7B37,$01 Reach: normal.
N $7B38 Frame #N$01: #R$D409.
  $7B38,$02 High: #N$08 to #N$10.
  $7B3A,$02 Middle: #N$04 to #N$14.
  $7B3C,$02 Low: #N$14 to #N$1C or #N$04 to #N$08.
  $7B3E,$01 Attack height: none.
  $7B3F,$01 Reach: normal.
N $7B40 Frame #N$02: #R$D588.
  $7B40,$02 High: #N$00.
  $7B42,$02 Middle: #N$00.
  $7B44,$02 Low: #N$00.
  $7B46,$01 Attack height: none.
  $7B47,$01 Reach: normal.
N $7B48 Frame #N$03: #R$D65D.
  $7B48,$02 High: #N$00.
  $7B4A,$02 Middle: #N$00 to #N$14.
  $7B4C,$02 Low: #N$00 to #N$14.
  $7B4E,$01 Attack height: high. Can't be hit by high attacks.
  $7B4F,$01 Reach: #N$08 pixels further than normal.
N $7B50 Frame #N$04: #R$D804.
  $7B50,$02 High: #N$00.
  $7B52,$02 Middle: #N$00 to #N$14.
  $7B54,$02 Low: #N$00 to #N$18.
  $7B56,$01 Attack height: middle. Can't be hit by high attacks.
  $7B57,$01 Reach: #N$08 pixels further than normal.
N $7B58 Frame #N$05: #R$D987.
  $7B58,$02 High: #N$00.
  $7B5A,$02 Middle: #N$00 to #N$14.
  $7B5C,$02 Low: #N$14 to #N$18 or #N$04 to #N$08.
  $7B5E,$01 Attack height: low. Can't be hit by high attacks.
  $7B5F,$01 Reach: #N$08 pixels further than normal.
N $7B60 Tonfun.
N $7B60 Frame #N$00: #R$DAFE.
@ $7B60 label=Collisions_Tonfun
  $7B60,$02 High: #N$08 to #N$10.
  $7B62,$02 Middle: #N$00 to #N$18.
  $7B64,$02 Low: #N$14 to #N$18 or #N$00 to #N$04.
  $7B66,$01 Attack height: none.
  $7B67,$01 Reach: normal.
N $7B68 Frame #N$01: #R$DC87.
  $7B68,$02 High: #N$08 to #N$10.
  $7B6A,$02 Middle: #N$00 to #N$18.
  $7B6C,$02 Low: #N$10 to #N$14 or #N$00 to #N$04.
  $7B6E,$01 Attack height: none.
  $7B6F,$01 Reach: normal.
N $7B70 Frame #N$02: #R$DE10.
  $7B70,$02 High: #N$00.
  $7B72,$02 Middle: #N$00.
  $7B74,$02 Low: #N$00.
  $7B76,$01 Attack height: none.
  $7B77,$01 Reach: normal.
N $7B78 Frame #N$03: #R$DEE5.
  $7B78,$02 High: #N$1C or #N$00 to #N$0C.
  $7B7A,$02 Middle: #N$04 to #N$18.
  $7B7C,$02 Low: #N$08 to #N$0C.
  $7B7E,$01 Attack height: high.
  $7B7F,$01 Reach: normal.
N $7B80 Frame #N$04: #R$E06E.
  $7B80,$02 High: #N$00.
  $7B82,$02 Middle: #N$00 to #N$18.
  $7B84,$02 Low: #N$14 to #N$18 or #N$00 to #N$08.
  $7B86,$01 Attack height: middle. Can't be hit by high attacks.
  $7B87,$01 Reach: #N$08 pixels further than normal.
N $7B88 Frame #N$05: #R$E209.
  $7B88,$02 High: #N$00.
  $7B8A,$02 Middle: #N$00 to #N$10.
  $7B8C,$02 Low: #N$14 to #N$1C or #N$00 to #N$08.
  $7B8E,$01 Attack height: low. Can't be hit by high attacks.
  $7B8F,$01 Reach: #N$08 pixels further than normal.

b $7B90 Graphics: Attack Indicator
@ $7B90 label=Graphics_AttackIndicator
D $7B90 Shows which attack the hit key makes.
E $7B90 View the equivalent data in;
. #LIST
. { #YAKFOTHER$FBDB@bank7 }
. LIST#
N $7B90 Punch.
  $7B90,$20,$08 #UDGARRAY$04,$47,$04($7B90-$7BA8-$08)(punch)
N $7BB0 Kick.
@ $7BB0 label=Graphics_AttackIndicator_Kick
  $7BB0,$20,$08 #UDGARRAY$04,$47,$04($7BB0-$7BC8-$08)(kick)

b $7BD0 Graphics: Status Panel Tiles
@ $7BD0 label=Graphics_StatusPanelTiles
D $7BD0 The energy bar, followed by the marker for a life. The second byte of
. the energy bar tile is changed for each of the bars.
  $7BD0,$08 #UDG(#PC)
L $7BD0,$08,$02

b $7BE0 Graphics: Projectile Tiles
@ $7BE0 label=Graphics_ProjectileTiles
D $7BE0 The fan and two star frames, followed by the mark shown where a hit
. lands.
E $7BE0 View the equivalent data in;
. #LIST
. { #YAKFOTHER$B921 }
. { #YAKFOTHER$DF4B@bank7 }
. { #YAKFTWO$8961 }
. LIST#
  $7BE0,$08 #UDG(#PC)
@ $7BE8 label=Graphics_ProjectileTiles_FirstStar
  $7BE8,$08 #UDG(#PC)
@ $7BF0 label=Graphics_ProjectileTiles_SecondStar
  $7BF0,$08 #UDG(#PC)
@ $7BF8 label=Graphics_ProjectileTiles_HitMark
  $7BF8,$08 #UDG(#PC)

g $7C00 Fighter Buffers
@ $7C00 label=FighterBuffers
D $7C00 Each fighter is drawn over a copy of the backdrop here before going to
. the screen. There are #N$40 rows of #N$08 bytes in each buffer.
N $7C00 The fighter which is drawn first.
  $7C00,$0200,$08
N $7E00 The fighter which is drawn on top.
@ $7E00 label=FighterBuffers_Front
  $7E00,$0200,$08

b $8000 Graphics: Oolong
@ $8000 label=Graphics_Oolong
D $8000 Each row of a frame has its mask bytes, then its graphic bytes.
E $8000 View the equivalent data in;
. #LIST
. { #YAKFOTHER$8100 }
. LIST#
N $8000 Frame #N$00.
  $8000,$01 Height.
  $8001,$01 Width in bytes.
  $8002,$01 First row to draw on.
  $8003,$0172,$0A
. #UDGARRAY$05,$47,,$0A($8008-$814C-$01-$50){,,$50,$4A}(oolong-1)
N $8175 Frame #N$01.
@ $8175 label=Graphics_Oolong_FrameOne
  $8175,$01 Height.
  $8176,$01 Width in bytes.
  $8177,$01 First row to draw on.
  $8178,$0172,$0A
. #UDGARRAY$05,$47,,$0A($817D-$82C1-$01-$50){,,$50,$4A}(oolong-2)
N $82EA Frame #N$02.
@ $82EA label=Graphics_Oolong_FrameTwo
  $82EA,$01 Height.
  $82EB,$01 Width in bytes.
  $82EC,$01 First row to draw on.
  $82ED,$DC,$0A #UDGARRAY$05,$47,,$0A($82F2-$8396-$01-$50){,,$50,$2C}(oolong-3)
N $83C9 Frame #N$03.
@ $83C9 label=Graphics_Oolong_FrameThree
  $83C9,$01 Height.
  $83CA,$01 Width in bytes.
  $83CB,$01 First row to draw on.
  $83CC,$D2,$0A #UDGARRAY$05,$47,,$0A($83D1-$8475-$01-$50){,,$50,$2A}(oolong-4)
N $849E Frame #N$04.
@ $849E label=Graphics_Oolong_FrameFour
  $849E,$01 Height.
  $849F,$01 Width in bytes.
  $84A0,$01 First row to draw on.
  $84A1,$0104,$0A
. #UDGARRAY$05,$47,,$0A($84A6-$859A-$01-$50){,,$50,$34}(oolong-5)
N $85A5 Frame #N$05.
@ $85A5 label=Graphics_Oolong_FrameFive
  $85A5,$01 Height.
  $85A6,$01 Width in bytes.
  $85A7,$01 First row to draw on.
  $85A8,$0104,$0A
. #UDGARRAY$05,$47,,$0A($85AD-$86A1-$01-$50){,,$50,$34}(oolong-6)
N $86AC Frame #N$06.
@ $86AC label=Graphics_Oolong_FrameSix
  $86AC,$01 Height.
  $86AD,$01 Width in bytes.
  $86AE,$01 First row to draw on.
  $86AF,$0136,$0A
. #UDGARRAY$05,$47,,$0A($86B4-$87A8-$01-$50){,,$50,$3E}(oolong-7)
N $87E5 Frame #N$07.
@ $87E5 label=Graphics_Oolong_FrameSeven
  $87E5,$01 Height.
  $87E6,$01 Width in bytes.
  $87E7,$01 First row to draw on.
  $87E8,$0190,$0A
. #UDGARRAY$05,$47,,$0A($87ED-$8931-$01-$50){,,$50,$50}(oolong-8)
N $8978 Frame #N$08.
@ $8978 label=Graphics_Oolong_FrameEight
  $8978,$01 Height.
  $8979,$01 Width in bytes.
  $897A,$01 First row to draw on.
  $897B,$0140,$0A
. #UDGARRAY$05,$47,,$0A($8980-$8A74-$01-$50){,,$50,$40}(oolong-9)
N $8ABB Frame #N$09.
@ $8ABB label=Graphics_Oolong_FrameNine
  $8ABB,$01 Height.
  $8ABC,$01 Width in bytes.
  $8ABD,$01 First row to draw on.
  $8ABE,$0172,$0A
. #UDGARRAY$05,$47,,$0A($8AC3-$8C07-$01-$50){,,$50,$4A}(oolong-10)
N $8C30 Frame #N$0A.
@ $8C30 label=Graphics_Oolong_FrameTen
  $8C30,$01 Height.
  $8C31,$01 Width in bytes.
  $8C32,$01 First row to draw on.
  $8C33,$0136,$0A
. #UDGARRAY$05,$47,,$0A($8C38-$8D2C-$01-$50){,,$50,$3E}(oolong-11)
N $8D69 Frame #N$0B.
@ $8D69 label=Graphics_Oolong_FrameEleven
  $8D69,$01 Height.
  $8D6A,$01 Width in bytes.
  $8D6B,$01 First row to draw on.
  $8D6C,$0154,$0A
. #UDGARRAY$05,$47,,$0A($8D71-$8EB5-$01-$50){,,$50,$44}(oolong-12)
N $8EC0 Frame #N$0C.
@ $8EC0 label=Graphics_Oolong_FrameTwelve
  $8EC0,$01 Height.
  $8EC1,$01 Width in bytes.
  $8EC2,$01 First row to draw on.
  $8EC3,$0122,$0A
. #UDGARRAY$05,$47,,$0A($8EC8-$8FBC-$01-$50){,,$50,$3A}(oolong-13)
N $8FE5 Frame #N$0D.
@ $8FE5 label=Graphics_Oolong_FrameThirteen
  $8FE5,$01 Height.
  $8FE6,$01 Width in bytes.
  $8FE7,$01 First row to draw on.
  $8FE8,$017C,$0A
. #UDGARRAY$05,$47,,$0A($8FED-$9131-$01-$50){,,$50,$4C}(oolong-14)
N $9164 Frame #N$0E.
@ $9164 label=Graphics_Oolong_FrameFourteen
  $9164,$01 Height.
  $9165,$01 Width in bytes.
  $9166,$01 First row to draw on.
  $9167,$0136,$0A
. #UDGARRAY$05,$47,,$0A($916C-$9260-$01-$50){,,$50,$3E}(oolong-15)
N $929D Frame #N$0F.
@ $929D label=Graphics_Oolong_FrameFifteen
  $929D,$01 Height.
  $929E,$01 Width in bytes.
  $929F,$01 First row to draw on.
  $92A0,$015E,$0A
. #UDGARRAY$05,$47,,$0A($92A5-$93E9-$01-$50){,,$50,$46}(oolong-16)
N $93FE Frame #N$10.
@ $93FE label=Graphics_Oolong_FrameSixteen
  $93FE,$01 Height.
  $93FF,$01 Width in bytes.
  $9400,$01 First row to draw on.
  $9401,$017C,$0A
. #UDGARRAY$05,$47,,$0A($9406-$954A-$01-$50){,,$50,$4C}(oolong-17)
N $957D Frame #N$11.
@ $957D label=Graphics_Oolong_FrameSeventeen
  $957D,$01 Height.
  $957E,$01 Width in bytes.
  $957F,$01 First row to draw on.
  $9580,$0190,$0A
. #UDGARRAY$05,$47,,$0A($9585-$96C9-$01-$50){,,$50,$50}(oolong-18)
N $9710 Frame #N$12.
@ $9710 label=Graphics_Oolong_FrameEighteen
  $9710,$01 Height.
  $9711,$01 Width in bytes.
  $9712,$01 First row to draw on.
  $9713,$0172,$0A
. #UDGARRAY$05,$47,,$0A($9718-$985C-$01-$50){,,$50,$4A}(oolong-19)
N $9885 Frame #N$13.
@ $9885 label=Graphics_Oolong_FrameNineteen
  $9885,$01 Height.
  $9886,$01 Width in bytes.
  $9887,$01 First row to draw on.
  $9888,$0140,$0A
. #UDGARRAY$05,$47,,$0A($988D-$9981-$01-$50){,,$50,$40}(oolong-20)
N $99C8 Frame #N$14.
@ $99C8 label=Graphics_Oolong_FrameTwenty
  $99C8,$01 Height.
  $99C9,$01 Width in bytes.
  $99CA,$01 First row to draw on.
  $99CB,$01BC,$0C
. #UDGARRAY$06,$47,,$0C($99D1-$9B56-$01-$60){,,$60,$4A}(oolong-21)
N $9B87 Frame #N$15.
@ $9B87 label=Graphics_Oolong_FrameTwentyOne
  $9B87,$01 Height.
  $9B88,$01 Width in bytes.
  $9B89,$01 First row to draw on.
  $9B8A,$012C,$0A
. #UDGARRAY$05,$47,,$0A($9B8F-$9C83-$01-$50){,,$50,$3C}(oolong-22)

b $9CB6 Graphics: Buchu
@ $9CB6 label=Graphics_Buchu
D $9CB6 Each row of a frame has its mask bytes, then its graphic bytes.
E $9CB6 View the equivalent data in;
. #LIST
. { #YAKFOTHER$C000@bank3 }
. LIST#
N $9CB6 Frame #N$00.
  $9CB6,$01 Height.
  $9CB7,$01 Width in bytes.
  $9CB8,$01 First row to draw on.
  $9CB9,$01D6,$0A #UDGARRAY$05,$47,,$0A($9CBE-$9E52-$01-$50){,,$50,$5E}(buchu-1)
N $9E8F Frame #N$01.
@ $9E8F label=Graphics_Buchu_FrameOne
  $9E8F,$01 Height.
  $9E90,$01 Width in bytes.
  $9E91,$01 First row to draw on.
  $9E92,$01D6,$0A #UDGARRAY$05,$47,,$0A($9E97-$A02B-$01-$50){,,$50,$5E}(buchu-2)
N $A068 Frame #N$02.
@ $A068 label=Graphics_Buchu_FrameTwo
  $A068,$01 Height.
  $A069,$01 Width in bytes.
  $A06A,$01 First row to draw on.
  $A06B,$E6,$0A #UDGARRAY$05,$47,,$0A($A070-$A114-$01-$50){,,$50,$2E}(buchu-3)
N $A151 Frame #N$03.
@ $A151 label=Graphics_Buchu_FrameThree
  $A151,$01 Height.
  $A152,$01 Width in bytes.
  $A153,$01 First row to draw on.
  $A154,$01D6,$0A #UDGARRAY$05,$47,,$0A($A159-$A2ED-$01-$50){,,$50,$5E}(buchu-4)
N $A32A Frame #N$04.
@ $A32A label=Graphics_Buchu_FrameFour
  $A32A,$01 Height.
  $A32B,$01 Width in bytes.
  $A32C,$01 First row to draw on.
  $A32D,$0140,$0A #UDGARRAY$05,$47,,$0A($A332-$A426-$01-$50){,,$50,$40}(buchu-5)
N $A46D Frame #N$05.
@ $A46D label=Graphics_Buchu_FrameFive
  $A46D,$01 Height.
  $A46E,$01 Width in bytes.
  $A46F,$01 First row to draw on.
  $A470,$F0,$0C #UDGARRAY$06,$47,,$0C($A476-$A53B-$01-$60){,,$60,$28}(buchu-6)

b $A560 Graphics: Star
@ $A560 label=Graphics_Star
D $A560 Each row of a frame has its mask bytes, then its graphic bytes.
E $A560 View the equivalent data in;
. #LIST
. { #YAKFOTHER$C8AA@bank3 }
. LIST#
N $A560 Frame #N$00.
  $A560,$01 Height.
  $A561,$01 Width in bytes.
  $A562,$01 First row to draw on.
  $A563,$0172,$0A #UDGARRAY$05,$47,,$0A($A568-$A6AC-$01-$50){,,$50,$4A}(star-1)
N $A6D5 Frame #N$01.
@ $A6D5 label=Graphics_Star_FrameOne
  $A6D5,$01 Height.
  $A6D6,$01 Width in bytes.
  $A6D7,$01 First row to draw on.
  $A6D8,$0172,$0A #UDGARRAY$05,$47,,$0A($A6DD-$A821-$01-$50){,,$50,$4A}(star-2)
N $A84A Frame #N$02.
@ $A84A label=Graphics_Star_FrameTwo
  $A84A,$01 Height.
  $A84B,$01 Width in bytes.
  $A84C,$01 First row to draw on.
  $A84D,$AA,$0A #UDGARRAY$05,$47,,$0A($A852-$A8F6-$01-$50){,,$50,$22}(star-3)
N $A8F7 Frame #N$03.
@ $A8F7 label=Graphics_Star_FrameThree
  $A8F7,$01 Height.
  $A8F8,$01 Width in bytes.
  $A8F9,$01 First row to draw on.
  $A8FA,$0172,$0A #UDGARRAY$05,$47,,$0A($A8FF-$AA43-$01-$50){,,$50,$4A}(star-4)
N $AA6C Frame #N$04.
@ $AA6C label=Graphics_Star_FrameFour
  $AA6C,$01 Height.
  $AA6D,$01 Width in bytes.
  $AA6E,$01 First row to draw on.
  $AA6F,$015E,$0A #UDGARRAY$05,$47,,$0A($AA74-$ABB8-$01-$50){,,$50,$46}(star-5)
N $ABCD Frame #N$05.
@ $ABCD label=Graphics_Star_FrameFive
  $ABCD,$01 Height.
  $ABCE,$01 Width in bytes.
  $ABCF,$01 First row to draw on.
  $ABD0,$0172,$0A #UDGARRAY$05,$47,,$0A($ABD5-$AD19-$01-$50){,,$50,$4A}(star-6)

t $AD42 Table: Messaging
@ $AD42 label=Table_Messaging
D $AD42 The messages printed by #R$B8F0. Bit 7 is set on the last character of
. each one.
E $AD42 View the equivalent data in;
. #LIST
. { #YAKFOTHER$D08C@bank3 }
. { #YAKFOTHER$DCC1@bank7 }
. { #YAKFOTHER$DE3C@bank7 }
. { #YAKFOTHER$F70F@bank7 }
. { #YAKFTWO$B29D }
. { #YAKFTWO$B3B3 }
. LIST#
B $AD42,$01 None.
N $AD43 Message ID: #N$00.
@ $AD43 label=Messaging_1UpStart
B $AD43,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AD46,$13,$12:$01 "#STR(#PC)".
N $AD59 Message ID: #N$01.
@ $AD59 label=Messaging_2UpStart
B $AD59,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AD5C,$13,$12:$01 "#STR(#PC)".
N $AD6F Message ID: #N$02.
@ $AD6F label=Messaging_Keyboard
B $AD6F,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AD72,$0B,$0A:$01 "#STR(#PC)".
N $AD7D Message ID: #N$03.
@ $AD7D label=Messaging_KempstonJoystick
B $AD7D,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AD80,$14,$13:$01 "#STR(#PC)".
N $AD94 Message ID: #N$04.
@ $AD94 label=Messaging_SinclairJoystick
B $AD94,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AD97,$14,$13:$01 "#STR(#PC)".
N $ADAB Message ID: #N$05.
@ $ADAB label=Messaging_RedefineKeys
B $ADAB,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $ADAE,$10,$0F:$01 "#STR(#PC)".
N $ADBE Message ID: #N$06.
@ $ADBE label=Messaging_Copyright
B $ADBE,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $ADC1,$1E,$1D:$01 "#STR(#PC)".
N $ADDF Message ID: #N$07.
@ $ADDF label=Messaging_UpLeft
  $ADDF,$07,$06:$01 "#STR(#PC)".
N $ADE6 Message ID: #N$08.
@ $ADE6 label=Messaging_UpRight
  $ADE6,$08,$07:$01 "#STR(#PC)".
N $ADEE Message ID: #N$09.
@ $ADEE label=Messaging_DownLeft
  $ADEE,$09,$08:$01 "#STR(#PC)".
N $ADF7 Message ID: #N$0A.
@ $ADF7 label=Messaging_DownRight
  $ADF7,$0A,$09:$01 "#STR(#PC)".
N $AE01 Message ID: #N$0B.
@ $AE01 label=Messaging_Up
  $AE01,$02,$01:$01 "#STR(#PC)".
N $AE03 Message ID: #N$0C.
@ $AE03 label=Messaging_Left
  $AE03,$04,$03:$01 "#STR(#PC)".
N $AE07 Message ID: #N$0D.
@ $AE07 label=Messaging_Right
  $AE07,$05,$04:$01 "#STR(#PC)".
N $AE0C Message ID: #N$0E.
@ $AE0C label=Messaging_Down
  $AE0C,$04,$03:$01 "#STR(#PC)".
N $AE10 Message ID: #N$0F.
@ $AE10 label=Messaging_Hit
  $AE10,$03,$02:$01 "#STR(#PC)".
N $AE13 Message ID: #N$10.
@ $AE13 label=Messaging_Player
B $AE13,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AE16,$07,$06:$01 "#STR(#PC)".
N $AE1D Message ID: #N$11.
@ $AE1D label=Messaging_Stage
B $AE1D,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AE20,$06,$05:$01 "#STR(#PC)".
N $AE26 Message ID: #N$12.
@ $AE26 label=Messaging_1Up
B $AE26,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AE29,$03,$02:$01 "#STR(#PC)".
N $AE2C Message ID: #N$13.
@ $AE2C label=Messaging_HiScore
B $AE2C,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AE2F,$08,$07:$01 "#STR(#PC)".
N $AE37 Message ID: #N$14.
@ $AE37 label=Messaging_2Up
B $AE37,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AE3A,$03,$02:$01 "#STR(#PC)".
N $AE3D Message ID: #N$15.
@ $AE3D label=Messaging_GameOver
B $AE3D,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AE40,$09,$08:$01 "#STR(#PC)".
N $AE49 Message ID: #N$16.
@ $AE49 label=Messaging_YieArKungFu
B $AE49,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AE4C,$0E,$0D:$01 "#STR(#PC)".
N $AE5A Message ID: #N$17.
@ $AE5A label=Messaging_PressKeyFor
B $AE5A,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
  $AE5D,$0D,$0C:$01 "#STR(#PC)".
N $AE6A These two bytes come after the last message, and aren't used.
B $AE6A,$02

b $AE6C Table: Points
@ $AE6C label=Table_Points
D $AE6C The points for each attack, as two digits (thousands and hundreds).
. #R$F290 reads this from #R$AE6E, for frame #N$04 onwards.
E $AE6C View the equivalent data in;
. #LIST
. { #YAKFOTHER$C482@bank0 }
. { #YAKFOTHER$D08C@bank3 }
. LIST#
  $AE6C,$02
@ $AE6E label=Table_Points_Attacks
  $AE6E,$02 Frame #N$04 (#R$849E): 2000 points.
  $AE70,$02 Frame #N$05 (#R$85A5): 2000 points.
  $AE72,$02 Frame #N$06 (#R$86AC): 1500 points.
  $AE74,$02 Frame #N$07 (#R$87E5): 1000 points.
  $AE76,$02 Frame #N$08 (#R$8978): 500 points.
  $AE78,$02 Frame #N$09 (#R$8ABB): 500 points.
  $AE7A,$02 Frame #N$0A (#R$8C30): 500 points.
  $AE7C,$02 Frame #N$0B (#R$8D69): 1500 points.
  $AE7E,$02 Frame #N$0C (#R$8EC0): 1000 points.
  $AE80,$02 Frame #N$0D (#R$8FE5): 500 points.
  $AE82,$02 Frame #N$0E (#R$9164): 1500 points.
  $AE84,$02 Frame #N$0F (#R$929D): 1000 points.
  $AE86,$02 Frame #N$10 (#R$93FE): 500 points.
  $AE88,$02 Frame #N$11 (#R$957D): 1500 points.
  $AE8A,$02 Frame #N$12 (#R$9710): 1500 points.
  $AE8C,$02 Frame #N$13 (#R$9885): 1000 points.
  $AE8E,$01

b $AE8F Graphics: Star Low Throw
@ $AE8F label=Graphics_StarLowThrow
D $AE8F The last frame for #R$A560(Star).
E $AE8F View the equivalent data in;
. #LIST
. { #YAKFOTHER$D1D9@bank3 }
. LIST#
N $AE8F Frame #N$07.
  $AE8F,$01 Height.
  $AE90,$01 Width in bytes.
  $AE91,$01 First row to draw on.
  $AE92,$0122,$0A #UDGARRAY$05,$47,,$0A($AE97-$AF8B-$01-$50){,,$50,$3A}(star-8)

b $AFB4 Graphics: Nuncha
@ $AFB4 label=Graphics_Nuncha
D $AFB4 Each row of a frame has its mask bytes, then its graphic bytes.
E $AFB4 View the equivalent data in;
. #LIST
. { #YAKFOTHER$D2FE@bank3 }
. LIST#
N $AFB4 Frame #N$00.
  $AFB4,$01 Height.
  $AFB5,$01 Width in bytes.
  $AFB6,$01 First row to draw on.
  $AFB7,$017C,$0A
. #UDGARRAY$05,$47,,$0A($AFBC-$B100-$01-$50){,,$50,$4C}(nuncha-1)
N $B133 Frame #N$01.
@ $B133 label=Graphics_Nuncha_FrameOne
  $B133,$01 Height.
  $B134,$01 Width in bytes.
  $B135,$01 First row to draw on.
  $B136,$017C,$0A
. #UDGARRAY$05,$47,,$0A($B13B-$B27F-$01-$50){,,$50,$4C}(nuncha-2)
N $B2B2 Frame #N$02.
@ $B2B2 label=Graphics_Nuncha_FrameTwo
  $B2B2,$01 Height.
  $B2B3,$01 Width in bytes.
  $B2B4,$01 First row to draw on.
  $B2B5,$DC,$0A #UDGARRAY$05,$47,,$0A($B2BA-$B35E-$01-$50){,,$50,$2C}(nuncha-3)
N $B391 Frame #N$03.
@ $B391 label=Graphics_Nuncha_FrameThree
  $B391,$01 Height.
  $B392,$01 Width in bytes.
  $B393,$01 First row to draw on.
  $B394,$01A4,$0C
. #UDGARRAY$06,$47,,$0C($B39A-$B51F-$01-$60){,,$60,$46}(nuncha-4)
N $B538 Frame #N$04.
@ $B538 label=Graphics_Nuncha_FrameFour
  $B538,$01 Height.
  $B539,$01 Width in bytes.
  $B53A,$01 First row to draw on.
  $B53B,$0118,$0A
. #UDGARRAY$05,$47,,$0A($B540-$B634-$01-$50){,,$50,$38}(nuncha-5)
N $B653 Frame #N$05.
@ $B653 label=Graphics_Nuncha_FrameFive
  $B653,$01 Height.
  $B654,$01 Width in bytes.
  $B655,$01 First row to draw on.
  $B656,$0154,$0A
. #UDGARRAY$05,$47,,$0A($B65B-$B79F-$01-$50){,,$50,$44}(nuncha-6)

c $B7AA Title Screen
@ $B7AA label=TitleScreen
D $B7AA Prints the menu, then waits for the player to choose a control method,
. redefine the keys or start a game.
E $B7AA View the equivalent code in;
. #LIST
. { #YAKFOTHER$A991 }
. { #YAKFOTHER$B34C }
. { #YAKFOTHER$DAF4@bank3 }
. { #YAKFTWO$B4C6 }
. LIST#
N $B7AA #UDGTABLE
. { #BOOT#SCR$02(title-screen)#POPS }
. UDGTABLE#
  $B7AA,$06 Write #R$6AA0 to *#SKOOLKID$5C63(STKBOT).
  $B7B0,$03 Set the stack pointer to #R$6B00.
  $B7B3,$06 Point *#SKOOLKID$5C7B(UDG) at #R$7B90.
  $B7B9,$08 Write #COLOUR$07 to *#SKOOLKID$5C8D(ATTR_P) and
. *#SKOOLKID$5C8F(ATTR_T).
  $B7C1,$03 Call #R$B9E1.
  $B7C4,$03 Call #R$B860.
N $B7C7 Print the title screen menu items.
  $B7C7,$02 There are #N$06 menu items, set a counter using #REGb.
  $B7C9,$01 #REGa=#N$00 (the first messaging ID in the table).
N $B7CA Each message holds its own print position, so they only need to be
. printed in order.
@ $B7CA label=TitleScreenMessaging_Loop
  $B7CA,$02 Stash the message ID and the message count on the stack.
  $B7CC,$03 Print the current message to the screen using #R$B8F0.
  $B7CF,$02 Restore the message count and the message ID from the stack.
  $B7D1,$01 Move onto the next message ID.
  $B7D2,$02 Decrease the message counter by one and loop back to #R$B7CA until
. the message counter is zero.
N $B7D4 Handle the menu. This keeps going round until a game starts or the keys
. are redefined.
@ $B7D4 label=TitleScreen_Menu
  $B7D4,$03 Call #R$B86F.
  $B7D7,$03 Call #R$B882.
  $B7DA,$04 Jump to #R$B816 if "1" was pressed.
  $B7DE,$04 Jump to #R$B81A if "2" was pressed.
  $B7E2,$04 Jump to #R$B822 if "6" was pressed.
  $B7E6,$04 Jump to #R$B7F4 if "3" wasn't pressed.
N $B7EA Use the keyboard. Each control method needs the position of its menu
. item, its control table and the port to read.
  $B7EA,$03 Point #REGhl at #N$5944 (attribute buffer).
  $B7ED,$03 Point #REGde at #R$786C.
  $B7F0,$02 Use port #N$FE.
  $B7F2,$02 Jump to #R$B80A.
N $B7F4 Try the next control method.
@ $B7F4 label=TitleScreen_TestKempston
  $B7F4,$04 Jump to #R$B802 if "4" wasn't pressed.
  $B7F8,$03 Point #REGhl at #N$5984 (attribute buffer).
  $B7FB,$03 Point #REGde at #R$7840.
  $B7FE,$02 Use port #N$1F.
  $B800,$02 Jump to #R$B80A.
N $B802 The only key left is "5". A Sinclair joystick is read as if it was part
. of the keyboard, so it uses the same port.
@ $B802 label=TitleScreen_Sinclair
  $B802,$03 Point #REGhl at #N$59C4 (attribute buffer).
  $B805,$03 Point #REGde at #R$7814.
  $B808,$02 Use port #N$FE.
N $B80A Keep the selected control method, then go back to the menu.
@ $B80A label=TitleScreen_StoreControls
  $B80A,$03 Write the position of the menu item to *#R$B8F6.
  $B80D,$04 Write the address of the control table to *#R$ED73.
  $B811,$03 Write the port to *#R$ED72.
  $B814,$02 Jump to #R$B7D4.

c $B816 Start One Player Game
@ $B816 label=StartOnePlayerGame
D $B816 Sets the number of players to one, then starts the game.
E $B816 View the equivalent code in;
. #LIST
. { #YAKFOTHER$B34C }
. { #YAKFTWO$B4E4 }
. LIST#
  $B816,$02 Set the number of players to #N$01.
  $B818,$02 Jump to #R$B81C.

c $B81A Start Two Player Game
@ $B81A label=StartTwoPlayerGame
D $B81A Sets the number of players to two, then starts the game.
E $B81A View the equivalent code in;
. #LIST
. { #YAKFOTHER$B34C }
. { #YAKFTWO$B4E4 }
. LIST#
  $B81A,$02 Set the number of players to #N$02.
N $B81C A one player game joins here too, with its own number of players.
@ $B81C label=StartTwoPlayerGame_StorePlayers
  $B81C,$03 Write the number of players to *#R$F2FE.
  $B81F,$03 Jump to #R$731C.

c $B822 Redefine Keys
@ $B822 label=RedefineKeys
D $B822 Asks for a key for each direction and for hit, and stores them in
. #R$786C.
E $B822 View the equivalent code in;
. #LIST
. { #YAKFOTHER$F7F8@bank7 }
. LIST#
N $B822 #UDGTABLE
. { #BOOT#SIM(start=$B822,stop=$B8A7,execint=$01)#SCR$02(redefine-keys)#POPS }
. UDGTABLE#
  $B822,$03 Call #R$B9E1.
  $B825,$03 Call #R$B860.
  $B828,$05 Print #R$AE5A using #R$B8F0.
N $B82D The directions come first. Each one has five bytes in the table, but
. only the port and the bit change.
  $B82D,$03 Point #REGhl at the first direction, at #R$7870.
  $B830,$02 Set a counter for the eight directions.
N $B832 Ask for the directions one at a time, in the same order as the table.
@ $B832 label=RedefineKeys_Loop
  $B832,$02 Stash the direction counter and the table position on the stack.
  $B834,$03 Call #R$B893.
N $B837 The names of the directions are messages #N$07 to #N($0E), so the
. message ID can be worked out from the counter.
  $B837,$06 Print the name of this direction using #R$B8F0.
  $B83D,$03 Call #R$B8A7.
  $B840,$01 Restore the table position from the stack.
  $B841,$03 Write the port and the bit for the new key to the table.
  $B844,$01 Restore the direction counter from the stack.
  $B845,$04 Move on to the next direction in the table.
  $B849,$03 Decrease the direction counter by one and loop back to #R$B832 until
. it is zero.
N $B84C Lastly, ask for the hit key.
  $B84C,$03 Call #R$B893.
  $B84F,$05 Print #R$AE10 using #R$B8F0.
  $B854,$03 Call #R$B8A7.
  $B857,$06 Write the port and the bit for the new key to *#R$786E.
  $B85D,$03 Jump to #R$B7AA.

c $B860 Print Title Screen Header And Footer
@ $B860 label=PrintTitleHeaderAndFooter
D $B860 Prints the name of the game at the top of the screen, and the copyright
. message at the bottom.
  $B860,$05 Select the main screen using #SKOOLKID$1601(CHAN_OPEN).
  $B865,$05 Print #R$AE49 using #R$B8F0.
  $B86A,$05 Print #R$ADBE using #R$B8F0.

c $B86F Highlight Controls
@ $B86F label=HighlightControls
D $B86F Makes the selected control method flash in the menu.
N $B86F First, stop whichever one is flashing now.
  $B86F,$03 Point #REGhl at #N$5944 (attribute buffer).
  $B872,$03 The control methods are two rows apart in the menu.
  $B875,$02 Set a counter for the three control methods.
N $B877 Reset all three, so there's no need to know which one was flashing.
@ $B877 label=HighlightControls_Loop
  $B877,$02 Write #COLOUR$07 to *#REGhl.
  $B879,$01 Move down to the next control method.
  $B87A,$02 Decrease the counter by one and loop back to #R$B877 until it is
. zero.
  $B87C,$05 Write #COLOUR$87 to the address held by *#R$B8F6.
  $B881,$01 Return.

c $B882 Read Menu Key
@ $B882 label=ReadMenuKey
D $B882 Waits for one of the menu keys, "1" to "6".
R $B882 O:A The key which was pressed
E $B882 View the equivalent code in;
. #LIST
. { #YAKFOTHER$AA6C }
. LIST#
  $B882,$04 Write #N$00 to *#SKOOLKID$5C08(LAST_K).
N $B886 Keep looking until one of the menu keys is pressed. Anything else is
. ignored.
@ $B886 label=ReadMenuKey_Loop
  $B886,$01 Wait for the next frame, when the ROM reads the keyboard.
  $B887,$03 Fetch *#SKOOLKID$5C08(LAST_K).
  $B88A,$04 Jump back to #R$B886 if the key is lower than "1".
  $B88E,$04 Jump back to #R$B886 if the key is higher than "6".
  $B892,$01 Return.

c $B893 Clear Key Prompt
@ $B893 label=ClearKeyPrompt
D $B893 Blanks out the prompt, then moves the print position back to its start.
  $B893,$03 Call #R$B89D.
  $B896,$02 Set a counter for #N$0F spaces.
N $B898 The spaces cover any control name and key which are already there.
@ $B898 label=ClearKeyPrompt_Loop
  $B898,$03 Print a space using #SKOOLKID$0010(PRINT_A_1).
  $B89B,$02 Decrease the space counter by one and loop back to #R$B898 until it
. is zero.
N $B89D This is called to begin with, and then the code runs into it again to
. finish.
@ $B89D label=ClearKeyPrompt_SetPosition
  $B89D,$09 Set the print position to row #N$0B and column #N$0C using
. #SKOOLKID$0010(PRINT_A_1).
  $B8A6,$01 Return.

c $B8A7 Read New Key
@ $B8A7 label=ReadNewKey
D $B8A7 Waits for a key which can be used as a control, then prints it.
R $B8A7 O:B Port selector for the key
R $B8A7 O:C Bit for the key
E $B8A7 View the equivalent code in;
. #LIST
. { #YAKFOTHER$F687@bank7 }
. { #YAKFOTHER$F6A1@bank7 }
. LIST#
  $B8A7,$03 Call #SKOOLKID$028E(KEY_SCAN).
N $B8AA The ROM numbers the keys downwards from #N$2F. Turn this around, so that
. bits 0-2 hold the row and the bits above them hold the position in the row,
. starting from #N$01.
  $B8AA,$04 Subtract the key number from #N$2F and store the result in #REGc.
N $B8AE Make the port selector, which has only the bit for this row reset.
M $B8AE,$04 Set a counter to the row plus one.
  $B8AE,$02,b$01 Keep only bits 0-2.
  $B8B0,$02 Add one and store the result in #REGb.
  $B8B2,$02 Start with just bit 7 reset.
N $B8B4 Each row of keys has its own bit in the port selector, and the one for
. the row to read has to be reset.
@ $B8B4 label=ReadNewKey_Row_Loop
  $B8B4,$01 Move the reset bit along by one row.
  $B8B5,$02 Decrease the row counter by one and loop back to #R$B8B4 until it is
. zero.
  $B8B7,$01 Store the port selector in #REGb.
N $B8B8 Make the bit to test, which depends on the position of the key in the
. row.
  $B8B8,$06 Shift the position in the row down to bits 0-2.
  $B8BE,$02 Start with just bit 7 set.
N $B8C0 Each key in the row has its own bit too, starting with bit 0 for the key
. nearest to the edge of the keyboard.
@ $B8C0 label=ReadNewKey_Bit_Loop
  $B8C0,$01 Move the set bit along by one key.
  $B8C1,$03 Decrease the position by one and loop back to #R$B8C0 until it is
. zero.
  $B8C4,$01 Store the bit to test in #REGc.
N $B8C5 Pretend that Caps Shift is held down, then join the ROM just after it
. reads the keyboard. This gives the key as a capital letter.
  $B8C5,$02 Set the shift key to Caps Shift.
  $B8C7,$02 The ROM replaces this value before using it.
  $B8C9,$01 Stash the port selector and the bit on the stack.
  $B8CA,$03 Call #SKOOLKID$02BF,$02C3(KEYBOARD).
  $B8CD,$01 Restore the port selector and the bit from the stack.
  $B8CE,$04 Jump back to #R$B8A7 if no key was pressed.
N $B8D2 These keys can't be used.
  $B8D2,$04 Jump back to #R$B8A7 if this is Enter.
  $B8D6,$04 Jump back to #R$B8A7 if this is Symbol Shift.
  $B8DA,$04 Jump back to #R$B8A7 if this is Space.
  $B8DE,$04 Jump back to #R$B8A7 if this is Caps Shift.
N $B8E2 Show the key after the name of the control.
  $B8E2,$01 Stash the key on the stack.
  $B8E3,$03 Print a space using #SKOOLKID$0010(PRINT_A_1).
  $B8E6,$02 Restore the key from the stack and print it using
. #SKOOLKID$0010(PRINT_A_1).
N $B8E8 Pause for about a second, so there's time to let go of the key.
  $B8E8,$01 Stash the port selector and the bit on the stack.
  $B8E9,$02 Set a counter for #N$32 frames.
N $B8EB The keyboard isn't read again until this pause is over.
@ $B8EB label=ReadNewKey_Pause
  $B8EB,$01 Wait for the next frame.
  $B8EC,$02 Decrease the frame counter by one and loop back to #R$B8EB until it
. is zero.
  $B8EE,$01 Restore the port selector and the bit from the stack.
  $B8EF,$01 Return.

c $B8F0 Print Table Message
@ $B8F0 label=PrintTableMessage
D $B8F0 Uses the ROM to print a message from #R$AD42.
R $B8F0 A Message table entry number
E $B8F0 View the equivalent code in;
. #LIST
. { #YAKFOTHER$AB40 }
. { #YAKFTWO$D2D8 }
. LIST#
  $B8F0,$06 Print the message from #R$AD42 using #SKOOLKID$0C0A(PO_MSG).

g $B8F6 Opponents
@ $B8F6 label=Opponents
D $B8F6 The selected menu item, then the settings for each opponent. The timings
. are halved from stage #N$0A onwards.
E $B8F6 View the equivalent data in;
. #LIST
. { #YAKFOTHER$BCE2 }
. LIST#
W $B8F6,$02 Attribute buffer address of the selected control method.
N $B8F8 Buchu.
@ $B8F8 label=Table_Opponents
W $B8F8,$02 #R$776A.
  $B8FA,$01 How long an attack lasts.
  $B8FB,$01 How long to wait between decisions.
N $B8FC Star.
W $B8FC,$02 #R$777E.
  $B8FE,$01 How long an attack lasts.
  $B8FF,$01 How long to wait between decisions.
N $B900 Nuncha.
W $B900,$02 #R$779C.
  $B902,$01 How long an attack lasts.
  $B903,$01 How long to wait between decisions.
N $B904 Pole.
W $B904,$02 #R$77B0.
  $B906,$01 How long an attack lasts.
  $B907,$01 How long to wait between decisions.
N $B908 Club.
W $B908,$02 #R$77C4.
  $B90A,$01 How long an attack lasts.
  $B90B,$01 How long to wait between decisions.
N $B90C Fan.
W $B90C,$02 #R$77D8.
  $B90E,$01 How long an attack lasts.
  $B90F,$01 How long to wait between decisions.
N $B910 Sword.
W $B910,$02 #R$77EC.
  $B912,$01 How long an attack lasts.
  $B913,$01 How long to wait between decisions.
N $B914 Tonfun.
W $B914,$02 #R$7800.
  $B916,$01 How long an attack lasts.
  $B917,$01 How long to wait between decisions.
N $B918 Blues.
W $B918,$02 #R$772E.
  $B91A,$01 How long an attack lasts.
  $B91B,$01 How long to wait between decisions.

u $B91C
B $B91C,$2A

c $B946 Unpack Data
@ $B946 label=UnpackData
D $B946 Unpacks a compressed backdrop. A length byte with bit 7 set is followed
. by one byte to repeat, otherwise it is followed by bytes to copy. Before
. calling this, #R$7418 changes both of the comparisons which look for the end
. of the buffer.
R $B946 HL Compressed data
R $B946 DE Destination
E $B946 View the equivalent code in;
. #LIST
. { #YAKFTWO$B046 }
. LIST#
  $B946,$01 Fetch the length byte.
  $B947,$04 Jump to #R$B95F if bit 7 isn't set.
N $B94B Bit 7 is set, so write the same byte a number of times. The length is
. stored as one less than the real length.
M $B94B,$04 Set a counter to the real length.
  $B94B,$02,b$01 Remove bit 7.
  $B94D,$02 Add one and store the result in #REGb.
  $B94F,$02 Fetch the byte to repeat.
N $B951 Reaching the end of the buffer is the only thing which stops the
. unpacking, so check for it after every byte.
@ $B951 label=UnpackData_Repeat_Loop
  $B951,$02 Write the byte to the destination, and move on.
  $B953,$01 Stash the byte on the stack.
  $B954,$05 Jump to #R$B973 if this is the end of the buffer.
  $B959,$01 Restore the byte from the stack.
  $B95A,$02 Decrease the length counter by one and loop back to #R$B951 until it
. is zero.
  $B95C,$01 Move on to the next length byte.
  $B95D,$02 Jump to #R$B946.
N $B95F Bit 7 isn't set, so copy a number of different bytes.
@ $B95F label=UnpackData_Copy
M $B95F,$04 Set a counter to the real length.
  $B95F,$02,b$01 Keep only bits 0-6.
  $B961,$02 Add one and store the result in #REGb.
  $B963,$01 Move on to the first byte to copy.
N $B964 This also checks for the end of the buffer after every byte.
@ $B964 label=UnpackData_Copy_Loop
  $B964,$02 Fetch the next byte, and move on.
  $B966,$02 Write the byte to the destination, and move on.
  $B968,$01 Stash the byte on the stack.
  $B969,$05 Jump to #R$B973 if this is the end of the buffer.
  $B96E,$01 Restore the byte from the stack.
  $B96F,$02 Decrease the length counter by one and loop back to #R$B964 until it
. is zero.
  $B971,$02 Jump to #R$B946.
N $B973 The buffer is full, so tidy up the stack and finish.
@ $B973 label=UnpackData_Finish
  $B973,$01 Remove the stashed byte from the stack.
  $B974,$01 Return.

c $B975 Draw Temple Backdrop
@ $B975 label=DrawTempleBackdrop
D $B975 Draws the tile map at #R$6B00, using the tiles at #R$6D60.
  $B975,$03 Point #REGde at #R$6B00.
  $B978,$02 Set a counter for #N$13 rows.
N $B97A The map is read from left to right, starting with the top row.
@ $B97A label=DrawTempleBackdrop_Row_Loop
  $B97A,$02 Set a counter for the #N$20 tiles in this row.
N $B97C Each tile is one character wide, so there's one for every column of the
. row.
@ $B97C label=DrawTempleBackdrop_Tile_Loop
  $B97C,$01 Stash the row and tile counters on the stack.
N $B97D Turn the counters into a position on the screen. The top five rows are
. left for the status panel.
  $B97D,$04 Work out the column and store it in #REGb.
  $B981,$04 Work out the row and store it in #REGh.
M $B985,$07 Make the low byte of the screen buffer address.
  $B985,$03 Move bits 0-2 of the row into bits 5-7.
  $B988,$02,b$01 Keep only bits 5-7.
  $B98A,$02 Add the column and store the result in #REGl.
M $B98C,$06 Make the high byte of the screen buffer address.
  $B98C,$03 Keep only bits 3-4 of the row, which pick a third of the screen.
  $B98F,$02,b$01 Set bit 6, to point into the screen buffer.
  $B991,$01 Store the result in #REGh.
N $B992 Fetch the tile. Bit 7 shows if it needs to be flipped.
  $B992,$02 Stash the map position and the screen buffer address on the stack.
  $B994,$01 Fetch the tile from the map.
  $B995,$04 Test bit 7 of the tile, and then clear it.
  $B999,$01 Stash the tile on the stack.
  $B99A,$02 Jump to #R$B9A3 if bit 7 wasn't set.
  $B99C,$05 Write #N$FF to *#R$B9E0.
  $B9A1,$02 Jump to #R$B9A7.
N $B9A3 This tile is drawn as it is.
@ $B9A3 label=DrawTempleBackdrop_NotFlipped
  $B9A3,$04 Write #N$00 to *#R$B9E0.
N $B9A7 Find the graphic. Each tile has eight bytes.
@ $B9A7 label=DrawTempleBackdrop_FindTile
  $B9A7,$01 Restore the tile from the stack.
  $B9A8,$03 Copy the tile to #REGhl.
  $B9AB,$02 Set a counter to double the value three times.
N $B9AD This is the same as multiplying the tile number by eight.
@ $B9AD label=DrawTempleBackdrop_FindTile_Loop
  $B9AD,$04 Double #REGhl.
  $B9B1,$02 Decrease the counter by one and loop back to #R$B9AD until it is
. zero.
  $B9B3,$05 Add #R$6D60 and store the result in #REGde.
  $B9B8,$01 Restore the screen buffer address from the stack.
  $B9B9,$06 Jump to #R$B9C9 if *#R$B9E0 is set.
  $B9BF,$02 Set a counter for eight pixel rows.
N $B9C1 The pixel rows of a tile are #N$0100 bytes apart on the screen, so only
. the high byte of the address has to change.
@ $B9C1 label=DrawTempleBackdrop_Draw_Loop
  $B9C1,$02 Copy a byte of the tile to the screen buffer.
  $B9C3,$02 Move on to the next byte of the tile, and down one pixel row.
  $B9C5,$02 Decrease the pixel row counter by one and loop back to #R$B9C1 until
. it is zero.
  $B9C7,$02 Jump to #R$B9D7.
N $B9C9 Draw the tile flipped, by looking up each byte in #R$5B00.
@ $B9C9 label=DrawTempleBackdrop_Flipped
  $B9C9,$02 Set a counter for eight pixel rows.
N $B9CB This moves down the screen in the same way, but each byte is mirrored
. first.
@ $B9CB label=DrawTempleBackdrop_Flipped_Loop
  $B9CB,$01 Stash the pixel row counter on the stack.
  $B9CC,$05 Fetch the mirrored version of this byte of the tile.
  $B9D1,$01 Write it to the screen buffer.
  $B9D2,$02 Move on to the next byte of the tile, and down one pixel row.
  $B9D4,$01 Restore the pixel row counter from the stack.
  $B9D5,$02 Decrease the pixel row counter by one and loop back to #R$B9CB until
. it is zero.
N $B9D7 Move on to the next tile.
@ $B9D7 label=DrawTempleBackdrop_NextTile
  $B9D7,$02 Restore the map position from the stack, and move on to the next
. tile.
  $B9D9,$01 Restore the row and tile counters from the stack.
  $B9DA,$02 Decrease the tile counter by one and loop back to #R$B97C until it
. is zero.
  $B9DC,$03 Decrease the row counter by one and loop back to #R$B97A until it is
. zero.
  $B9DF,$01 Return.

g $B9E0 Tile Flipped Flag
@ $B9E0 label=TileFlippedFlag
D $B9E0 Set to #N$FF when the tile being drawn is flipped.
  $B9E0,$01

c $B9E1 Wipe Screen
@ $B9E1 label=WipeScreen
D $B9E1 Blanks the screen one attribute column at a time, then clears it.
E $B9E1 View the equivalent code in;
. #LIST
. { #YAKFOTHER$AAAF }
. { #YAKFOTHER$AAE9 }
. LIST#
N $B9E1 The wipe goes from right to left, and works up each column from the
. bottom.
  $B9E1,$03 Point #REGhl at #N$5AFF (attribute buffer).
  $B9E4,$02 Set a counter for #N$20 columns.
N $B9E6 Wait for a frame at each column, so that the wipe can be seen.
@ $B9E6 label=WipeScreen_Column_Loop
  $B9E6,$03 Use #N$FFE0 to move up by one row at a time.
  $B9E9,$01 Wait for the next frame.
  $B9EA,$02 Set a counter for #N$18 rows.
N $B9EC With the same colour for INK and PAPER, the pixels in this column can't
. be seen.
@ $B9EC label=WipeScreen_Row_Loop
  $B9EC,$02 Write #COLOUR$00 to *#REGhl.
  $B9EE,$01 Move up to the next row.
  $B9EF,$02 Decrease the row counter by one and loop back to #R$B9EC until it is
. zero.
  $B9F1,$03 Set a counter for a short delay.
N $B9F4 This slows the wipe down a little more.
@ $B9F4 label=WipeScreen_Delay_Loop
  $B9F4,$05 Decrease the delay counter by one and loop back to #R$B9F4 until it
. is zero.
  $B9F9,$04 Move to the bottom of the next column to the left.
  $B9FD,$03 Decrease the column counter by one and loop back to #R$B9E6 until it
. is zero.
N $BA00 Nothing can be seen now, so clear the pixels before setting the normal
. colours.
  $BA00,$0D Clear the whole of the screen buffer.
  $BA0D,$0D Write #COLOUR$07 to the whole of the attribute buffer.
  $BA1A,$01 Return.

c $BA1B Blank Attributes
@ $BA1B label=BlankAttributes
D $BA1B Hides the screen while the next backdrop is drawn.
  $BA1B,$0D Write #COLOUR$00 to the whole of the attribute buffer.
  $BA28,$01 Return.

u $BA29
B $BA29,$03

c $BA2C Play Jingle
@ $BA2C label=PlayJingle
D $BA2C Plays #R$7274.
E $BA2C View the equivalent code in;
. #LIST
. { #YAKFOTHER$C0A2@bank1 }
. LIST#
N $BA2C #HTML(#AUDIO0(stage-start.wav)(#INCLUDE(StageStart)))
  $BA2C,$04 Point #REGix at #R$7274.
  $BA30,$02 Jump to #R$BA3C.
N $BA32 Play #R$72AD.
N $BA32 #HTML(#AUDIO0(stage-won.wav)(#INCLUDE(StageWon)))
@ $BA32 label=PlayJingle_StageWon
  $BA32,$04 Point #REGix at #R$72AD.
  $BA36,$02 Jump to #R$BA3C.
N $BA38 Play #R$72E6.
N $BA38 #HTML(#AUDIO0(life-lost.wav)(#INCLUDE(LifeLost)))
@ $BA38 label=PlayJingle_LifeLost
  $BA38,$04 Point #REGix at #R$72E6.
N $BA3C The first byte is the number of notes.
@ $BA3C label=PlayJingle_Start
  $BA3C,$03 Set a counter to the number of notes.
  $BA3F,$02 Move on to the first note.
N $BA41 Each note has a pitch, a duration and a number of times to repeat it.
@ $BA41 label=PlayJingle_Note_Loop
  $BA41,$02 Stash the note pointer on the stack.
  $BA43,$06 Fetch the pitch of the note.
  $BA49,$05 Fetch the duration of the note.
  $BA4E,$03 Set a counter to the number of times to repeat the note.
N $BA51 Switch quickly between the note and one about an octave lower, so that
. it sounds like two notes at once.
@ $BA51 label=PlayJingle_Repeat_Loop
  $BA51,$03 Stash the counters, the duration and the pitch on the stack.
  $BA54,$03 Call #SKOOLKID$03B5(BEEPER).
N $BA57 The ROM turns the interrupts back on. An interrupt would overwrite the
. old pitch, which is about to be used again after it has been taken off the
. stack.
  $BA57,$01 Disable interrupts.
  $BA58,$01 Restore the pitch from the stack.
  $BA59,$04 Double the pitch value.
  $BA5D,$04 Add #N($000F,$04,$04) to it.
  $BA61,$02 Fetch the duration, leaving it on the stack.
  $BA63,$02 Move the stack pointer back, so that the original pitch is on the
. stack again.
  $BA65,$03 Call #SKOOLKID$03B5(BEEPER).
  $BA68,$03 Restore the pitch, the duration and the counters from the stack.
  $BA6B,$03 Decrease the repeat counter by one and loop back to #R$BA51 until it
. is zero.
  $BA6E,$02 Restore the note pointer from the stack.
  $BA70,$08 Move on to the next note.
  $BA78,$01 Wait for the next frame.
  $BA79,$03 Decrease the note counter by one and loop back to #R$BA41 until it
. is zero.
  $BA7C,$01 Return.

u $BA7D
B $BA7D,$03

b $BA80 Graphics: Pole
@ $BA80 label=Graphics_Pole
D $BA80 Each row of a frame has its mask bytes, then its graphic bytes.
E $BA80 View the equivalent data in;
. #LIST
. { #YAKFOTHER$DDCA@bank3 }
. LIST#
N $BA80 Frame #N$00.
  $BA80,$01 Height.
  $BA81,$01 Width in bytes.
  $BA82,$01 First row to draw on.
  $BA83,$0172,$0A #UDGARRAY$05,$47,,$0A($BA88-$BBCC-$01-$50){,,$50,$4A}(pole-1)
N $BBF5 Frame #N$01.
@ $BBF5 label=Graphics_Pole_FrameOne
  $BBF5,$01 Height.
  $BBF6,$01 Width in bytes.
  $BBF7,$01 First row to draw on.
  $BBF8,$0172,$0A #UDGARRAY$05,$47,,$0A($BBFD-$BD41-$01-$50){,,$50,$4A}(pole-2)
N $BD6A Frame #N$02.
@ $BD6A label=Graphics_Pole_FrameTwo
  $BD6A,$01 Height.
  $BD6B,$01 Width in bytes.
  $BD6C,$01 First row to draw on.
  $BD6D,$D2,$0A #UDGARRAY$05,$47,,$0A($BD72-$BE16-$01-$50){,,$50,$2A}(pole-3)
N $BE3F Frame #N$03.
@ $BE3F label=Graphics_Pole_FrameThree
  $BE3F,$01 Height.
  $BE40,$01 Width in bytes.
  $BE41,$01 First row to draw on.
  $BE42,$0172,$0A #UDGARRAY$05,$47,,$0A($BE47-$BF8B-$01-$50){,,$50,$4A}(pole-4)
N $BFB4 Frame #N$04.
@ $BFB4 label=Graphics_Pole_FrameFour
  $BFB4,$01 Height.
  $BFB5,$01 Width in bytes.
  $BFB6,$01 First row to draw on.
  $BFB7,$0174,$0C #UDGARRAY$06,$47,,$0C($BFBD-$C0E2-$01-$60){,,$60,$3E}(pole-5)
N $C12B Frame #N$05.
@ $C12B label=Graphics_Pole_FrameFive
  $C12B,$01 Height.
  $C12C,$01 Width in bytes.
  $C12D,$01 First row to draw on.
  $C12E,$01BC,$0C #UDGARRAY$06,$47,,$0C($C134-$C2B9-$01-$60){,,$60,$4A}(pole-6)

b $C2EA Graphics: Club
@ $C2EA label=Graphics_Club
D $C2EA Each row of a frame has its mask bytes, then its graphic bytes.
E $C2EA View the equivalent data in;
. #LIST
. { #YAKFOTHER$E634@bank3 }
. LIST#
N $C2EA Frame #N$00.
  $C2EA,$01 Height.
  $C2EB,$01 Width in bytes.
  $C2EC,$01 First row to draw on.
  $C2ED,$0172,$0A #UDGARRAY$05,$47,,$0A($C2F2-$C436-$01-$50){,,$50,$4A}(club-1)
N $C45F Frame #N$01.
@ $C45F label=Graphics_Club_FrameOne
  $C45F,$01 Height.
  $C460,$01 Width in bytes.
  $C461,$01 First row to draw on.
  $C462,$0172,$0A #UDGARRAY$05,$47,,$0A($C467-$C5AB-$01-$50){,,$50,$4A}(club-2)
N $C5D4 Frame #N$02.
@ $C5D4 label=Graphics_Club_FrameTwo
  $C5D4,$01 Height.
  $C5D5,$01 Width in bytes.
  $C5D6,$01 First row to draw on.
  $C5D7,$DC,$0A #UDGARRAY$05,$47,,$0A($C5DC-$C680-$01-$50){,,$50,$2C}(club-3)
N $C6B3 Frame #N$03.
@ $C6B3 label=Graphics_Club_FrameThree
  $C6B3,$01 Height.
  $C6B4,$01 Width in bytes.
  $C6B5,$01 First row to draw on.
  $C6B6,$0180,$0C #UDGARRAY$06,$47,,$0C($C6BC-$C7E1-$01-$60){,,$60,$40}(club-4)
N $C836 Frame #N$04.
@ $C836 label=Graphics_Club_FrameFour
  $C836,$01 Height.
  $C837,$01 Width in bytes.
  $C838,$01 First row to draw on.
  $C839,$0140,$0A #UDGARRAY$05,$47,,$0A($C83E-$C932-$01-$50){,,$50,$40}(club-5)
N $C979 Frame #N$05.
@ $C979 label=Graphics_Club_FrameFive
  $C979,$01 Height.
  $C97A,$01 Width in bytes.
  $C97B,$01 First row to draw on.
  $C97C,$0122,$0A #UDGARRAY$05,$47,,$0A($C981-$CA75-$01-$50){,,$50,$3A}(club-6)

b $CA9E Graphics: Fan
@ $CA9E label=Graphics_Fan
D $CA9E Each row of a frame has its mask bytes, then its graphic bytes.
E $CA9E View the equivalent data in;
. #LIST
. { #YAKFOTHER$EDE8@bank3 }
. LIST#
N $CA9E Frame #N$00.
  $CA9E,$01 Height.
  $CA9F,$01 Width in bytes.
  $CAA0,$01 First row to draw on.
  $CAA1,$0172,$0A #UDGARRAY$05,$47,,$0A($CAA6-$CBEA-$01-$50){,,$50,$4A}(fan-1)
N $CC13 Frame #N$01.
@ $CC13 label=Graphics_Fan_FrameOne
  $CC13,$01 Height.
  $CC14,$01 Width in bytes.
  $CC15,$01 First row to draw on.
  $CC16,$0172,$0A #UDGARRAY$05,$47,,$0A($CC1B-$CD5F-$01-$50){,,$50,$4A}(fan-2)
N $CD88 Frame #N$02.
@ $CD88 label=Graphics_Fan_FrameTwo
  $CD88,$01 Height.
  $CD89,$01 Width in bytes.
  $CD8A,$01 First row to draw on.
  $CD8B,$A0,$0A #UDGARRAY$05,$47,,$0A($CD90-$CDE4-$01-$50){,,$50,$20}(fan-3)
N $CE2B Frame #N$03.
@ $CE2B label=Graphics_Fan_FrameThree
  $CE2B,$01 Height.
  $CE2C,$01 Width in bytes.
  $CE2D,$01 First row to draw on.
  $CE2E,$0172,$0A #UDGARRAY$05,$47,,$0A($CE33-$CF77-$01-$50){,,$50,$4A}(fan-4)
N $CFA0 Frame #N$04.
@ $CFA0 label=Graphics_Fan_FrameFour
  $CFA0,$01 Height.
  $CFA1,$01 Width in bytes.
  $CFA2,$01 First row to draw on.
  $CFA3,$0172,$0A #UDGARRAY$05,$47,,$0A($CFA8-$D0EC-$01-$50){,,$50,$4A}(fan-5)
N $D115 Frame #N$05.
@ $D115 label=Graphics_Fan_FrameFive
  $D115,$01 Height.
  $D116,$01 Width in bytes.
  $D117,$01 First row to draw on.
  $D118,$0172,$0A #UDGARRAY$05,$47,,$0A($D11D-$D261-$01-$50){,,$50,$4A}(fan-6)

b $D28A Graphics: Sword
@ $D28A label=Graphics_Sword
D $D28A Each row of a frame has its mask bytes, then its graphic bytes.
E $D28A View the equivalent data in;
. #LIST
. { #YAKFOTHER$F5D4@bank3 }
. LIST#
N $D28A Frame #N$00.
  $D28A,$01 Height.
  $D28B,$01 Width in bytes.
  $D28C,$01 First row to draw on.
  $D28D,$017C,$0A #UDGARRAY$05,$47,,$0A($D292-$D3D6-$01-$50){,,$50,$4C}(sword-1)
N $D409 Frame #N$01.
@ $D409 label=Graphics_Sword_FrameOne
  $D409,$01 Height.
  $D40A,$01 Width in bytes.
  $D40B,$01 First row to draw on.
  $D40C,$017C,$0A #UDGARRAY$05,$47,,$0A($D411-$D555-$01-$50){,,$50,$4C}(sword-2)
N $D588 Frame #N$02.
@ $D588 label=Graphics_Sword_FrameTwo
  $D588,$01 Height.
  $D589,$01 Width in bytes.
  $D58A,$01 First row to draw on.
  $D58B,$D2,$0A #UDGARRAY$05,$47,,$0A($D590-$D634-$01-$50){,,$50,$2A}(sword-3)
N $D65D Frame #N$03.
@ $D65D label=Graphics_Sword_FrameThree
  $D65D,$01 Height.
  $D65E,$01 Width in bytes.
  $D65F,$01 First row to draw on.
  $D660,$01A4,$0C #UDGARRAY$06,$47,,$0C($D666-$D7EB-$01-$60){,,$60,$46}(sword-4)
N $D804 Frame #N$04.
@ $D804 label=Graphics_Sword_FrameFour
  $D804,$01 Height.
  $D805,$01 Width in bytes.
  $D806,$01 First row to draw on.
  $D807,$0180,$0C #UDGARRAY$06,$47,,$0C($D80D-$D932-$01-$60){,,$60,$40}(sword-5)
N $D987 Frame #N$05.
@ $D987 label=Graphics_Sword_FrameFive
  $D987,$01 Height.
  $D988,$01 Width in bytes.
  $D989,$01 First row to draw on.
  $D98A,$0174,$0C #UDGARRAY$06,$47,,$0C($D990-$DAB5-$01-$60){,,$60,$3E}(sword-6)

b $DAFE Graphics: Tonfun
@ $DAFE label=Graphics_Tonfun
D $DAFE Each row of a frame has its mask bytes, then its graphic bytes.
E $DAFE View the equivalent data in;
. #LIST
. { #YAKFOTHER$D2D9@bank4 }
. LIST#
N $DAFE Frame #N$00.
  $DAFE,$01 Height.
  $DAFF,$01 Width in bytes.
  $DB00,$01 First row to draw on.
  $DB01,$0186,$0A
. #UDGARRAY$05,$47,,$0A($DB06-$DC4A-$01-$50){,,$50,$4E}(tonfun-1)
N $DC87 Frame #N$01.
@ $DC87 label=Graphics_Tonfun_FrameOne
  $DC87,$01 Height.
  $DC88,$01 Width in bytes.
  $DC89,$01 First row to draw on.
  $DC8A,$0186,$0A
. #UDGARRAY$05,$47,,$0A($DC8F-$DDD3-$01-$50){,,$50,$4E}(tonfun-2)
N $DE10 Frame #N$02.
@ $DE10 label=Graphics_Tonfun_FrameTwo
  $DE10,$01 Height.
  $DE11,$01 Width in bytes.
  $DE12,$01 First row to draw on.
  $DE13,$D2,$0A #UDGARRAY$05,$47,,$0A($DE18-$DEBC-$01-$50){,,$50,$2A}(tonfun-3)
N $DEE5 Frame #N$03.
@ $DEE5 label=Graphics_Tonfun_FrameThree
  $DEE5,$01 Height.
  $DEE6,$01 Width in bytes.
  $DEE7,$01 First row to draw on.
  $DEE8,$0186,$0A
. #UDGARRAY$05,$47,,$0A($DEED-$E031-$01-$50){,,$50,$4E}(tonfun-4)
N $E06E Frame #N$04.
@ $E06E label=Graphics_Tonfun_FrameFour
  $E06E,$01 Height.
  $E06F,$01 Width in bytes.
  $E070,$01 First row to draw on.
  $E071,$0198,$0C
. #UDGARRAY$06,$47,,$0C($E077-$E1FC-$01-$60){,,$60,$44}(tonfun-5)
N $E209 Frame #N$05.
@ $E209 label=Graphics_Tonfun_FrameFive
  $E209,$01 Height.
  $E20A,$01 Width in bytes.
  $E20B,$01 First row to draw on.
  $E20C,$0180,$0C
. #UDGARRAY$06,$47,,$0C($E212-$E337-$01-$60){,,$60,$40}(tonfun-6)

c $E38C Fight Loop
@ $E38C label=FightLoop
D $E38C Chooses what both fighters do next, checks for hits and draws them.
E $E38C View the equivalent code in;
. #LIST
. { #YAKFOTHER$ABAA }
. { #YAKFTWO$B2A6 }
. { #YAKFTWO$DB2B }
. LIST#
N $E38C An action can take many trips around this loop. While one is in
. progress, the loop jumps straight to the routine which carries on with it.
  $E38C,$04 Point #REGix at #R$7936.
  $E390,$07 Jump to #R$E39B if the opponent isn't busy.
  $E397,$04 Jump to the address held by *#R$ED7B.
N $E39B The opponent is free, but they wait a while between decisions.
@ $E39B label=FightLoop_ChooseOpponentAction
  $E39B,$06 Decrease *#R$ED6D by one, and jump to #R$E406 until it is zero.
  $E3A1,$04 Set the delay again, using *#R$ED6F.
N $E3A5 Make a random number by mixing the refresh register with a byte from the
. ROM.
  $E3A5,$03 Fetch *#R$ED70.
  $E3A8,$03 Combine the refresh register with the byte at this address.
  $E3AB,$01 Move on to the next address.
  $E3AC,$01 Store the random number in #REGc.
N $E3AD Keep the pointer inside the ROM.
M $E3AD,$07 Update *#R$ED70, without the top two bits.
  $E3AD,$02 Load a mask for bits 0-5.
  $E3AF,$02 Remove the top two bits of the address.
  $E3B1,$03 Write the address back to *#R$ED70.
N $E3B4 Divide the random number by the number of actions which this opponent
. can choose from, as the remainder gives a random choice. Which actions they
. use depends on how far away the player is.
  $E3B4,$05 Call #SKOOLKID$2D2B(STACK_BC).
  $E3B9,$04 Point #REGix at the entry for the opponent, using *#R$ED7D.
  $E3BD,$07 Jump to #R$E3C9 if the fighters are close together.
  $E3C4,$03 Fetch the number of actions to use from far away.
  $E3C7,$02 Jump to #R$E3CC.
N $E3C9 The fighters are close together.
@ $E3C9 label=FightLoop_CloseActions
  $E3C9,$03 Fetch the number of actions to use when close.
N $E3CC #REGa holds the number of actions to choose from.
@ $E3CC label=FightLoop_RandomAction
  $E3CC,$03 Call #SKOOLKID$2D28(STACK_A).
  $E3CF,$01 Use the ROM calculator (#SKOOLKID$0028(FP_CALC)) on both numbers.
B $E3D0,$01 Divide the random number, leaving the remainder and the result.
B $E3D1,$01 Remove the result.
B $E3D2,$01 Finish using the calculator.
  $E3D3,$03 Call #SKOOLKID$2DA2(FP_TO_BC) to fetch the remainder.
N $E3D6 Find the action in the list. The actions to use from far away come after
. the ones to use when close.
  $E3D6,$08 Point #REGhl at the list of actions for the opponent.
  $E3DE,$03 Start with nothing to skip.
  $E3E1,$07 Jump to #R$E3EB if the fighters are close together.
  $E3E8,$03 Fetch the number of close actions, to skip past them.
N $E3EB #REGbc holds how many actions to skip, so this gives the chosen one.
@ $E3EB label=FightLoop_StoreAction
  $E3EB,$05 Write the chosen action to *#R$ED80.
N $E3F0 Every fifth decision is replaced by walking.
  $E3F0,$09 Decrease *#R$ED6E by one, and jump to #R$E403 if it isn't zero.
  $E3F9,$05 Write #N$05 to *#R$ED6E.
  $E3FE,$05 Write #N$80 to *#R$ED80.
N $E403 The choice is made, so start it.
@ $E403 label=FightLoop_StartOpponentAction
  $E403,$03 Call #R$E4FA.
N $E406 Now handle the player, in the same way.
@ $E406 label=FightLoop_Player
  $E406,$04 Point #REGix at #R$792C.
  $E40A,$07 Jump to #R$E415 if the player isn't busy.
  $E411,$04 Jump to the address held by *#R$ED79.
N $E415 The player is free, so see what they want to do.
@ $E415 label=FightLoop_ReadControls
  $E415,$03 Call #R$E459.
  $E418,$05 Jump to #R$E423 if the controls asked for something.
  $E41D,$04 Write #N$FF to *#R$ED75.
  $E421,$02 Jump to #R$E441.
N $E423 An action only starts once, however long the controls are held for.
@ $E423 label=FightLoop_TestLastAction
  $E423,$07 Jump to #R$E434 if nothing was being pressed before.
  $E42A,$03 Jump to #R$E447 if this is the same action as before.
N $E42D The controls have changed from one action to another. Treat this as if
. they were let go, so that the new action starts next time around.
  $E42D,$05 Write #N$FF to *#R$ED75.
  $E432,$02 Jump to #R$E441.
N $E434 This is a new action, so look it up in the list for the player.
@ $E434 label=FightLoop_NewAction
  $E434,$04 Write the action number to *#R$ED75.
  $E438,$08 Point #REGhl at the entry for this action in #R$7736.
  $E440,$01 Fetch the action.
N $E441 #REGa holds the action, or #N$FF if there is nothing to start.
@ $E441 label=FightLoop_StartPlayerAction
  $E441,$03 Write the action to *#R$ED7F.
  $E444,$03 Call #R$E552.
N $E447 Update everything, then go round again.
@ $E447 label=FightLoop_Update
  $E447,$03 Call #R$E67C.
  $E44A,$03 Call #R$EDD3.
  $E44D,$03 Call #R$E6CF.
  $E450,$03 Call #R$F399.
N $E453 This is the way out of the loop. When a fighter runs out of energy,
. #R$EFE1 removes its own return address, so it goes back to #R$731C.
  $E453,$03 Call #R$EFE1.
  $E456,$03 Jump to #R$E38C.

c $E459 Read Controls
@ $E459 label=ReadControls
D $E459 Reads the selected controls and works out which action they ask for.
. Caps Shift pauses the game, Space resumes it, and both together quit.
R $E459 O:BC Action number, or #N$FF for none
E $E459 View the equivalent code in;
. #LIST
. { #YAKFOTHER$AF27 }
. { #YAKFOTHER$F195@bank7 }
. { #YAKFTWO$D3C0 }
. { #YAKFTWO$D452 }
. LIST#
  $E459,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FE | CAPS SHIFT | Z | X | C | V }
. TABLE#
  $E45D,$04 Jump to #R$E477 if Caps Shift isn't pressed.
N $E461 The game is paused.
@ $E461 label=ReadControls_Paused_Loop
  $E461,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FE | CAPS SHIFT | Z | X | C | V }
. TABLE#
  $E465,$01 Store the result in #REGc.
  $E466,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$7F | SPACE | SYMBOL SHIFT | M | N | B }
. TABLE#
  $E46A,$01 Store the result in #REGb.
  $E46B,$06 Jump to #R$B7AA if both Caps Shift and Space are pressed.
  $E471,$04 Jump back to #R$E461 until Space is pressed.
  $E475,$02 Jump to #R$E477.
N $E477 Read the key which switches between punching and kicking. This is always
. on the keyboard, even when using a joystick.
@ $E477 label=ReadControls_SwitchKey
  $E477,$04 Write #N$00 to *#R$ED77.
  $E47B,$02 Stash the fighter pointer on the stack.
  $E47D,$04 Point #REGix at the selected controls, using *#R$ED73.
  $E481,$05 Read the row of keys which has the switch key.
  $E486,$03 Test the bit for the switch key.
  $E489,$03 Call #R$ED0A if it is pressed.
  $E48C,$03 Call #R$ED12 if it isn't pressed.
N $E48F Read the hit control.
  $E48F,$04 Move on to the hit entry in the controls.
  $E493,$0A Read the port for this control.
N $E49D A pressed key gives a reset bit, but a Kempston joystick gives a set
. bit. Flip the joystick bits so that they can be tested in the same way.
  $E49D,$08 Jump to #R$E4A6 if this isn't port #N$1F.
  $E4A5,$01 Flip all of the bits.
N $E4A6 For either type of port, a reset bit now means that hit is pressed.
@ $E4A6 label=ReadControls_TestHit
  $E4A6,$05 Jump to #R$E4B0 if hit isn't pressed.
  $E4AB,$05 Write #N$FF to *#R$ED77.
N $E4B0 Look for the first direction which is pressed.
@ $E4B0 label=ReadControls_Directions
  $E4B0,$04 Move on to the first direction in the controls.
  $E4B4,$02 Set a counter for the eight directions.
N $E4B6 Each direction has its own port and bit, as the keys can be redefined.
@ $E4B6 label=ReadControls_Direction_Loop
  $E4B6,$0A Read the port for this direction.
  $E4C0,$08 Jump to #R$E4C9 if this isn't port #N$1F.
  $E4C8,$01 Flip all of the bits.
N $E4C9 As before, a reset bit now means that this direction is pressed.
@ $E4C9 label=ReadControls_TestDirection
  $E4C9,$05 Jump to #R$E4E6 if this direction isn't pressed.
N $E4CE Each direction has three actions, which are just the direction, then
. with a punch and then with a kick.
  $E4CE,$06 Jump to #R$E4DE if *#R$ED77 isn't set.
  $E4D4,$02 Move on to the punch.
  $E4D6,$06 Jump to #R$E4DE if *#R$ED78 is set to punch.
  $E4DC,$02 Move on to the kick.
N $E4DE This is the right action out of the three, so return it.
@ $E4DE label=ReadControls_FetchAction
  $E4DE,$05 Fetch the action number.
  $E4E3,$02 Restore the fighter pointer from the stack.
  $E4E5,$01 Return.
N $E4E6 Try the next direction.
@ $E4E6 label=ReadControls_NextDirection
  $E4E6,$0A Move on to the next direction in the controls.
  $E4F0,$03 Decrease the direction counter by one and loop back to #R$E4B6 until
. it is zero.
N $E4F3 No direction is pressed. Hit does nothing by itself.
  $E4F3,$04 Return #N$FF in #REGbc, for no action.
  $E4F7,$02 Restore the fighter pointer from the stack.
  $E4F9,$01 Return.

c $E4FA Start Opponent Action
@ $E4FA label=StartOpponentAction
D $E4FA Starts the action which was chosen for the opponent.
E $E4FA View the equivalent code in;
. #LIST
. { #YAKFOTHER$E91C@bank7 }
. { #YAKFOTHER$E939@bank7 }
. { #YAKFOTHER$EAD3@bank7 }
. { #YAKFOTHER$EAE9@bank7 }
. { #YAKFOTHER$EAFC@bank7 }
. { #YAKFOTHER$EB0F@bank7 }
. { #YAKFOTHER$EB22@bank7 }
. { #YAKFOTHER$EB38@bank7 }
. { #YAKFOTHER$EB4B@bank7 }
. { #YAKFOTHER$EB5E@bank7 }
. { #YAKFOTHER$ED00@bank7 }
. { #YAKFOTHER$ED13@bank7 }
. { #YAKFOTHER$ED26@bank7 }
. { #YAKFOTHER$ED37@bank7 }
. { #YAKFOTHER$ED4D@bank7 }
. { #YAKFOTHER$EDB8@bank7 }
. { #YAKFOTHER$EDCB@bank7 }
. { #YAKFOTHER$EDDE@bank7 }
. { #YAKFOTHER$EDF1@bank7 }
. { #YAKFOTHER$EE04@bank7 }
. { #YAKFOTHER$EE17@bank7 }
. { #YAKFOTHER$F00B@bank7 }
. { #YAKFTWO$C294 }
. LIST#
  $E4FA,$08 Jump to #R$E5AA if *#R$ED80 is #N$FF.
  $E502,$04 Jump to #R$E527 if bit 7 isn't set, as this is a simple attack.
N $E506 This action has its own routine, so look it up.
  $E506,$02,b$01 Keep only bits 0-5, which are the routine number.
  $E508,$05 Double it to make an offset, and store it in #REGbc.
  $E50D,$04 Point #REGix at the entry for the opponent, using *#R$ED7D.
  $E511,$06 Fetch the address of their list of routines.
  $E517,$04 Point #REGix at #R$7936.
  $E51B,$05 Fetch the address of the routine.
N $E520 The routine jumps back into #R$E38C when it finishes, so the return
. address isn't needed.
  $E520,$01 Remove the return address from the stack.
N $E521 Walking clears this sound, while jumps and special attacks change it to
. their own.
N $E521 #HTML(#AUDIO0(attack.wav)(#INCLUDE(Attack)))
  $E521,$05 Write #N$01 to *#R$F320.
  $E526,$01 Jump to the routine.
N $E527 A simple attack just shows one frame for a while.
@ $E527 label=StartOpponentAction_SimpleAttack
  $E527,$04 Point #REGix at #R$7936.
  $E52B,$03 Call #R$ED43.
  $E52E,$03 Fetch *#R$ED80.
  $E531,$04 Set the flag which shows that the opponent is attacking.
M $E535,$07 Set the frame for this attack. The first three frames are for
. standing, walking and falling.
  $E535,$02,b$01 Keep only bits 0-5.
  $E537,$02 Skip past the first three frames.
  $E539,$03 Write the frame to the opponent state.
N $E53C The length of the attack is written here by #R$7418, which halves it
. from stage #N$0A onwards.
  $E53C,$05 Write the length of the attack to *#R$ED82.
  $E541,$06 Write #R$E64C to *#R$ED7B.
  $E547,$05 Set the flag in *#R$ED76 which shows that the opponent is busy.
N $E54C #HTML(#AUDIO0(attack.wav)(#INCLUDE(Attack)))
  $E54C,$05 Write #N$01 to *#R$F320.
  $E551,$01 Return.

c $E552 Start Player Action
@ $E552 label=StartPlayerAction
D $E552 Starts the action which the controls asked for. This works in the same
. way as #R$E4FA.
E $E552 View the equivalent code in;
. #LIST
. { #YAKFOTHER$ABAA }
. { #YAKFOTHER$E524@bank7 }
. { #YAKFOTHER$E540@bank7 }
. { #YAKFOTHER$E55C@bank7 }
. { #YAKFOTHER$E578@bank7 }
. { #YAKFOTHER$E5C2@bank7 }
. { #YAKFOTHER$E5FA@bank7 }
. { #YAKFOTHER$E64C@bank7 }
. { #YAKFOTHER$E677@bank7 }
. { #YAKFOTHER$E747@bank7 }
. { #YAKFOTHER$E772@bank7 }
. { #YAKFOTHER$E7AA@bank7 }
. { #YAKFOTHER$E879@bank7 }
. LIST#
  $E552,$08 Jump to #R$E5B0 if *#R$ED7F is #N$FF.
  $E55A,$04 Jump to #R$E57F if bit 7 isn't set, as this is a simple attack.
N $E55E This action has its own routine, so look it up.
  $E55E,$02,b$01 Keep only bits 0-5, which are the routine number.
  $E560,$05 Double it to make an offset, and store it in #REGbc.
  $E565,$04 Point #REGix at #R$772E.
  $E569,$06 Fetch the address of the list of routines.
  $E56F,$04 Point #REGix at #R$792C.
  $E573,$05 Fetch the address of the routine.
  $E578,$01 Remove the return address from the stack.
N $E579 Walking clears this sound, while jumps and special attacks change it to
. their own.
N $E579 #HTML(#AUDIO0(attack.wav)(#INCLUDE(Attack)))
  $E579,$05 Write #N$01 to *#R$F31F.
  $E57E,$01 Jump to the routine.
N $E57F A simple attack just shows one frame for a while.
@ $E57F label=StartPlayerAction_SimpleAttack
  $E57F,$04 Point #REGix at #R$792C.
  $E583,$03 Call #R$ED43.
  $E586,$03 Fetch *#R$ED7F.
  $E589,$04 Set the flag which shows that the player is attacking.
M $E58D,$07 Set the frame for this attack.
  $E58D,$02,b$01 Keep only bits 0-5.
  $E58F,$02 Skip past the first three frames.
  $E591,$03 Write the frame to the player state.
  $E594,$05 Write #N$03 to *#R$ED81.
  $E599,$06 Write #R$E5DD to *#R$ED79.
  $E59F,$05 Set the flag in *#R$ED76 which shows that the player is busy.
N $E5A4 #HTML(#AUDIO0(attack.wav)(#INCLUDE(Attack)))
  $E5A4,$05 Write #N$01 to *#R$F31F.
  $E5A9,$01 Return.

c $E5AA Stand Fighter
@ $E5AA label=StandFighter
D $E5AA Returns a fighter to standing still, and undoes any lunge.
E $E5AA View the equivalent code in;
. #LIST
. { #YAKFOTHER$E342@bank7 }
. LIST#
  $E5AA,$04 Point #REGix at #R$7936.
  $E5AE,$02 Jump to #R$E5B4.
N $E5B0 Do the same for the player.
@ $E5B0 label=StandFighter_Player
  $E5B0,$04 Point #REGix at #R$792C.
N $E5B4 Stand the fighter at #REGix.
@ $E5B4 label=StandFighter_Reset
  $E5B4,$04 Test the flag which shows that the fighter has lunged.
  $E5B8,$04 Clear the flag, ready for next time.
  $E5BC,$02 Jump to #R$E5C4 if the flag wasn't set.
  $E5BE,$06 Move the fighter back to where they were before the lunge.
N $E5C4 The fighter is back in the right place, so stand them up.
@ $E5C4 label=StandFighter_SetFrame
  $E5C4,$05 Use the standing frame.
  $E5C9,$05 Put the fighter back on the ground.
N $E5CE The fighter can start a new action now.
  $E5CE,$09 Jump to #R$E5DA if this is the player.
  $E5D7,$02 Clear the flag in *#R$ED76 which shows that the opponent is busy.
  $E5D9,$01 Return.
N $E5DA This is the player, who has a different flag.
@ $E5DA label=StandFighter_PlayerFree
  $E5DA,$02 Clear the flag in *#R$ED76 which shows that the player is busy.
  $E5DC,$01 Return.

c $E5DD Finish Player Attack
@ $E5DD label=FinishPlayerAttack
D $E5DD Waits for a simple attack to end, then lets the controls be read again.
. If the same controls are still held, the player stays in the same frame but it
. no longer counts as an attack.
  $E5DD,$04 Point #REGix at #R$792C.
  $E5E1,$0A Decrease *#R$ED81 by one, and jump to #R$E447 until it is zero.
  $E5EB,$04 Clear the flag which shows that the player is attacking.
  $E5EF,$05 Clear the flag in *#R$ED76 which shows that the player is busy.
  $E5F4,$03 Jump to #R$E415.

c $E5F7 Hold Action
@ $E5F7 label=HoldAction
D $E5F7 Holds the current frame for a while before moving on to the next part of
. an action. The address to go to next is written straight into the jump at the
. end of the countdown.
R $E5F7 A How long to hold the frame
R $E5F7 HL Routine for the next part of the action
R $E5F7 IX Fighter state
E $E5F7 View the equivalent code in;
. #LIST
. { #YAKFOTHER$E0F2@bank7 }
. { #YAKFOTHER$E0FB@bank7 }
. LIST#
  $E5F7,$01 Store the length of time in #REGc.
  $E5F8,$06 Jump to #R$E613 if this is the player.
  $E5FE,$04 Write the length of time to *#R$ED82.
  $E602,$03 Write the address of the next part to *#R$E649(#N$E64A).
  $E605,$06 Write #R$E63A to *#R$ED7B.
  $E60B,$05 Set the flag in *#R$ED76 which shows that the opponent is busy.
  $E610,$03 Jump to #R$E406.
N $E613 Do the same for the player.
@ $E613 label=HoldAction_StartPlayer
  $E613,$04 Write the length of time to *#R$ED81.
  $E617,$03 Write the address of the next part to *#R$E637(#N$E638).
  $E61A,$06 Write #R$E628 to *#R$ED79.
  $E620,$05 Set the flag in *#R$ED76 which shows that the player is busy.
  $E625,$03 Jump to #R$E447.
N $E628 Count down for the player.
@ $E628 label=HoldAction_Player
  $E628,$0A Decrease *#R$ED81 by one, and jump to #R$E447 until it is zero.
  $E632,$05 Clear the flag in *#R$ED76 which shows that the player is busy.
  $E637,$03 Jump to the next part of the action.
N $E63A Count down for the opponent.
@ $E63A label=HoldAction_Opponent
  $E63A,$0A Decrease *#R$ED82 by one, and jump to #R$E406 until it is zero.
  $E644,$05 Clear the flag in *#R$ED76 which shows that the opponent is busy.
  $E649,$03 Jump to the next part of the action.

c $E64C Finish Opponent Action
@ $E64C label=FinishOpponentAction
D $E64C Counts down the time left for the opponent, then stands them up.
E $E64C View the equivalent code in;
. #LIST
. { #YAKFOTHER$E309@bank7 }
. LIST#
  $E64C,$04 Point #REGix at #R$7936.
  $E650,$0A Decrease *#R$ED82 by one, and jump to #R$E406 until it is zero.
  $E65A,$03 Call #R$E5B4.
  $E65D,$04 Clear the flag which shows that the opponent is attacking.
  $E661,$03 Jump to #R$E406.

c $E664 Finish Player Action
@ $E664 label=FinishPlayerAction
D $E664 Counts down the time left for the player, then stands them up.
E $E664 View the equivalent code in;
. #LIST
. { #YAKFOTHER$E309@bank7 }
. LIST#
  $E664,$04 Point #REGix at #R$792C.
  $E668,$0A Decrease *#R$ED81 by one, and jump to #R$E447 until it is zero.
  $E672,$03 Call #R$E5B4.
  $E675,$04 Clear the flag which shows that the player is attacking.
  $E679,$03 Jump to #R$E447.

c $E67C Face Fighters
@ $E67C label=FaceFighters
D $E67C Turns the fighters to face each other and works out how far apart they
. are.
E $E67C View the equivalent code in;
. #LIST
. { #YAKFOTHER$F07D@bank7 }
. { #YAKFOTHER$F0E3@bank7 }
. LIST#
  $E67C,$0E Subtract the position of the player from the position of the
. opponent.
  $E68A,$03 Write the result to *#R$ED83.
  $E68D,$02 Jump to #R$E6BC if they are at the same position, leaving them
. facing the same way as before.
  $E68F,$02 Jump to #R$E6AA if the opponent is to the right of the player.
N $E691 The opponent is on the left.
  $E691,$05 Make the distance positive, and write it to *#R$ED83.
  $E696,$04 Make the player face left.
  $E69A,$06 Jump to #R$E6BC if *#R$F138 is set.
  $E6A0,$08 Make the opponent face right.
  $E6A8,$02 Jump to #R$E6BC.
N $E6AA The opponent is on the right.
@ $E6AA label=FaceFighters_OpponentRight
  $E6AA,$04 Make the player face right.
  $E6AE,$06 Jump to #R$E6BC if *#R$F138 is set.
  $E6B4,$08 Make the opponent face left.
N $E6BC Keep a flag for how far apart they are, which decides what the opponent
. does next.
@ $E6BC label=FaceFighters_TestDistance
  $E6BC,$07 Jump to #R$E6C9 if *#R$ED83 is less than #N$40.
  $E6C3,$05 Set the flag in *#R$ED76 which shows that the fighters are far
. apart.
  $E6C8,$01 Return.
N $E6C9 The fighters are close together.
@ $E6C9 label=FaceFighters_Close
  $E6C9,$05 Clear the flag in *#R$ED76 which shows that the fighters are far
. apart.
  $E6CE,$01 Return.

c $E6CF Draw Fighters
@ $E6CF label=DrawFighters
D $E6CF Draws both fighters, with the one who is attacking on top, and then
. moves any projectile. The fighters are put together in the buffers at
. #R$7C00 first, so that they don't flicker.
E $E6CF View the equivalent code in;
. #LIST
. { #YAKFOTHER$B423 }
. { #YAKFOTHER$F2FD@bank7 }
. { #YAKFOTHER$F4B4@bank7 }
. { #YAKFTWO$CAD9 }
. LIST#
N $E6CF The player goes on top, unless only the opponent is attacking.
  $E6CF,$0A Jump to #R$E6DF if the player isn't attacking.
N $E6D9 This is also used when neither of the fighters is attacking.
@ $E6D9 label=DrawFighters_PlayerOnTop
  $E6D9,$04 Write #N$00 to *#R$ED84.
  $E6DD,$02 Jump to #R$E6EE.
N $E6DF The player isn't attacking, so check the opponent.
@ $E6DF label=DrawFighters_TestOpponent
  $E6DF,$0A Jump to #R$E6D9 if the opponent isn't attacking either.
  $E6E9,$05 Write #N$01 to *#R$ED84.
N $E6EE Store the positions of the fighters, in the order that they will be
. drawn.
@ $E6EE label=DrawFighters_StorePositions
  $E6EE,$03 Jump to #R$E701 if the player goes on top.
  $E6F1,$07 Call #R$E711 for #R$792C.
  $E6F8,$07 Call #R$E726 for #R$7936.
  $E6FF,$02 Jump to #R$E73B.
N $E701 The player goes on top, so the opponent is drawn first.
@ $E701 label=DrawFighters_StoreOpponentFirst
  $E701,$07 Call #R$E711 for #R$7936.
  $E708,$07 Call #R$E726 for #R$792C.
  $E70F,$02 Jump to #R$E73B.
N $E711 Store the position of the fighter at #REGix, who is drawn first.
@ $E711 label=StoreFirstPosition
  $E711,$09 Convert the horizontal position to a column.
  $E71A,$03 Write the column to *#R$ED85.
  $E71D,$08 Write the height to *#R$ED87.
  $E725,$01 Return.
N $E726 Store the position of the fighter at #REGix, who is drawn second.
@ $E726 label=StoreSecondPosition
  $E726,$09 Convert the horizontal position to a column.
  $E72F,$03 Write the column to *#R$ED86.
  $E732,$08 Write the height to *#R$ED88.
  $E73A,$01 Return.
N $E73B Draw both fighters into the buffers.
@ $E73B label=DrawFighters_FillBuffers
  $E73B,$06 Jump to #R$E78A if the opponent goes on top.
N $E741 The opponent is drawn first, over a copy of the backdrop. The top eight
. rows of the buffer aren't used by the frame.
  $E741,$04 Point #REGix at #R$7936.
  $E745,$03 Call #R$E86C.
  $E748,$04 Write the frame address to *#R$ED91.
  $E74C,$03 Call #R$E892.
  $E74F,$06 Copy the backdrop to #R$7C00 using #R$E8B7.
  $E755,$08 Point #REGde at the ninth row of the buffer.
  $E75D,$06 Draw the frame using #R$E8CC.
N $E763 Now draw the player, starting with their own piece of the backdrop. Any
. part of the opponent which is in the way is copied over it, before the frame
. is drawn on top.
  $E763,$04 Point #REGix at #R$792C.
  $E767,$03 Call #R$E86C.
  $E76A,$04 Write the frame address to *#R$ED8F.
  $E76E,$03 Call #R$E892.
  $E771,$06 Copy the backdrop to #R$7E00 using #R$E8B7.
  $E777,$03 Call #R$E9D9.
  $E77A,$08 Point #REGde at the ninth row of the buffer.
  $E782,$06 Draw the frame using #R$E8CC.
  $E788,$02 Jump to #R$E7D1.
N $E78A The opponent goes on top, so do the same with the player drawn first.
@ $E78A label=DrawFighters_FillBuffersPlayerFirst
  $E78A,$04 Point #REGix at #R$792C.
  $E78E,$03 Call #R$E86C.
  $E791,$04 Write the frame address to *#R$ED8F.
  $E795,$03 Call #R$E892.
  $E798,$06 Copy the backdrop to #R$7C00 using #R$E8B7.
  $E79E,$08 Point #REGde at the ninth row of the buffer.
  $E7A6,$06 Draw the frame using #R$E8CC.
N $E7AC Now draw the opponent, starting with their own piece of the backdrop.
. Any part of the player which is in the way is copied over it, before the frame
. is drawn on top.
  $E7AC,$04 Point #REGix at #R$7936.
  $E7B0,$03 Call #R$E86C.
  $E7B3,$04 Write the frame address to *#R$ED91.
  $E7B7,$03 Call #R$E892.
  $E7BA,$06 Copy the backdrop to #R$7E00 using #R$E8B7.
  $E7C0,$03 Call #R$E9D9.
  $E7C3,$08 Point #REGde at the ninth row of the buffer.
  $E7CB,$06 Draw the frame using #R$E8CC.
N $E7D1 Both fighters are ready. Wait for the start of a frame so that they can
. be copied to the screen smoothly. Interrupts have to be off, as the stack
. pointer is used to read the row addresses.
@ $E7D1 label=DrawFighters_CopyToScreen
  $E7D1,$01 Wait for the next frame.
  $E7D2,$01 Disable interrupts.
  $E7D3,$06 Jump to #R$E7DC if *#R$ED6A shows that there is no projectile.
N $E7D9 The projectile is drawn using XOR, so drawing it again removes it.
  $E7D9,$03 Call #R$F19A.
N $E7DC Copy the fighters to the screen in the same order that they were drawn.
@ $E7DC label=DrawFighters_TestOrder
  $E7DC,$06 Jump to #R$E7FE if the player goes on top.
  $E7E2,$07 Call #R$E9B4 for #R$792C.
  $E7E9,$06 Copy #R$7C00 to the screen using #R$E84A.
  $E7EF,$07 Call #R$E9B4 for #R$7936.
  $E7F6,$06 Copy #R$7E00 to the screen using #R$E84A.
  $E7FC,$02 Jump to #R$E818.
N $E7FE The player goes on top, so copy the opponent first.
@ $E7FE label=DrawFighters_CopyOpponentFirst
  $E7FE,$07 Call #R$E9B4 for #R$7936.
  $E805,$06 Copy #R$7C00 to the screen using #R$E84A.
  $E80B,$07 Call #R$E9B4 for #R$792C.
  $E812,$06 Copy #R$7E00 to the screen using #R$E84A.
N $E818 Now move the projectile, if there is one.
@ $E818 label=MoveProjectile
  $E818,$01 Enable interrupts.
  $E819,$05 Return if *#R$ED6A shows that there is no projectile.
  $E81E,$03 Fetch the position in the path from *#R$ED6B.
  $E821,$03 Fetch *#R$ED66.
N $E824 #HTML(Bit 7 in the path sends the projectile back the other way, which
. only the fan does. The jump here is changed between <code>JR NZ</code> and
. <code>JR Z</code> by #R$F155, depending on which way the opponent was facing.)
  $E824,$02 Test bit 7 of the path.
@ $E826 label=MoveProjectile_TestDirection
  $E826,$02 Jump to #R$E82B if the projectile is moving to the left.
  $E828,$01 Move one column to the right.
  $E829,$02 Jump to #R$E82C.
N $E82B The projectile is moving to the left.
@ $E82B label=MoveProjectile_Left
  $E82B,$01 Move one column to the left.
N $E82C Get rid of the projectile when it reaches either edge of the screen.
@ $E82C label=MoveProjectile_TestEdges
  $E82C,$04 Jump to #R$E835 if this isn't the left edge.
N $E830 The projectile has reached one of the edges. It has already been removed
. from the screen, so just mark it as gone.
@ $E830 label=MoveProjectile_Remove
  $E830,$04 Write #N$00 to *#R$ED6A.
  $E834,$01 Return.
N $E835 The projectile isn't at the left edge, so check the right edge too.
@ $E835 label=MoveProjectile_TestRightEdge
  $E835,$04 Jump to #R$E830 if this is the right edge.
  $E839,$03 Write the new column to *#R$ED66.
M $E83C,$06 Write the next row in the path to *#R$ED67.
  $E83C,$01 Fetch the next step in the path.
  $E83D,$02,b$01 Keep only the row.
  $E83F,$03 Write the row to *#R$ED67.
  $E842,$04 Move on to the next step in the path, and write it to *#R$ED6B.
  $E846,$03 Call #R$F19A.
  $E849,$01 Return.

c $E84A Copy Buffer To Screen
@ $E84A label=CopyBufferToScreen
D $E84A Copies one of the fighter buffers to the screen, using the stack pointer
. to read the row addresses. This starts with the last byte of the bottom row,
. and works backwards.
R $E84A HL Fighter buffer
  $E84A,$03 Point #REGhl at the last byte of the buffer.
  $E84D,$04 Write the stack pointer to *#R$ED93.
  $E851,$04 Set the stack pointer to the position in #R$766E, using *#R$ED99.
  $E855,$02 Set a counter for #N$40 rows.
N $E857 The table starts with the bottom row, so this works its way up the
. screen.
@ $E857 label=CopyBufferToScreen_Loop
  $E857,$01 Fetch the screen buffer address of this row, and move up to the next
. one.
  $E858,$07 Add *#R$ED9B, which is the last column for this fighter.
  $E85F,$05 Copy the #N$08 bytes of the row, from right to left.
  $E864,$03 Decrease the row counter by one and loop back to #R$E857 until it is
. zero.
  $E867,$04 Restore the stack pointer from *#R$ED93.
  $E86B,$01 Return.

c $E86C Find Frame
@ $E86C label=FindFrame
D $E86C Finds the graphics for the current frame of a fighter.
R $E86C IX Fighter state
R $E86C O:DE Frame address
  $E86C,$03 Fetch the frame number.
  $E86F,$02 Stash the fighter pointer on the stack.
  $E871,$06 Jump to #R$E87D if this is the opponent.
  $E877,$04 Point #REGix at #R$772E.
  $E87B,$02 Jump to #R$E881.
N $E87D This is the opponent, so use their entry instead.
@ $E87D label=FindFrame_Opponent
  $E87D,$04 Point #REGix at the entry for the opponent, using *#R$ED7D.
N $E881 #REGix points at the entry for the right fighter, so look up the frame.
@ $E881 label=FindFrame_Lookup
  $E881,$04 Double the frame number to make an offset, and store it in #REGbc.
  $E885,$06 Fetch the address of the list of frames for this fighter.
  $E88B,$04 Fetch the address of the frame.
  $E88F,$02 Restore the fighter pointer from the stack.
  $E891,$01 Return.

c $E892 Find Backdrop
@ $E892 label=FindBackdrop
D $E892 Finds the part of the backdrop copy at #R$F400 which is behind a
. fighter.
R $E892 IX Fighter state
R $E892 O:HL Address of the backdrop copy
  $E892,$08 Work out how many rows there are above the buffer for this fighter.
  $E89A,$02 Set a counter to double the value five times, as each row has #N$20
. bytes.
N $E89C This is the same as multiplying the number of rows by #N$20 to find the
. start of the row.
@ $E89C label=FindBackdrop_Loop
  $E89C,$04 Double #REGhl.
  $E8A0,$02 Decrease the counter by one and loop back to #R$E89C until it is
. zero.
  $E8A2,$04 Add #R$F400.
N $E8A6 Start one column to the left of the fighter, as the frame is drawn one
. column into the buffer.
M $E8A6,$0F Add the column to the address.
  $E8A6,$09 Convert the horizontal position to a column.
  $E8AF,$01 Move one column to the left.
  $E8B0,$02,b$01 Wrap around at the edge of the screen.
  $E8B2,$03 Store the column in #REGde.
  $E8B5,$01 Add it to the address.
  $E8B6,$01 Return.

c $E8B7 Copy Backdrop To Buffer
@ $E8B7 label=CopyBackdropToBuffer
D $E8B7 Copies the backdrop behind a fighter into a buffer.
R $E8B7 HL Address of the backdrop copy
R $E8B7 DE Fighter buffer
  $E8B7,$02 Set a counter for #N$40 rows.
  $E8B9,$02 There are #N$08 bytes to copy from each row.
N $E8BB Each row of the copy is the full width of the screen, but the buffer
. only takes the part behind the fighter.
@ $E8BB label=CopyBackdropToBuffer_Loop
  $E8BB,$02 Stash the row counter and the backdrop address on the stack.
  $E8BD,$04 Copy the row to the buffer.
  $E8C1,$01 Restore the backdrop address from the stack.
  $E8C2,$06 Move down to the next row of the backdrop, keeping the buffer
. address.
  $E8C8,$01 Restore the row counter from the stack.
  $E8C9,$02 Decrease the row counter by one and loop back to #R$E8BB until it is
. zero.
  $E8CB,$01 Return.

c $E8CC Draw Frame To Buffer
@ $E8CC label=DrawFrameToBuffer
D $E8CC Draws a frame over the backdrop in a buffer, flipping and shifting each
. row as needed.
R $E8CC HL Frame address
R $E8CC DE Ninth row of the fighter buffer
R $E8CC IX Fighter state
E $E8CC View the equivalent code in;
. #LIST
. { #YAKFOTHER$B5D8 }
. LIST#
  $E8CC,$02 Fetch the height of the frame.
  $E8CE,$02 Fetch the width of the frame.
  $E8D0,$02 Fetch the first row to draw on.
  $E8D2,$03 Jump to #R$E8E8 if there are no rows to skip.
N $E8D5 Skip past the empty rows at the top. Each row in the buffer has eight
. bytes.
  $E8D5,$01 Stash the frame pointer on the stack.
  $E8D6,$0F Multiply the number of rows by eight.
  $E8E5,$02 Add this to the buffer address.
  $E8E7,$01 Restore the frame pointer from the stack.
N $E8E8 Fetch the mask for this row. It starts one column in, and the columns on
. either side of it are left see-through.
@ $E8E8 label=DrawFrameToBuffer_Row_Loop
  $E8E8,$02 Stash the frame size and the buffer address on the stack.
  $E8EA,$07 Set up to write #N$FF to all eight bytes of *#R$ED9D.
N $E8F1 A set bit in the mask lets the backdrop show through, so this starts
. with nothing covered up.
@ $E8F1 label=DrawFrameToBuffer_ClearMask_Loop
  $E8F1,$02 Clear one byte of the mask, and move on.
  $E8F3,$02 Decrease the counter by one and loop back to #R$E8F1 until it is
. zero.
  $E8F5,$03 Point #REGde at the second byte of #R$ED9D.
  $E8F8,$01 Keep a copy of the width in #REGb.
N $E8F9 Frames are narrower than the buffer, so only copy as many bytes as the
. frame has.
@ $E8F9 label=DrawFrameToBuffer_CopyMask_Loop
  $E8F9,$04 Copy one byte of the mask from the frame, and move on.
  $E8FD,$03 Decrease the width counter by one and loop back to #R$E8F9 until it
. is zero.
  $E900,$01 Restore the width.
N $E901 Fetch the graphic for this row in the same way, but with empty columns
. on either side.
  $E901,$06 Set up to write #N$00 to all eight bytes of *#R$EDA5.
N $E907 A reset bit in the graphic draws nothing, so any columns which aren't
. used stay empty.
@ $E907 label=DrawFrameToBuffer_ClearGraphic_Loop
  $E907,$02 Clear one byte of the graphic, and move on.
  $E909,$02 Decrease the counter by one and loop back to #R$E907 until it is
. zero.
  $E90B,$01 Keep a copy of the width in #REGb.
  $E90C,$03 Point #REGde at the second byte of #R$EDA5.
N $E90F The graphic bytes come straight after the mask bytes in the frame.
@ $E90F label=DrawFrameToBuffer_CopyGraphic_Loop
  $E90F,$04 Copy one byte of the graphic from the frame, and move on.
  $E913,$03 Decrease the width counter by one and loop back to #R$E90F until it
. is zero.
  $E916,$01 Restore the width.
  $E917,$06 Jump to #R$E950 if the fighter is facing right.
N $E91D The frames are all stored facing right, so flip this row. Read the bytes
. from right to left, and look up the mirrored version of each one in #R$5B00.
  $E91D,$01 Stash the frame pointer on the stack.
  $E91E,$03 Point #REGhl at the last byte of #R$ED9D.
  $E921,$03 Point #REGde at #R$EDAD.
  $E924,$02 Set a counter for eight bytes.
N $E926 The byte on the right is read first, and becomes the one on the left.
@ $E926 label=DrawFrameToBuffer_FlipMask_Loop
  $E926,$01 Stash the byte counter on the stack.
  $E927,$04 Fetch the mirrored version of this byte of the mask.
  $E92B,$01 Write it to the flipped mask.
  $E92C,$02 Move back one byte in the mask, and on to the next flipped byte.
  $E92E,$01 Restore the byte counter from the stack.
  $E92F,$02 Decrease the byte counter by one and loop back to #R$E926 until it
. is zero.
  $E931,$03 Point #REGhl at the last byte of #R$EDA5.
  $E934,$03 Point #REGde at the second half of #R$EDAD.
  $E937,$02 Set a counter for eight bytes.
N $E939 This is the same again, but for the graphic.
@ $E939 label=DrawFrameToBuffer_FlipGraphic_Loop
  $E939,$01 Stash the byte counter on the stack.
  $E93A,$04 Fetch the mirrored version of this byte of the graphic.
  $E93E,$01 Write it to the flipped graphic.
  $E93F,$02 Move back one byte in the graphic, and on to the next flipped byte.
  $E941,$01 Restore the byte counter from the stack.
  $E942,$02 Decrease the byte counter by one and loop back to #R$E939 until it
. is zero.
  $E944,$0B Copy the flipped mask and graphic back to #R$ED9D and #R$EDA5.
  $E94F,$01 Restore the frame pointer from the stack.
N $E950 Fighters move four pixels at a time, so they are either lined up with a
. column or exactly half way across one.
@ $E950 label=DrawFrameToBuffer_TestShift
M $E950,$07 Jump to #R$E96D if the fighter is lined up with a column.
  $E950,$03 Fetch the horizontal position.
  $E953,$02,b$01 Keep only bits 0-2.
  $E955,$02 Jump to #R$E96D if they are all zero.
N $E957 Shift the row four pixels to the right, by passing half of each byte on
. to the next one.
  $E957,$01 Stash the frame pointer on the stack.
  $E958,$03 Point #REGhl at #R$ED9D.
  $E95B,$02 Bring in see-through pixels at the left of the mask.
  $E95D,$02 Set a counter for eight bytes.
N $E95F The half which is pushed out of each byte is kept in #REGa, ready for
. the next one.
@ $E95F label=DrawFrameToBuffer_ShiftMask_Loop
  $E95F,$02 Shift this byte of the mask.
  $E961,$01 Move on to the next byte.
  $E962,$02 Decrease the byte counter by one and loop back to #R$E95F until it
. is zero.
  $E964,$01 Bring in empty pixels at the left of the graphic.
  $E965,$02 Set a counter for eight bytes.
N $E967 The graphic comes straight after the mask, so #REGhl already points at
. it.
@ $E967 label=DrawFrameToBuffer_ShiftGraphic_Loop
  $E967,$02 Shift this byte of the graphic.
  $E969,$01 Move on to the next byte.
  $E96A,$02 Decrease the byte counter by one and loop back to #R$E967 until it
. is zero.
  $E96C,$01 Restore the frame pointer from the stack.
N $E96D Draw the row over the backdrop. The mask and the graphic are used in a
. different order for each fighter.
@ $E96D label=DrawFrameToBuffer_DrawRow
  $E96D,$01 Restore the buffer address from the stack.
  $E96E,$07 Jump to #R$E990 if this is the opponent.
N $E975 For the player, use the mask to cut a hole in the backdrop and then add
. the graphic.
  $E975,$01 Stash the frame pointer on the stack.
  $E976,$04 Point #REGde at #R$ED9D, and #REGhl at the buffer.
  $E97A,$01 Stash the buffer address on the stack.
  $E97B,$02 Set a counter for eight bytes.
N $E97D A reset bit in the mask clears the backdrop, to make room for the
. fighter.
@ $E97D label=DrawFrameToBuffer_PlayerMask_Loop
  $E97D,$03 Apply one byte of the mask to the buffer.
  $E980,$02 Move on to the next byte of both.
  $E982,$02 Decrease the byte counter by one and loop back to #R$E97D until it
. is zero.
  $E984,$01 Restore the buffer address from the stack.
N $E985 #REGde has already moved on to #R$EDA5.
  $E985,$02 Set a counter for eight bytes.
N $E987 The space for the fighter is empty now, so the graphic fits into it.
@ $E987 label=DrawFrameToBuffer_PlayerGraphic_Loop
  $E987,$03 Add one byte of the graphic to the buffer.
  $E98A,$02 Move on to the next byte of both.
  $E98C,$02 Decrease the byte counter by one and loop back to #R$E987 until it
. is zero.
  $E98E,$02 Jump to #R$E9AC.
N $E990 For the opponent, add the graphic and then use the mask. This way, the
. mask can also cut black areas out of the graphic.
@ $E990 label=DrawFrameToBuffer_Opponent
  $E990,$01 Stash the frame pointer on the stack.
  $E991,$04 Point #REGde at #R$EDA5, and #REGhl at the buffer.
  $E995,$01 Stash the buffer address on the stack.
  $E996,$02 Set a counter for eight bytes.
N $E998 Only the set bits are added, so the backdrop still shows everywhere
. else.
@ $E998 label=DrawFrameToBuffer_OpponentGraphic_Loop
  $E998,$03 Add one byte of the graphic to the buffer.
  $E99B,$02 Move on to the next byte of both.
  $E99D,$02 Decrease the byte counter by one and loop back to #R$E998 until it
. is zero.
  $E99F,$01 Restore the buffer address from the stack.
  $E9A0,$03 Point #REGde at #R$ED9D.
  $E9A3,$02 Set a counter for eight bytes.
N $E9A5 A set bit in the mask leaves the buffer alone, and a reset bit clears
. it.
@ $E9A5 label=DrawFrameToBuffer_OpponentMask_Loop
  $E9A5,$03 Apply one byte of the mask to the buffer.
  $E9A8,$02 Move on to the next byte of both.
  $E9AA,$02 Decrease the byte counter by one and loop back to #R$E9A5 until it
. is zero.
N $E9AC Move on to the next row.
@ $E9AC label=DrawFrameToBuffer_NextRow
  $E9AC,$01 Point #REGde at the next row of the buffer.
  $E9AD,$02 Restore the frame pointer and the frame size from the stack.
  $E9AF,$04 Decrease the row counter by one and loop back to #R$E8E8 until it is
. zero.
  $E9B3,$01 Return.

c $E9B4 Find Fighter Position
@ $E9B4 label=FindFighterPosition
D $E9B4 Works out the screen column and the first entry in #R$766E for a
. fighter.
R $E9B4 IX Fighter state
N $E9B4 The buffer is copied to the screen backwards, so find the last column
. rather than the first.
M $E9B4,$11 Write the last column to *#R$ED9B.
  $E9B4,$05 Move across to the right of the fighter.
  $E9B9,$06 Convert the position to a column.
  $E9BF,$01 Move back by one column.
  $E9C0,$02,b$01 Wrap around at the edge of the screen.
  $E9C2,$03 Write the column to *#R$ED9B.
N $E9C5 The table starts with the bottom row, so a fighter who is higher up
. starts further into it.
  $E9C5,$05 Work out the height, which is #N$08 on the ground.
  $E9CA,$07 Double it, as each entry is two bytes.
  $E9D1,$04 Add the base address. This is #N$10 bytes before #R$766E, because
. the height is never less than #N$08.
  $E9D5,$03 Write the address of the entry to *#R$ED99.
  $E9D8,$01 Return.

c $E9D9 Merge Fighters
@ $E9D9 label=MergeFighters
D $E9D9 Copies the part of the first fighter which overlaps the second into the
. second buffer. Without this, the second buffer would rub out part of the first
. fighter when it is copied to the screen.
N $E9D9 Both addresses are one row before the start of the buffer, as the code
. which skips the rows always moves down by at least one.
  $E9D9,$06 Write the address of the row before #R$7C00 to *#R$ED95.
  $E9DF,$06 Write the address of the row before #R$7E00 to *#R$ED97.
N $E9E5 See how far apart the fighters are. The buffers are eight columns wide,
. so there's no overlap if they are eight or more columns apart.
  $E9E5,$07 Subtract *#R$ED86 from *#R$ED85.
  $E9EC,$02 Jump to #R$E9FF if the first fighter is further to the left.
  $E9EE,$03 Return if the fighters don't overlap.
N $E9F1 The first fighter is to the right, so skip some columns in the second
. buffer.
  $E9F1,$03 Write the number of columns to *#R$ED8A.
  $E9F4,$05 Write #N$08 to *#R$ED8E.
  $E9F9,$04 Write #N$00 to *#R$ED89.
  $E9FD,$02 Jump to #R$EA17.
N $E9FF The first fighter is to the left, so skip some columns in the first
. buffer.
@ $E9FF label=MergeFighters_FirstOnLeft
  $E9FF,$04 Write #N$00 to *#R$ED8A.
  $EA03,$07 Subtract *#R$ED85 from *#R$ED86.
  $EA0A,$03 Return if the fighters don't overlap.
  $EA0D,$03 Write the number of columns to *#R$ED89.
  $EA10,$07 Write the number of columns which are left to *#R$ED8E.
N $EA17 Do the same for the rows, in case one of the fighters is in the air.
@ $EA17 label=MergeFighters_Rows
  $EA17,$07 Find the top of the second fighter, using *#R$ED88.
  $EA1E,$07 Find the top of the first fighter, using *#R$ED87.
  $EA25,$03 Jump to #R$EA36 if the second fighter is higher.
N $EA28 The first fighter is higher, or they are level, so skip some rows in the
. first buffer.
  $EA28,$03 Write the number of rows to *#R$ED8B.
  $EA2B,$04 Write #N$00 to *#R$ED8C.
  $EA2F,$05 Write #N$40 to *#R$ED8D.
  $EA34,$02 Jump to #R$EA48.
N $EA36 The second fighter is higher, so skip some rows in the second buffer.
@ $EA36 label=MergeFighters_SecondHigher
  $EA36,$04 Write #N$00 to *#R$ED8B.
  $EA3A,$09 Write the number of rows which overlap to *#R$ED8D.
  $EA43,$05 Write the number of rows to skip to *#R$ED8C.
N $EA48 Find where the overlap starts in the first buffer.
@ $EA48 label=MergeFighters_FindSource
  $EA48,$03 Fetch the buffer address from *#R$ED95.
  $EA4B,$03 There are eight bytes in each row.
  $EA4E,$05 Set a counter to one more than *#R$ED8B.
N $EA53 Skip the rows which are above the overlap.
@ $EA53 label=MergeFighters_FindSource_Loop
  $EA53,$01 Move down one row.
  $EA54,$02 Decrease the row counter by one and loop back to #R$EA53 until it is
. zero.
  $EA56,$04 Add *#R$ED89 to the low byte of the address.
  $EA5A,$03 Add any carry to the high byte.
N $EA5D The high byte is ready, so finish the source address.
@ $EA5D label=MergeFighters_StoreSource
  $EA5D,$01 Store the low byte of the address.
  $EA5E,$01 Stash the source address on the stack.
N $EA5F Find where the overlap starts in the second buffer.
  $EA5F,$03 Fetch the buffer address from *#R$ED97.
  $EA62,$08 Set a counter to one more than *#R$ED8C, with eight bytes in each
. row.
N $EA6A Skip the rows above the overlap in this buffer too.
@ $EA6A label=MergeFighters_FindDestination_Loop
  $EA6A,$01 Move down one row.
  $EA6B,$02 Decrease the row counter by one and loop back to #R$EA6A until it is
. zero.
  $EA6D,$04 Add *#R$ED8A to the low byte of the address.
  $EA71,$03 Add any carry to the high byte.
N $EA74 The high byte is ready, so finish the destination address.
@ $EA74 label=MergeFighters_StoreDestination
  $EA74,$02 Store the destination address in #REGde.
  $EA76,$01 Restore the source address from the stack.
N $EA77 Work out the size of the overlap, and copy it.
  $EA77,$09 Set a counter to the number of rows, which is *#R$ED8D minus
. *#R$ED8B.
  $EA80,$09 The number of columns is *#R$ED8E minus *#R$ED8A.
N $EA89 Copy the overlap one row at a time.
@ $EA89 label=MergeFighters_Copy_Loop
  $EA89,$03 Stash the size and both addresses on the stack.
  $EA8C,$04 Copy one row of the overlap.
  $EA90,$01 Restore the destination address from the stack.
  $EA91,$06 Move down one row in the second buffer.
N $EA97 The high byte is ready, so finish moving down. Then do the same for the
. first buffer.
@ $EA97 label=MergeFighters_NextSourceRow
  $EA97,$01 Store the low byte of the address.
  $EA98,$01 Restore the source address from the stack.
  $EA99,$06 Move down one row in the first buffer.
N $EA9F Both addresses are ready for the next row.
@ $EA9F label=MergeFighters_NextRow
  $EA9F,$01 Store the low byte of the address.
  $EAA0,$01 Restore the size from the stack.
  $EAA1,$02 Decrease the row counter by one and loop back to #R$EA89 until it is
. zero.
  $EAA3,$01 Return.

c $EAA4 Perform Up Punch
@ $EAA4 label=PerformUpPunch
D $EAA4 The action for punching while pressing up. Much of the code for the
. player's actions also has a path for the opponent, as Blues uses the same list
. of actions as Oolong.
R $EAA4 IX Fighter state
E $EAA4 View the equivalent code in;
. #LIST
. { #YAKFOTHER$E4F1@bank7 }
. LIST#
  $EAA4,$04 Set the flag which shows that the fighter is attacking.
  $EAA8,$04 Set the frame to #N$04.
  $EAAC,$04 Lift the fighter off the ground.
  $EAB0,$03 Call #R$ED43.
  $EAB3,$04 Test which fighter this is.
  $EAB7,$02 Hold this frame for #N$03 trips around the loop.
N $EAB9 The other actions join in here to hold their last frame.
@ $EAB9 label=HoldLastFrame
  $EAB9,$03 Jump to #R$EACD if this is the player.
N $EABC Set how long the opponent holds this frame.
@ $EABC label=HoldOpponentFrame
  $EABC,$03 Write the length of time to *#R$ED82.
  $EABF,$06 Write #R$E64C to *#R$ED7B.
  $EAC5,$05 Set the flag in *#R$ED76 which shows that the opponent is busy.
  $EACA,$03 Jump to #R$E406.
N $EACD Set how long the player holds this frame.
@ $EACD label=HoldPlayerFrame
  $EACD,$03 Write the length of time to *#R$ED81.
  $EAD0,$06 Write #R$E664 to *#R$ED79.
  $EAD6,$05 Set the flag in *#R$ED76 which shows that the player is busy.
  $EADB,$03 Jump to #R$E447.

c $EADE Perform Up Kick
@ $EADE label=PerformUpKick
D $EADE The action for kicking while pressing up.
R $EADE IX Fighter state
E $EADE View the equivalent code in;
. #LIST
. { #YAKFOTHER$E4C5@bank7 }
. LIST#
  $EADE,$04 Set the flag which shows that the fighter is attacking.
  $EAE2,$04 Set the frame to #N$05.
  $EAE6,$03 Call #R$ED43.
  $EAE9,$04 Test which fighter this is.
  $EAED,$05 Jump to #R$EAB9 to hold this frame for #N$03 trips around the loop.

c $EAF2 Perform Up Right Punch
@ $EAF2 label=PerformUpRightPunch
D $EAF2 The action for punching while pressing up and right. It rises, holds and
. then comes back down.
R $EAF2 IX Fighter state
E $EAF2 View the equivalent code in;
. #LIST
. { #YAKFOTHER$E6A2@bank7 }
. LIST#
  $EAF2,$04 Set the frame to #N$06.
  $EAF6,$04 Lift the fighter off the ground.
  $EAFA,$03 Call #R$ED43.
  $EAFD,$03 Carry on from #R$EB1C next time.
N $EB00 Set the routine which carries on with this action. The address is in
. #REGhl.
@ $EB00 label=SetNextRoutine
  $EB00,$06 Jump to #R$EB11 if this is the player.
  $EB06,$03 Write the address to *#R$ED7B.
  $EB09,$05 Set the flag in *#R$ED76 which shows that the opponent is busy.
  $EB0E,$03 Jump to #R$E406.
N $EB11 Do the same for the player.
@ $EB11 label=SetNextRoutine_Player
  $EB11,$03 Write the address to *#R$ED79.
  $EB14,$05 Set the flag in *#R$ED76 which shows that the player is busy.
  $EB19,$03 Jump to #R$E447.
N $EB1C Hold at the top. This is the only part which can hit anyone.
@ $EB1C label=PerformUpRightPunch_Top
  $EB1C,$04 Set the flag which shows that the fighter is attacking.
  $EB20,$04 Lift the fighter even higher.
  $EB24,$08 Jump to #R$E5F7 to hold this for #N$03 trips around the loop, then
. carry on from #R$EB2C.
N $EB2C Come back down.
@ $EB2C label=PerformUpRightPunch_Land
  $EB2C,$04 Clear the flag which shows that the fighter is attacking.
  $EB30,$04 Lower the fighter, but not all the way to the ground.
  $EB34,$04 Test which fighter this is.
  $EB38,$05 Jump to #R$EAB9 to hold this for one more trip around the loop.

c $EB3D Perform Up Left Kick
@ $EB3D label=PerformUpLeftKick
D $EB3D The action for kicking while pressing up and left.
R $EB3D IX Fighter state
E $EB3D View the equivalent code in;
. #LIST
. { #YAKFOTHER$E7D5@bank7 }
. LIST#
  $EB3D,$04 Set the flag which shows that the fighter is attacking.
  $EB41,$04 Set the frame to #N$13.
  $EB45,$03 Call #R$ED43.
  $EB48,$04 Test which fighter this is.
  $EB4C,$05 Jump to #R$EAB9 to hold this frame for #N$03 trips around the loop.

c $EB51 Crouch
@ $EB51 label=Crouch
D $EB51 The action for pressing down, which lasts until the controls change.
R $EB51 IX Fighter state
E $EB51 View the equivalent code in;
. #LIST
. { #YAKFOTHER$E44F@bank7 }
. { #YAKFTWO$D637 }
. LIST#
  $EB51,$04 Set the frame to #N$15.
  $EB55,$06 Jump to #R$EB00 to carry on from #R$EB5B next time.
N $EB5B Stay crouched until something else is pressed.
@ $EB5B label=Crouch_Loop
  $EB5B,$03 Call #R$E459.
  $EB5E,$04 Compare the action with *#R$ED75.
  $EB62,$04 Write the action to *#R$ED75.
  $EB66,$03 Jump to #R$E447 if the action hasn't changed.
N $EB69 The new action has just been stored as the last one. If something is
. still being pressed, it won't do anything until the controls change again.
  $EB69,$03 Call #R$E5B4.
  $EB6C,$03 Jump to #R$E447.

c $EB6F Jump Left
@ $EB6F label=JumpLeft
D $EB6F The action for pressing up and left. The player can only jump the way
. they are facing. Blues also uses this from far away, but always jumps towards
. the player.
R $EB6F IX Fighter state
E $EB6F View the equivalent code in;
. #LIST
. { #YAKFOTHER$E1C9@bank7 }
. { #YAKFTWO$D8E7 }
. LIST#
  $EB6F,$06 Jump to #R$EB7B if this is the player.
  $EB75,$06 Jump to #R$EB8F if the opponent is facing right.
N $EB7B This is the player, or an opponent who is facing left.
@ $EB7B label=JumpLeft_TestDirection
  $EB7B,$06 Jump to #R$EBFF if the fighter is facing right.
  $EB81,$04 Set the speed to move #N$08 pixels to the left at each step.
  $EB85,$03 Jump to #R$EB99.

c $EB88 Jump Up
@ $EB88 label=JumpUp
D $EB88 The action for pressing up.
R $EB88 IX Fighter state
E $EB88 View the equivalent code in;
. #LIST
. { #YAKFOTHER$E41C@bank7 }
. { #YAKFTWO$D805 }
. LIST#
  $EB88,$04 Set the speed to #N($00), to go straight up.
  $EB8C,$03 Jump to #R$EB99.

c $EB8F Jump Right
@ $EB8F label=JumpRight
D $EB8F The action for pressing up and right.
R $EB8F IX Fighter state
E $EB8F View the equivalent code in;
. #LIST
. { #YAKFOTHER$E250@bank7 }
. { #YAKFTWO$D8E7 }
. LIST#
  $EB8F,$06 Jump to #R$EBFF if the fighter is facing left.
  $EB95,$04 Set the speed to move #N$08 pixels to the right at each step.
N $EB99 All of the jumps carry on from here.
@ $EB99 label=Jump_Start
  $EB99,$04 Test which fighter this is.
N $EB9D #HTML(#AUDIO0(jump.wav)(#INCLUDE(Jump)))
  $EB9D,$02 Load the sound for a jump.
  $EB9F,$02 Jump to #R$EBA6 if this is the opponent.
  $EBA1,$03 Write the sound to *#R$F31F.
  $EBA4,$02 Jump to #R$EBA9.
N $EBA6 This is the opponent, who has their own sound.
@ $EBA6 label=Jump_OpponentSound
  $EBA6,$03 Write the sound to *#R$F320.
N $EBA9 The sound is ready for either fighter, so start the jump.
@ $EBA9 label=Jump_SetFrame
  $EBA9,$04 Set the frame to #N$14.
N $EBAD Don't let the fighter leave the screen.
  $EBAD,$06 Add the speed to the horizontal position.
  $EBB3,$08 Jump to #R$EBBE if this is past either edge.
  $EBBB,$03 Store the new position.
N $EBBE At the edge of the screen, the fighter just jumps straight up.
@ $EBBE label=Jump_SetHeights
  $EBBE,$0E Start at the beginning of #R$EDC5, with a counter of #N$0F steps.
  $EBCC,$06 Jump to #R$EB00 to carry on from #R$EBD2 next time.
N $EBD2 Move along the jump, using the heights at #R$EDC5.
@ $EBD2 label=Jump_Loop
  $EBD2,$06 Add the speed to the horizontal position.
  $EBD8,$08 Jump to #R$EBE3 if this is past either edge.
  $EBE0,$03 Store the new position.
N $EBE3 At the edge of the screen, only the height changes.
@ $EBE3 label=Jump_NextStep
  $EBE3,$05 Decrease the step counter by one, and jump to #R$EBFF when it is
. zero.
  $EBE8,$07 Fetch the next height.
  $EBEF,$07 Move on to the next height, ready for next time.
  $EBF6,$03 Store the height.
  $EBF9,$06 Jump to #R$EB00 to carry on from #R$EBD2 next time.
N $EBFF The jump is over, or the fighter was facing the wrong way to start it.
@ $EBFF label=Jump_Finish
  $EBFF,$04 Use the standing frame.
  $EC03,$04 Test which fighter this is.
  $EC07,$05 Jump to #R$EAB9 to hold this for one trip around the loop.

c $EC0C Walk Left
@ $EC0C label=WalkLeft
D $EC0C The action for pressing left. Opponents also use this to walk in either
. direction, as they try to stay close to the player without getting too close.
R $EC0C IX Fighter state
E $EC0C View the equivalent code in;
. #LIST
. { #YAKFOTHER$E455@bank7 }
. { #YAKFTWO$D792 }
. LIST#
  $EC0C,$03 Call #R$EC93.
  $EC0F,$06 Jump to #R$EC3C if this is the player.
  $EC15,$07 Jump to #R$ECA4 if the opponent is facing right.
N $EC1C The opponent is facing left, so the player is to the left of them.
@ $EC1C label=WalkLeft_TestDistance
  $EC1C,$07 Jump to #R$EC3C if *#R$ED83 is #N$2C or more, to keep walking.
  $EC23,$05 Jump to #R$ECE5 if it is less than #N($14), to back away.
N $EC28 The opponent is close enough, so take one last step.
@ $EC28 label=WalkLeft_LastStep
  $EC28,$07 Jump to #R$EC34 if the opponent is at the left edge.
  $EC2F,$05 Move #N$04 pixels to the left using #R$EC7A.
N $EC34 The opponent has finished walking, so they are free to choose a new
. action.
@ $EC34 label=WalkLeft_Finish
  $EC34,$05 Clear the flag in *#R$ED76 which shows that the opponent is busy.
  $EC39,$03 Jump to #R$E406.
N $EC3C Take a step to the left. The player only takes one step at a time, but
. an opponent keeps going.
@ $EC3C label=WalkLeft_TakeStep
  $EC3C,$07 Jump to #R$EC48 if the fighter is at the left edge.
  $EC43,$05 Move #N$04 pixels to the left using #R$EC7A.
N $EC48 The step has been taken, or there was no room for it.
@ $EC48 label=WalkLeft_Continue
  $EC48,$07 Jump to #R$E447 if this is the player.
  $EC4F,$06 Jump to #R$EB00 to carry on from #R$EC1C next time.
N $EC55 The opponent is too close, so back away to the left.
@ $EC55 label=BackAwayLeft
  $EC55,$08 Jump to #R$EC28 if *#R$ED83 is #N$10 or more, as this is far enough.
  $EC5D,$07 Jump to #R$EC6F if the opponent isn't at the left edge.
N $EC64 There's no more room on this side, so go past the player instead.
  $EC64,$05 Move #N$04 pixels to the right using #R$EC7A.
  $EC69,$06 Jump to #R$EB00 to carry on from #R$ECE5 next time.
N $EC6F There is still room, so keep going.
@ $EC6F label=BackAwayLeft_TakeStep
  $EC6F,$05 Move #N$04 pixels to the left using #R$EC7A.
  $EC74,$06 Jump to #R$EB00 to carry on from #R$EC55 next time.
N $EC7A Move a fighter sideways and switch between the two walking frames. The
. distance to move is in #REGa.
@ $EC7A label=Walk_Step
  $EC7A,$06 Add the distance to the horizontal position.
  $EC80,$08 Switch to the other walking frame.
  $EC88,$05 Return if this is the opponent.
N $EC8D Forget the last action, so that the player keeps walking for as long as
. the controls are held.
  $EC8D,$05 Write #N$FF to *#R$ED75.
  $EC92,$01 Return.
N $EC93 Clear the sound for this fighter.
@ $EC93 label=Walk_ClearSound
  $EC93,$04 Test which fighter this is.
  $EC97,$02 Load #N($00), for no sound.
  $EC99,$02 Jump to #R$ECA0 if this is the opponent.
  $EC9B,$03 Write this to *#R$F31F.
  $EC9E,$02 Jump to #R$ECA3.
N $ECA0 This is the opponent, who has their own sound.
@ $ECA0 label=Walk_ClearOpponentSound
  $ECA0,$03 Write this to *#R$F320.
N $ECA3 The sound has been cleared for the right fighter.
@ $ECA3 label=Walk_ClearSound_Return
  $ECA3,$01 Return.

c $ECA4 Walk Right
@ $ECA4 label=WalkRight
D $ECA4 The action for pressing right. This works in the same way as #R$EC0C.
R $ECA4 IX Fighter state
E $ECA4 View the equivalent code in;
. #LIST
. { #YAKFOTHER$E48D@bank7 }
. { #YAKFTWO$D792 }
. LIST#
  $ECA4,$03 Call #R$EC93.
  $ECA7,$06 Jump to #R$ECCC if this is the player.
  $ECAD,$07 Jump to #R$ECCC if *#R$ED83 is #N$2C or more, to keep walking.
  $ECB4,$04 Jump to #R$EC55 if it is less than #N($14), to back away.
N $ECB8 The opponent is close enough, so take one last step.
@ $ECB8 label=WalkRight_LastStep
  $ECB8,$07 Jump to #R$ECC4 if the opponent is at the right edge.
  $ECBF,$05 Move #N$04 pixels to the right using #R$EC7A.
N $ECC4 The opponent has finished walking, so they are free to choose a new
. action.
@ $ECC4 label=WalkRight_Finish
  $ECC4,$05 Clear the flag in *#R$ED76 which shows that the opponent is busy.
  $ECC9,$03 Jump to #R$E406.
N $ECCC Take a step to the right.
@ $ECCC label=WalkRight_TakeStep
  $ECCC,$07 Jump to #R$ECD8 if the fighter is at the right edge.
  $ECD3,$05 Move #N$04 pixels to the right using #R$EC7A.
N $ECD8 The step has been taken, or there was no room for it.
@ $ECD8 label=WalkRight_Continue
  $ECD8,$07 Jump to #R$E447 if this is the player.
  $ECDF,$06 Jump to #R$EB00 to carry on from #R$ECA4 next time.
N $ECE5 The opponent is too close, so back away to the right.
@ $ECE5 label=BackAwayRight
  $ECE5,$08 Jump to #R$ECB8 if *#R$ED83 is #N$10 or more, as this is far enough.
  $ECED,$07 Jump to #R$ECFF if the opponent isn't at the right edge.
N $ECF4 There's no more room on this side, so go past the player instead.
  $ECF4,$05 Move #N$04 pixels to the left using #R$EC7A.
  $ECF9,$06 Jump to #R$EB00 to carry on from #R$EC55 next time.
N $ECFF There is still room, so keep going.
@ $ECFF label=BackAwayRight_TakeStep
  $ECFF,$05 Move #N$04 pixels to the right using #R$EC7A.
  $ED04,$06 Jump to #R$EB00 to carry on from #R$ECE5 next time.

c $ED0A Switch Attack
@ $ED0A label=SwitchAttack
D $ED0A Switches between punching and kicking when the key is released.
E $ED0A View the equivalent code in;
. #LIST
. { #YAKFOTHER$F195@bank7 }
. LIST#
N $ED0A The key is pressed, so just remember this. The flags are kept, as
. #R$E459 still needs them.
  $ED0A,$01 Stash the flags on the stack.
  $ED0B,$05 Set the flag in *#R$ED76 which shows that the switch key is held.
  $ED10,$01 Restore the flags from the stack.
  $ED11,$01 Return.
N $ED12 The key isn't pressed, so switch if it has just been released.
@ $ED12 label=SwitchAttack_Released
  $ED12,$06 Return if the switch key wasn't being held.
  $ED18,$02 Clear the flag, as it has been released.
M $ED1A,$08 Flip *#R$ED78 between punching and kicking.
  $ED1A,$03 Fetch *#R$ED78.
  $ED1D,$02,b$01 Flip all of the bits.
  $ED1F,$03 Write it back to *#R$ED78.
  $ED22,$02 Jump to #R$ED29 if this is now set to kick.
N $ED24 Show the punch indicator.
@ $ED24 label=ShowPunchIndicator
  $ED24,$03 Point #REGhl at #R$7B90.
  $ED27,$02 Jump to #R$ED2C.
N $ED29 Show the kick indicator instead.
@ $ED29 label=ShowKickIndicator
  $ED29,$03 Point #REGhl at #R$7BB0.
N $ED2C Use these graphics as the UDGs, so that the indicator can be printed.
@ $ED2C label=ShowIndicator
  $ED2C,$03 Write the address to *#SKOOLKID$5C7B(UDG).
  $ED2F,$09 Set the print position to row #N($02), column #N$0E using
. #SKOOLKID$0010(PRINT_A_1).
  $ED38,$02 Start with the first UDG.
  $ED3A,$02 Set a counter for the four UDGs.
N $ED3C The four UDGs sit side by side to make up the whole indicator.
@ $ED3C label=ShowIndicator_Loop
  $ED3C,$03 Print this UDG using #SKOOLKID$0010(PRINT_A_1), keeping a copy of
. it on the stack.
  $ED3F,$01 Move on to the next UDG.
  $ED40,$02 Decrease the counter by one and loop back to #R$ED3C until it is
. zero.
  $ED42,$01 Return.

c $ED43 Lunge Fighter
@ $ED43 label=LungeFighter
D $ED43 Moves a fighter forwards for an attack, and remembers where they were.
R $ED43 IX Fighter state
  $ED43,$06 Store the current position, so that #R$E5B4 can move the fighter
. back afterwards.
  $ED49,$06 Jump to #R$ED56 if the fighter is facing right.
  $ED4F,$03 Return if the fighter is at the left edge.
  $ED52,$02 Move #N$04 pixels to the left.
  $ED54,$02 Jump to #R$ED5B.
N $ED56 The fighter is facing right.
@ $ED56 label=LungeFighter_Right
  $ED56,$03 Return if the fighter is at the right edge.
  $ED59,$02 Move #N$04 pixels to the right.
N $ED5B #REGa holds the distance to move, which is negative for the left.
@ $ED5B label=LungeFighter_Move
  $ED5B,$06 Update the horizontal position.
  $ED61,$04 Set the flag which shows that the fighter has lunged.
  $ED65,$01 Return.

g $ED66 Fight Variables
@ $ED66 label=FightVariables
D $ED66 Everything which #R$E38C keeps track of during a fight.
E $ED66 View the equivalent data in;
. #LIST
. { #YAKFOTHER$B9D2 }
. { #YAKFOTHER$BAE1 }
. { #YAKFTWO$D894 }
. LIST#
B $ED66,$01 Column of the projectile.
@ $ED67 label=Projectile_Row
B $ED67,$01 Row of the projectile.
@ $ED68 label=Projectile_Direction
B $ED68,$01 #N$00 if the projectile moves right, or #N$01 if it moves left.
@ $ED69 label=Projectile_Collision
B $ED69,$01 Collision data for the projectile.
@ $ED6A label=Projectile_State
B $ED6A,$01 #N$00 if there is no projectile.
@ $ED6B label=Projectile_Path
W $ED6B,$02 Position in the path of the projectile.
@ $ED6D label=Opponent_Delay
B $ED6D,$01 Time until the opponent makes a decision.
@ $ED6E label=Opponent_WalkCountdown
B $ED6E,$01 Decisions left until the opponent has to walk.
@ $ED6F label=Opponent_DelayReset
B $ED6F,$01 Time between decisions.
@ $ED70 label=Random_Pointer
W $ED70,$02 Random number pointer.
@ $ED72 label=Controls_Port
B $ED72,$01 Port used by the selected controls.
@ $ED73 label=Controls_Pointer
W $ED73,$02 Selected controls.
@ $ED75 label=Controls_LastAction
B $ED75,$01 The last action which the controls asked for.
@ $ED76 label=Fight_Flags
B $ED76,$01 Flags: bits 0 and 1 are set when the opponent and the player are
. busy, bit 2 when they are far apart, and bit 7 when the switch key is held.
@ $ED77 label=Hit_Pressed
B $ED77,$01 #N$FF if hit is pressed.
@ $ED78 label=Attack_Type
B $ED78,$01 #N$00 for punch, or #N$FF for kick.
@ $ED79 label=Player_Routine
W $ED79,$02 Routine which carries on with the current action of the player.
@ $ED7B label=Opponent_Routine
W $ED7B,$02 Routine which carries on with the current action of the opponent.
@ $ED7D label=Opponent_Data
W $ED7D,$02 Entry for the opponent in #R$772E.
@ $ED7F label=Player_Action
B $ED7F,$01 Chosen action for the player.
@ $ED80 label=Opponent_Action
B $ED80,$01 Chosen action for the opponent.
@ $ED81 label=Player_Timer
B $ED81,$01 Time left for the current action of the player.
@ $ED82 label=Opponent_Timer
B $ED82,$01 Time left for the current action of the opponent.
@ $ED83 label=Fighter_Distance
B $ED83,$01 Distance between the fighters.
@ $ED84 label=Drawing_Order
B $ED84,$01 #N$01 if the opponent is drawn on top.
N $ED85 These are used by #R$E9D9 to find where the fighters overlap.
@ $ED85 label=Overlap_FirstColumn
B $ED85,$01 Column of the fighter which is drawn first.
@ $ED86 label=Overlap_SecondColumn
B $ED86,$01 Column of the fighter which is drawn second.
@ $ED87 label=Overlap_FirstHeight
B $ED87,$01 Height of the first fighter, which is #N$08 on the ground.
@ $ED88 label=Overlap_SecondHeight
B $ED88,$01 Height of the second fighter, which is #N$08 on the
. ground.
@ $ED89 label=Overlap_FirstLeft
B $ED89,$01 Columns to skip in the buffer for the first fighter.
@ $ED8A label=Overlap_SecondLeft
B $ED8A,$01 Columns to skip in the buffer for the second fighter.
@ $ED8B label=Overlap_FirstTop
B $ED8B,$01 Rows to skip in the buffer for the first fighter.
@ $ED8C label=Overlap_SecondTop
B $ED8C,$01 Rows to skip in the buffer for the second fighter.
@ $ED8D label=Overlap_Bottom
B $ED8D,$01 Where the overlap ends, in rows.
@ $ED8E label=Overlap_Right
B $ED8E,$01 Where the overlap ends, in columns.
@ $ED8F label=Player_Frame
W $ED8F,$02 Frame address for the player.
@ $ED91 label=Opponent_Frame
W $ED91,$02 Frame address for the opponent.
@ $ED93 label=Stack_Backup
W $ED93,$02 The stack pointer, while #R$E84A is using it.
@ $ED95 label=Overlap_Source
W $ED95,$02 Buffer for the first fighter.
@ $ED97 label=Overlap_Destination
W $ED97,$02 Buffer for the second fighter.
@ $ED99 label=Row_Pointer
W $ED99,$02 Position in #R$766E.
@ $ED9B label=Fighter_Column
W $ED9B,$02 Screen column of the fighter being drawn.
@ $ED9D label=Row_Mask
B $ED9D,$08 Mask for the row being drawn.
@ $EDA5 label=Row_Graphic
B $EDA5,$08 Graphic for the row being drawn.
@ $EDAD label=Row_Flipped
B $EDAD,$10,$08 Flipped mask and graphic.
@ $EDBD label=Hit_State
B $EDBD,$01 #N$00 for no hit, #N$01 if the opponent was hit, or #N$02 if the
. player was hit.
@ $EDBE label=Hit_Height
B $EDBE,$01 Height of the attack.
@ $EDBF label=Hit_Ink
B $EDBF,$01 INK used for the hit mark.
@ $EDC0 label=Hit_Attribute
B $EDC0,$01 Attribute which was behind the hit mark.
@ $EDC1 label=Hit_AttributeAddress
W $EDC1,$02 Attribute buffer address of the hit mark.
@ $EDC3 label=Player_Energy
B $EDC3,$01 Energy left for the player.
@ $EDC4 label=Opponent_Energy
B $EDC4,$01 Energy left for the opponent.
@ $EDC5 label=Table_JumpHeights
B $EDC5,$0E Vertical position at each step of a jump.

c $EDD3 Check For Hits
@ $EDD3 label=CheckForHits
D $EDD3 Uses #R$7940 to see if a fighter or a projectile has landed a hit. If
. so, #R$EFE1 deals with it afterwards.
E $EDD3 View the equivalent code in;
. #LIST
. { #YAKFOTHER$C000@bank0 }
. { #YAKFOTHER$C027@bank0 }
. { #YAKFOTHER$C1D9@bank0 }
. { #YAKFOTHER$F5D7@bank7 }
. { #YAKFTWO$BF6F }
. { #YAKFTWO$C428 }
. LIST#
N $EDD3 Start with the projectile, which can only hit the player.
  $EDD3,$06 Jump to #R$EE1A if *#R$ED6A shows that there is no projectile.
  $EDD9,$04 Fetch *#R$ED69.
  $EDDD,$03 Write this to *#R$EDBE.
  $EDE0,$03 Call #R$EE42.
  $EDE3,$02 Jump to #R$EE1A if the projectile has no height to hit at.
  $EDE5,$03 Jump to #R$EE1A if the player can't be hit at this height.
  $EDE8,$07 Fetch the current frame of the player.
  $EDEF,$04 Point #REGix at #R$772E.
  $EDF3,$03 Call #R$EE95.
N $EDF6 Work out how far the projectile is from the player.
  $EDF6,$09 Convert *#R$ED66 to a horizontal position.
  $EDFF,$09 Subtract the position of the player, and jump to #R$EE0C if the
. projectile is to the right of it.
  $EE08,$04 The projectile is to the left, so measure from the other side of the
. player.
N $EE0C #REGa holds the distance to the projectile. See if it's inside either of
. the ranges where the player can be hit.
@ $EE0C label=CheckForHits_TestProjectileFirstRange
  $EE0C,$03 Jump to #R$EE13 if this is past the end of the first range.
  $EE0F,$04 Jump to #R$EF4A if this is inside the first range.
N $EE13 It isn't inside the first range, so try the second one.
@ $EE13 label=CheckForHits_TestProjectileSecondRange
  $EE13,$03 Jump to #R$EE1A if this is past the end of the second range.
  $EE16,$04 Jump to #R$EF4A if this is inside the second range.
N $EE1A The projectile hasn't hit anything, so look at the two fighters.
@ $EE1A label=CheckForHits_Fighters
  $EE1A,$04 Point #REGix at the entry for the opponent, using *#R$ED7D.
  $EE1E,$06 Fetch the address of their collision data.
  $EE24,$07 Fetch the current frame of the opponent.
  $EE2B,$09 Move on to the collision data for this frame, which is eight bytes
. for each one.
  $EE34,$03 Point #REGix at the collision data for this frame (using the
. stack).
  $EE37,$03 Fetch how far the opponent can reach.
  $EE3A,$03 Fetch the heights for the opponent.
  $EE3D,$03 Call #R$EE42.
  $EE40,$02 Jump to #R$EE76.
N $EE42 Compare the attacking and defending heights. #REGe holds the heights for
. whoever is attacking the player. This returns the height of their attack in
. #REGa, and the heights where the player can't be hit in #REGc.
@ $EE42 label=CheckForHits_CompareHeights
  $EE42,$01 Stash the reach of the opponent on the stack.
  $EE43,$0A Fetch the address of the collision data for the player.
  $EE4D,$07 Fetch the current frame of the player.
  $EE54,$09 Move on to the collision data for this frame.
  $EE5D,$03 Point #REGix at the collision data for this frame (using the
. stack).
  $EE60,$01 Restore the reach of the opponent from the stack.
  $EE61,$03 Fetch how far the player can reach.
  $EE64,$03 Fetch the heights for the player.
M $EE67,$04 Store the heights where the player can't be hit in #REGc.
  $EE67,$01 Copy the heights for the player.
  $EE68,$02,b$01 Keep only bits 0-3.
  $EE6A,$01 Store the result in #REGc.
  $EE6B,$09 Fetch the height of the attack on the player, from bits 4-7.
  $EE74,$01 Set the zero flag if there is no attack.
  $EE75,$01 Return.
N $EE76 See if the opponent can hit the player.
@ $EE76 label=CheckForHits_TestOpponentAttack
  $EE76,$02 Jump to #R$EE7C if this frame of the opponent isn't an attack.
  $EE78,$04 Jump to #R$EF19 if the player can be hit at this height.
N $EE7C The opponent missed, so see if the player can hit the opponent.
@ $EE7C label=CheckForHits_TestPlayerAttack
M $EE7C,$04 Store the heights where the opponent can't be hit in #REGc.
  $EE7C,$01 Copy the heights for the opponent.
  $EE7D,$02,b$01 Keep only bits 0-3.
  $EE7F,$01 Store the result in #REGc.
  $EE80,$09 Fetch the height of the attack by the player, from bits 4-7.
  $EE89,$03 Jump to #R$EE90 if this frame of the player isn't an attack.
  $EE8C,$04 Jump to #R$EED4 if the opponent can be hit at this height.
N $EE90 Nobody was hit this time.
@ $EE90 label=CheckForHits_NoHit
  $EE90,$04 Write #N$00 to *#R$EDBD.
  $EE94,$01 Return.
N $EE95 Fetch the ranges for the height of the attack. #REGix is the entry for
. the defender, #REGc is their frame and #REGa is the heights byte of the
. attacker. The two ranges are returned in #REGb and #REGc, and in #REGd and
. #REGe.
@ $EE95 label=CheckForHits_FetchRanges
  $EE95,$01 Stash the reach of both fighters on the stack.
  $EE96,$06 Fetch the address of the collision data for the defender.
  $EE9C,$09 Move on to the collision data for this frame.
M $EEA5,$0F Turn the height into an offset, which is #N($00) for high, #N($02)
. for middle or #N$04 for low.
  $EEA5,$08 Move the height down to the lowest bits.
  $EEAD,$02,b$01 Keep only bits 1-2.
  $EEAF,$05 Swap the order, so that the highest comes first.
  $EEB4,$03 Add the offset to the address.
N $EEB7 The end of each range is in bits 4-7 and the start is in bits 0-3. They
. count in steps of four pixels.
M $EEB7,$07 Store the pixel after the end of the first range in #REGb.
  $EEB7,$01 Fetch the first range.
  $EEB8,$02,b$01 Keep only bits 4-7.
  $EEBA,$04 Convert this to pixels, and add one.
M $EEBE,$06 Store the start of the first range in #REGc.
  $EEBE,$01 Fetch the first range again.
  $EEBF,$02,b$01 Keep only bits 0-3.
  $EEC1,$03 Convert this to pixels.
  $EEC4,$01 Move on to the second range.
M $EEC5,$07 Store the pixel after the end of the second range in #REGd.
  $EEC5,$01 Fetch the second range.
  $EEC6,$02,b$01 Keep only bits 4-7.
  $EEC8,$04 Convert this to pixels, and add one.
M $EECC,$06 Store the start of the second range in #REGe.
  $EECC,$01 Fetch the second range again.
  $EECD,$02,b$01 Keep only bits 0-3.
  $EECF,$03 Convert this to pixels.
  $EED2,$01 Restore the reach of both fighters from the stack.
  $EED3,$01 Return.
N $EED4 The player is attacking at a height where the opponent can be hit, so
. check the distance.
@ $EED4 label=CheckForHits_PlayerRange
  $EED4,$07 Fetch the current frame of the opponent.
  $EEDB,$04 Point #REGix at the entry for the opponent, using *#R$ED7D.
  $EEDF,$04 Write the heights for the player to *#R$EDBE.
  $EEE3,$03 Call #R$EE95.
  $EEE6,$04 Subtract the reach of the player from *#R$ED83.
  $EEEA,$03 Jump to #R$EEF0 if this is past the end of the first range.
  $EEED,$03 Jump to #R$EEF8 if this is inside the first range.
N $EEF0 It isn't inside the first range, so try the second one.
@ $EEF0 label=CheckForHits_PlayerSecondRange
  $EEF0,$04 Jump to #R$EE90 if this is past the end of the second range.
  $EEF4,$04 Jump to #R$EE90 if this is before the start of the second range.
N $EEF8 The distance is right, but the frame can stay up after the attack has
. finished.
@ $EEF8 label=CheckForHits_OpponentHit
  $EEF8,$0B Jump to #R$EE90 if the player is no longer attacking.
  $EF03,$05 Write #N$01 to *#R$EDBD.
N $EF08 #HTML(#AUDIO0(hit.wav)(#INCLUDE(Hit)))
  $EF08,$05 Write #N$02 to *#R$F320.
  $EF0D,$05 Write #INK$02 to *#R$EDBF.
  $EF12,$04 Point #REGix at #R$792C.
  $EF16,$03 Jump to #R$EF65.
N $EF19 The opponent is attacking at a height where the player can be hit, so
. check the distance.
@ $EF19 label=CheckForHits_OpponentRange
  $EF19,$07 Fetch the current frame of the player.
  $EF20,$04 Point #REGix at #R$772E.
  $EF24,$04 Write the heights for the opponent to *#R$EDBE.
  $EF28,$03 Call #R$EE95.
  $EF2B,$04 Subtract the reach of the opponent from *#R$ED83.
  $EF2F,$03 Jump to #R$EF35 if this is past the end of the first range.
  $EF32,$03 Jump to #R$EF3D if this is inside the first range.
N $EF35 It isn't inside the first range, so try the second one.
@ $EF35 label=CheckForHits_OpponentSecondRange
  $EF35,$04 Jump to #R$EE7C if this is past the end of the second range.
  $EF39,$04 Jump to #R$EE7C if this is before the start of the second range.
N $EF3D The distance is right, but the frame can stay up after the attack has
. finished.
@ $EF3D label=CheckForHits_TestOpponentAttacking
  $EF3D,$0B Jump to #R$EE7C if the opponent is no longer attacking.
  $EF48,$02 Jump to #R$EF52.
N $EF4A The projectile hit the player.
@ $EF4A label=CheckForHits_ProjectileHit
  $EF4A,$04 Write #N$00 to *#R$ED6A.
  $EF4E,$02 Use #N$03 to show that this was a projectile.
  $EF50,$02 Jump to #R$EF54.
N $EF52 The opponent hit the player.
@ $EF52 label=CheckForHits_PlayerHit
  $EF52,$02 Use #N$02 to show that the player was hit.
N $EF54 #REGa shows what hit the player.
@ $EF54 label=CheckForHits_StorePlayerHit
  $EF54,$03 Write this to *#R$EDBD.
N $EF57 #HTML(#AUDIO0(hit.wav)(#INCLUDE(Hit)))
  $EF57,$05 Write #N$02 to *#R$F31F.
  $EF5C,$05 Write #INK$01 to *#R$EDBF.
  $EF61,$04 Point #REGix at #R$7936.
N $EF65 Work out where to show the hit mark, which is in front of the attacker
. at #REGix.
@ $EF65 label=FindHitPosition
  $EF65,$06 Jump to #R$EF85 if the attacker is facing left.
  $EF6B,$05 Test if it was the opponent who was hit.
  $EF70,$03 Fetch the horizontal position of the attacker.
  $EF73,$02 Jump to #R$EF78 if it was the opponent who was hit.
  $EF75,$01 Add the reach of the opponent.
  $EF76,$02 Jump to #R$EF79.
N $EF78 The player is the attacker, so use their reach instead.
@ $EF78 label=FindHitPosition_PlayerReachRight
  $EF78,$01 Add the reach of the player.
N $EF79 #REGa holds the position with the reach added, so turn it into a column.
@ $EF79 label=FindHitPosition_ColumnRight
  $EF79,$08 Convert the position to the nearest column.
  $EF81,$02 Move four columns to the right.
  $EF83,$02 Jump to #R$EF9A.
N $EF85 The attacker is facing left.
@ $EF85 label=FindHitPosition_Left
  $EF85,$05 Test if it was the opponent who was hit.
  $EF8A,$03 Fetch the horizontal position of the attacker.
  $EF8D,$02 Jump to #R$EF92 if it was the opponent who was hit.
  $EF8F,$01 Subtract the reach of the opponent.
  $EF90,$02 Jump to #R$EF93.
N $EF92 The player is the attacker, so use their reach instead.
@ $EF92 label=FindHitPosition_PlayerReachLeft
  $EF92,$01 Subtract the reach of the player.
N $EF93 #REGa holds the position with the reach taken away, so turn it into a
. column.
@ $EF93 label=FindHitPosition_ColumnLeft
  $EF93,$07 Convert the position to a column, and move one column to the right.
N $EF9A The column is ready for either direction.
@ $EF9A label=FindHitPosition_StoreColumn
  $EF9A,$04 Write the column to *#R$F0D2.
M $EF9E,$14 Convert the height of the attack to a row, and write it to *#R$F0D3.
  $EF9E,$0B Fetch the height of the attack from *#R$EDBE.
  $EFA9,$02,b$01 Keep only bits 1-2.
  $EFAB,$04 Subtract this from the lowest row.
  $EFAF,$03 Write the row to *#R$F0D3.
  $EFB2,$01 Store the row in #REGl.
N $EFB3 Find the attribute for the hit mark. There are #N$20 attributes in each
. row.
@ $EFB3 label=FindHitPosition_Attribute
  $EFB3,$02 Extend the row to #REGhl.
  $EFB5,$02 Set a counter to double the value five times.
N $EFB7 This is the same as multiplying the row by #N$20 to find where it
. starts.
@ $EFB7 label=FindHitPosition_Attribute_Loop
  $EFB7,$04 Double #REGhl.
  $EFBB,$02 Decrease the counter by one and loop back to #R$EFB7 until it is
. zero.
  $EFBD,$01 Add the column.
  $EFBE,$04 Add the start address, #N$5800 (attribute buffer).
  $EFC2,$03 Write the address to *#R$EDC1.
  $EFC5,$06 Return if this wasn't a projectile.
N $EFCB The mark for a projectile goes where the projectile was, so work out the
. address again.
  $EFCB,$04 Fetch the row from *#R$ED67.
  $EFCF,$03 Write it to *#R$F0D3.
  $EFD2,$04 Fetch the next column after *#R$ED66.
  $EFD6,$04 Write it to *#R$F0D2.
  $EFDA,$05 Write #N$02 to *#R$EDBD, as the player was hit.
  $EFDF,$02 Jump to #R$EFB3.

c $EFE1 Handler: Hit
@ $EFE1 label=Handler_Hit
D $EFE1 Marks where the hit landed, takes one unit of energy, and ends the fight
. if there is none left.
E $EFE1 View the equivalent code in;
. #LIST
. { #YAKFOTHER$AD27 }
. { #YAKFOTHER$B8C2 }
. { #YAKFTWO$C06C }
. { #YAKFTWO$C47A }
. LIST#
  $EFE1,$05 Return if *#R$EDBD shows that nobody was hit.
N $EFE6 Show the hit mark in the right colour.
  $EFE6,$03 Fetch the attribute address from *#R$EDC1.
  $EFE9,$04 Write the current attribute to *#R$EDC0.
  $EFED,$02,b$01 Remove the INK.
  $EFEF,$06 Add *#R$EDBF, and write the new attribute.
  $EFF5,$0B Call #R$F1ED for *#R$F0D3 and *#R$F0D2.
  $F000,$03 Point #REGde at #R$7BF8.
N $F003 #HTML(This changes the drawing instruction to <code>OR (HL)</code>, so
. the mark is added to what is already there.)
  $F003,$05 Write #N$B6 to *#R$F1E5.
  $F008,$03 Call #R$F1D4.
  $F00B,$07 Jump to #R$F027 if the player was hit.
N $F012 The opponent was hit, so remove a unit from the end of their energy bar.
N $F012 See #POKE(one_hit_kills,One Hit Kills).
  $F012,$07 Decrease *#R$EDC4 by one.
  $F019,$05 Write #COLOUR$07 to the address held by *#R$F0D0.
  $F01E,$04 Move to the previous unit in the energy bar.
  $F022,$03 Call #R$F290.
  $F025,$02 Jump to #R$F037.
N $F027 The player was hit, so do the same with their energy.
N $F027 See #POKE(infinite_energy,Infinite Energy).
@ $F027 label=Handler_Hit_Player
  $F027,$07 Decrease *#R$EDC3 by one.
  $F02E,$05 Write #COLOUR$07 to the address held by *#R$F0CE.
  $F033,$04 Move to the next unit in the energy bar.
N $F037 Stop everything for a moment, so that the hit mark can be seen.
@ $F037 label=Handler_Hit_Pause
  $F037,$02 Set a counter for #N$0A frames.
N $F039 Neither of the fighters moves during this pause.
@ $F039 label=Handler_Hit_Pause_Loop
  $F039,$01 Wait for the next frame.
  $F03A,$02 Decrease the frame counter by one and loop back to #R$F039 until it
. is zero.
  $F03C,$07 Put back the attribute which was behind the hit mark.
  $F043,$06 Jump to #R$F058 if the player has no energy left.
  $F049,$06 Jump to #R$F08A if the opponent has no energy left.
N $F04F The fight carries on. Cut short whatever both of the fighters are doing.
  $F04F,$08 Write #N$01 to *#R$ED82 and *#R$ED81.
  $F057,$01 Return.
N $F058 The player has lost.
@ $F058 label=Handler_Hit_PlayerLoses
  $F058,$05 Write #N$FF to *#R$F2FD.
  $F05D,$07 Call #R$F0AB for #R$7936.
  $F064,$08 Set the player to frame #N($02), as they have been knocked down.
  $F06C,$04 Put the player on the ground.
  $F070,$02 Set a counter to draw them #N$0F times.
N $F072 Keep switching between two frames, so that the player moves on the
. ground.
@ $F072 label=Handler_Hit_PlayerLoses_Loop
  $F072,$01 Stash the counter on the stack.
  $F073,$03 Call #R$E6CF.
  $F076,$0C Switch the player between frames #N$02 and #N$03.
  $F082,$02 Wait for two frames.
  $F084,$01 Restore the counter from the stack.
  $F085,$02 Decrease the counter by one and loop back to #R$F072 until it is
. zero.
  $F087,$03 Jump to #R$F0A9.
N $F08A The player has won.
@ $F08A label=Handler_Hit_PlayerWins
  $F08A,$04 Write #N$00 to *#R$F2FD.
  $F08E,$07 Call #R$F0AB for #R$792C.
  $F095,$08 Set the opponent to frame #N($02), as they have been knocked down.
  $F09D,$04 Put the opponent on the ground.
  $F0A1,$03 Call #R$E6CF.
  $F0A4,$02 Set a counter for #N$3C frames.
N $F0A6 Leave the opponent on the ground for just over a second.
@ $F0A6 label=Handler_Hit_PlayerWins_Loop
  $F0A6,$01 Wait for the next frame.
  $F0A7,$02 Decrease the frame counter by one and loop back to #R$F0A6 until it
. is zero.
N $F0A9 The fight is over, so leave #R$E38C altogether and go back to #R$731C.
@ $F0A9 label=Handler_Hit_EndFight
  $F0A9,$01 Remove the return address from the stack.
  $F0AA,$01 Return.

c $F0AB Drop Fighter
@ $F0AB label=DropFighter
D $F0AB Brings the winner of a fight back down to the ground, and stands them
. up.
R $F0AB IX Fighter state
  $F0AB,$04 Write #N$00 to *#R$F138.
  $F0AF,$05 Move the height down by #N$08 pixels.
  $F0B4,$04 Jump to #R$F0C4 if the fighter has reached the ground.
  $F0B8,$03 Store the new height.
  $F0BB,$02 Stash the fighter pointer on the stack.
  $F0BD,$03 Call #R$E6CF.
  $F0C0,$02 Restore the fighter pointer from the stack.
  $F0C2,$02 Jump to #R$F0AB.
N $F0C4 The fighter has landed.
@ $F0C4 label=DropFighter_Landed
  $F0C4,$05 Put the fighter exactly on the ground.
  $F0C9,$04 Use the standing frame.
  $F0CD,$01 Return.

g $F0CE Hit Variables
@ $F0CE label=HitVariables
D $F0CE Used by #R$EFE1.
E $F0CE View the equivalent data in;
. #LIST
. { #YAKFOTHER$B9BB }
. LIST#
W $F0CE,$02 Attribute buffer address of the energy bar for the player.
@ $F0D0 label=Opponent_EnergyBar
W $F0D0,$02 Attribute buffer address of the energy bar for the opponent.
@ $F0D2 label=Hit_Column
B $F0D2,$01 Column of the hit mark.
@ $F0D3 label=Hit_Row
B $F0D3,$01 Row of the hit mark.

c $F0D4 Perform Flying Attack
@ $F0D4 label=PerformFlyingAttack
D $F0D4 The special attack used by Buchu.
R $F0D4 IX Fighter state
E $F0D4 View the equivalent code in;
. #LIST
. { #YAKFOTHER$E94B@bank7 }
. { #YAKFOTHER$E9A7@bank7 }
. { #YAKFOTHER$EA03@bank7 }
. LIST#
N $F0D4 #HTML(#AUDIO0(jump.wav)(#INCLUDE(Jump)))
  $F0D4,$05 Write #N$03 to *#R$F320.
  $F0D9,$04 Set the frame to #N$05.
  $F0DD,$04 Set the flag which shows that the opponent is attacking.
M $F0E1,$08 Line the opponent up with a column.
  $F0E1,$03 Fetch the horizontal position.
  $F0E4,$02,b$01 Remove bits 0-2.
  $F0E6,$03 Store the new position.
  $F0E9,$05 Write #N$28 to *#R$ED82.
  $F0EE,$05 Write #N$FF to *#R$F138.
  $F0F3,$06 Jump to #R$F0FF if the opponent is facing left.
  $F0F9,$04 Set the speed to move #N$08 pixels to the right at each step.
  $F0FD,$02 Jump to #R$F103.
N $F0FF The opponent is facing left.
@ $F0FF label=PerformFlyingAttack_Left
  $F0FF,$04 Set the speed to move #N$08 pixels to the left at each step.
N $F103 The direction is set, so start flying on the next trip around the loop.
@ $F103 label=PerformFlyingAttack_Start
  $F103,$06 Jump to #R$EB00 to carry on from #R$F109 next time.
N $F109 Fly across the screen until the edge or the end of the time.
@ $F109 label=PerformFlyingAttack_Loop
  $F109,$06 Add the speed to the horizontal position.
  $F10F,$08 Jump to #R$F124 if this is past either edge.
  $F117,$03 Store the new position.
  $F11A,$0A Decrease *#R$ED82 by one, and jump to #R$E406 until it is zero.
N $F124 The attack is over.
@ $F124 label=PerformFlyingAttack_Finish
  $F124,$04 Clear the flag which shows that the opponent is attacking.
  $F128,$04 Write #N$00 to *#R$F138.
  $F12C,$04 Use the standing frame.
  $F130,$05 Clear the flag in *#R$ED76 which shows that the opponent is busy.
  $F135,$03 Jump to #R$E406.

g $F138 Flying Attack Flag
@ $F138 label=FlyingAttackFlag
D $F138 Set to #N$FF during #R$F0D4, so that the opponent doesn't turn round.
  $F138,$01

c $F139 Throw Fan
@ $F139 label=ThrowFan
D $F139 The special attack used by Fan.
R $F139 IX Fighter state
E $F139 View the equivalent code in;
. #LIST
. { #YAKFOTHER$ED60@bank7 }
. { #YAKFTWO$B89A }
. { #YAKFTWO$B9DB }
. LIST#
N $F139 #HTML(#AUDIO0(jump.wav)(#INCLUDE(Jump)))
  $F139,$05 Write #N$03 to *#R$F320.
  $F13E,$03 Call #R$F191.
  $F141,$04 Set the frame to #N$05.
  $F145,$05 Write #N$13 to *#R$ED67.
  $F14A,$06 Write #R$F1FC to *#R$ED6B.
  $F150,$03 Call #R$F155.
  $F153,$02 Jump to #R$F182.
N $F155 Start the projectile next to the opponent.
@ $F155 label=PlaceProjectile
  $F155,$06 Jump to #R$F169 if the opponent is facing left.
  $F15B,$04 Write #N$00 to *#R$ED68.
N $F15F #HTML(This makes the jump in #R$E818 a <code>JR NZ</code>, so the
. projectile moves to the right.)
  $F15F,$05 Write #N$20 to *#R$E826.
N $F164 The value in #REGa is also how far in front of the opponent to start, in
. pixels.
  $F164,$03 Add the position of the opponent.
  $F167,$02 Jump to #R$F178.
N $F169 The opponent is facing left.
@ $F169 label=PlaceProjectile_Left
  $F169,$05 Write #N$01 to *#R$ED68.
N $F16E #HTML(This makes the jump in #R$E818 a <code>JR Z</code>, so the
. projectile moves to the left.)
  $F16E,$05 Write #N$28 to *#R$E826.
  $F173,$05 Add #N$08 to the position of the opponent.
N $F178 #REGa holds the starting position of the projectile, in pixels.
@ $F178 label=PlaceProjectile_StoreColumn
  $F178,$09 Convert the position to a column, and write it to *#R$ED66.
  $F181,$01 Return.
N $F182 The fan has been placed, so finish the attack.
@ $F182 label=ThrowFan_Finish
  $F182,$05 Write #N$27 to *#R$ED69, to hit at the middle height.
  $F187,$05 Write #N$FF to *#R$ED6A, which is the fan.
  $F18C,$05 Jump to #R$EABC to hold this frame for #N$03 trips around the loop.
N $F191 Only allow one projectile at a time, so walk instead.
@ $F191 label=TestProjectile
  $F191,$05 Return if *#R$ED6A shows that there is no projectile.
  $F196,$01 Remove the return address from the stack, to give up on this attack.
  $F197,$03 Jump to #R$EC0C.

c $F19A Draw Projectile
@ $F19A label=DrawProjectile
D $F19A Draws the projectile using XOR, so that drawing it again removes it.
E $F19A View the equivalent code in;
. #LIST
. { #YAKFOTHER$F56C@bank7 }
. LIST#
  $F19A,$03 Point #REGde at #R$7BE0.
  $F19D,$07 Jump to #R$F1C4 if *#R$ED6A shows that this is the fan.
N $F1A4 This is a star, which spins by switching between two tiles. Each tile is
. used twice in a row, so that it is removed with the same tile it was drawn
. with.
  $F1A4,$04 Jump to #R$F1AD to use the second star tile.
  $F1A8,$03 Point #REGde at the first star tile, #R$7BE8.
  $F1AB,$02 Jump to #R$F1B0.
N $F1AD Use the other tile.
@ $F1AD label=DrawProjectile_SecondStar
  $F1AD,$03 Point #REGde at the second star tile, #R$7BF0.
N $F1B0 Count how many times this tile has been used.
@ $F1B0 label=DrawProjectile_CountStar
  $F1B0,$04 Decrease *#R$ED6A by one.
  $F1B4,$02,b$01 Keep only bits 0-3, which count how many times to use this
. tile.
  $F1B6,$02 Jump to #R$F1C4 if this tile will be used again.
M $F1B8,$0C Switch *#R$ED6A to the other tile, to be used twice.
  $F1B8,$03 Fetch *#R$ED6A.
  $F1BB,$02,b$01 Keep only bits 4-7.
  $F1BD,$02,b$01 Flip bits 4 and 5.
  $F1BF,$02,b$01 Set the count to #N$02.
  $F1C1,$03 Write it back to *#R$ED6A.
N $F1C4 #REGde points at the right tile for the fan or the star, so find where
. to draw it.
@ $F1C4 label=DrawProjectile_FindAddress
  $F1C4,$0B Call #R$F1ED for *#R$ED67 and *#R$ED66.
N $F1CF #HTML(This changes the drawing instruction back to
. <code>XOR (HL)</code>.)
  $F1CF,$05 Write #N$AE to *#R$F1E5.
N $F1D4 Draw the tile at #REGde to the screen address in #REGhl.
@ $F1D4 label=DrawProjectile_Tile
  $F1D4,$02 Set a counter for eight rows.
N $F1D6 The direction is checked again for every row, as the tiles are only
. stored facing left.
@ $F1D6 label=DrawProjectile_Tile_Loop
  $F1D6,$01 Stash the row counter on the stack.
  $F1D7,$06 Jump to #R$F1E4 if *#R$ED68 is set to left, which is how the tiles
. are stored.
  $F1DD,$05 Fetch the mirrored version of this row, using #R$5B00.
  $F1E2,$02 Jump to #R$F1E5.
N $F1E4 The tile doesn't need to be flipped.
@ $F1E4 label=DrawProjectile_Unflipped
  $F1E4,$01 Fetch this row of the tile.
N $F1E5 #HTML(The first instruction here is changed between
. <code>XOR (HL)</code> for a projectile and <code>OR (HL)</code> for a hit
. mark.)
@ $F1E5 label=DrawProjectile_DrawRow
  $F1E5,$02 Combine the row with the screen.
  $F1E7,$01 Move down one row on the screen.
  $F1E8,$01 Move on to the next row of the tile.
  $F1E9,$01 Restore the row counter from the stack.
  $F1EA,$02 Decrease the row counter by one and loop back to #R$F1D6 until it is
. zero.
  $F1EC,$01 Return.

c $F1ED Find Screen Address
@ $F1ED label=FindScreenAddress
D $F1ED Converts a row and column to a screen buffer address.
R $F1ED B Column
R $F1ED C Row
R $F1ED O:HL Screen buffer address
M $F1ED,$08 Work out the low byte of the address.
  $F1ED,$04 Move bits 0-2 of the row into bits 5-7.
  $F1F1,$02,b$01 Keep only bits 5-7.
  $F1F3,$02 Add the column, and store the low byte.
M $F1F5,$06 Work out the high byte of the address.
  $F1F5,$03 Keep only bits 3-4 of the row, which pick a third of the screen.
  $F1F8,$02,b$01 Add the start of the screen buffer.
  $F1FA,$01 Store the high byte.
  $F1FB,$01 Return.

b $F1FC Fan Path
@ $F1FC label=FanPath
D $F1FC The row at each step, with bit 7 set to go back the other way.
E $F1FC View the equivalent data in;
. #LIST
. { #YAKFOTHER$F3AD@bank7 }
. LIST#
  $F1FC,$25,$08

g $F221 Star Path
@ $F221 label=StarPath
D $F221 Filled with a single row by the star attacks.
  $F221,$20,$08

c $F241 Throw High Star
@ $F241 label=ThrowHighStar
D $F241 The first special attack used by Star.
R $F241 IX Fighter state
E $F241 View the equivalent code in;
. #LIST
. { #YAKFOTHER$EA5F@bank7 }
. LIST#
  $F241,$03 Call #R$F191.
  $F244,$04 Set the frame to #N$05.
  $F248,$05 Write #N$11 to *#R$ED67.
  $F24D,$05 Write #N$47 to *#R$ED69.
  $F252,$06 Write #R$F221 to *#R$ED6B.
  $F258,$02 Write the row to the first step of the path.
  $F25A,$03 Jump to #R$F276.

c $F25D Throw Low Star
@ $F25D label=ThrowLowStar
D $F25D The second special attack used by Star.
R $F25D IX Fighter state
E $F25D View the equivalent code in;
. #LIST
. { #YAKFOTHER$EAAD@bank7 }
. LIST#
  $F25D,$03 Call #R$F191.
  $F260,$04 Set the frame to #N$07.
  $F264,$05 Write #N$15 to *#R$ED67.
  $F269,$05 Write #N$17 to *#R$ED69.
  $F26E,$06 Write #R$F221 to *#R$ED6B.
  $F274,$02 Write the row to the first step of the path.
N $F276 Both of the star attacks carry on from here. A star flies in a straight
. line, so every step of the path is the same.
@ $F276 label=ThrowStar_FillPath
  $F276,$08 Copy the row to the rest of the path.
  $F27E,$03 Call #R$F155.
N $F281 #HTML(#AUDIO0(jump.wav)(#INCLUDE(Jump)))
  $F281,$05 Write #N$03 to *#R$F320.
  $F286,$05 Write #N$11 to *#R$ED6A.
  $F28B,$05 Jump to #R$EABC to hold this frame for #N$04 trips around the loop.

c $F290 Add Points
@ $F290 label=AddPoints
D $F290 Adds the points from #R$AE6E for the attack to the score of the current
. player.
E $F290 View the equivalent code in;
. #LIST
. { #YAKFOTHER$AA99 }
. { #YAKFTWO$D06D }
. LIST#
N $F290 The first frame which is an attack is #N($04), and each one has two
. digits in the table.
  $F290,$04 Point #REGix at #R$792C.
  $F294,$0E Find the entry for the current frame in #R$AE6E.
  $F2A2,$04 Write the first digit to *#R$F316(#N$F319).
  $F2A6,$05 Write the second digit to *#R$F316(#N$F31A).
  $F2AB,$03 Point #REGhl at #R$F316.
  $F2AE,$03 Point #REGde at the last digit of *#R$F304.
  $F2B1,$07 Jump to #R$F2BB if *#R$F2FF is player one.
  $F2B8,$03 Point #REGde at the last digit of *#R$F30F.
N $F2BB #REGde points at the score for the current player. The sum starts from
. the last digit, so move to the end of the points too.
@ $F2BB label=AddPoints_Start
  $F2BB,$04 Move on to the last digit of the points.
  $F2BF,$01 Start with nothing to carry.
  $F2C0,$02 Set a counter for the seven digits.
N $F2C2 Work from right to left, so that each digit can carry into the next.
@ $F2C2 label=AddPoints_Loop
  $F2C2,$03 Add this digit of the points to the score, along with any carry.
  $F2C5,$01 Stash the result on the stack.
  $F2C6,$02,b$01 Keep only bits 0-3, which are the digit.
  $F2C8,$01 Write the digit to the score.
  $F2C9,$01 Restore the result from the stack.
N $F2CA Each digit has a byte to itself, so bit 4 shows if there is anything to
. carry.
  $F2CA,$05 Set the carry flag, and jump to #R$F2D0 if there is something to
. carry.
  $F2CF,$01 There isn't, so clear the carry flag.
N $F2D0 The carry flag is ready for the next digit.
@ $F2D0 label=AddPoints_NextDigit
  $F2D0,$02 Move back to the previous digit of both.
  $F2D2,$02 Decrease the digit counter by one and loop back to #R$F2C2 until it
. is zero.
  $F2D4,$03 Call #R$F321.
N $F2D7 Print the score for the current player.
@ $F2D7 label=PrintScore
  $F2D7,$07 Jump to #R$F2E6 if *#R$F2FF is player two.
  $F2DE,$03 Set the print position to row #N($01), column #N$01.
  $F2E1,$03 Point #REGhl at #R$F304.
  $F2E4,$02 Jump to #R$F2EC.
N $F2E6 The score for player two goes on the right.
@ $F2E6 label=PrintScore_PlayerTwo
  $F2E6,$03 Set the print position to row #N($01), column #N$18.
  $F2E9,$03 Point #REGhl at #R$F30F.
N $F2EC Print the seven digits at #REGhl.
@ $F2EC label=PrintScore_Digits
  $F2EC,$07 Move to the print position using #SKOOLKID$0010(PRINT_A_1).
  $F2F3,$02 Set a counter for the seven digits.
N $F2F5 Zeros at the start are printed too, so the score is always the same
. width.
@ $F2F5 label=PrintScore_Digits_Loop
  $F2F5,$04 Convert this digit to a character, and print it using
. #SKOOLKID$0010(PRINT_A_1).
  $F2F9,$01 Move on to the next digit.
  $F2FA,$02 Decrease the digit counter by one and loop back to #R$F2F5 until it
. is zero.
  $F2FC,$01 Return.

g $F2FD Game Variables
@ $F2FD label=GameVariables
D $F2FD Keeps track of the players between fights.
E $F2FD View the equivalent data in;
. #LIST
. { #YAKFOTHER$BD82 }
. LIST#
B $F2FD,$01 #N$00 if the player won, or #N$FF if they lost.
@ $F2FE label=Number_Players
B $F2FE,$01 Number of players.
@ $F2FF label=Current_Player
B $F2FF,$01 Current player.
N $F300 Player one.
@ $F300 label=PlayerOne_Stage
B $F300,$01 Stage.
@ $F301 label=PlayerOne_Opponent
B $F301,$01 Opponent.
@ $F302 label=PlayerOne_Playing
B $F302,$01 #N$00 if the game is over for this player.
@ $F303 label=PlayerOne_Lives
B $F303,$01 Lives.
@ $F304 label=PlayerOne_Score
B $F304,$07 Score.
N $F30B Player two.
@ $F30B label=PlayerTwo_Stage
B $F30B,$01 Stage.
@ $F30C label=PlayerTwo_Opponent
B $F30C,$01 Opponent.
@ $F30D label=PlayerTwo_Playing
B $F30D,$01 #N$00 if the game is over for this player.
@ $F30E label=PlayerTwo_Lives
B $F30E,$01 Lives.
@ $F30F label=PlayerTwo_Score
B $F30F,$07 Score.
N $F316 Shared.
@ $F316 label=Points
B $F316,$07 Points to add to the score.
@ $F31D label=PlayerOne_ExtraLife
B $F31D,$01 Next score digit which gives player one an extra life.
@ $F31E label=PlayerTwo_ExtraLife
B $F31E,$01 Next score digit which gives player two an extra life.
@ $F31F label=Player_Sound
B $F31F,$01 Sound to play for the player.
@ $F320 label=Opponent_Sound
B $F320,$01 Sound to play for the opponent.

c $F321 Award Extra Life
@ $F321 label=AwardExtraLife
D $F321 Gives the current player an extra life for every 20,000 points. The
. digits to look for at #R$F31D and #R$F31E aren't reset for a new game, so the
. first extra life can come at the wrong score.
E $F321 View the equivalent code in;
. #LIST
. { #YAKFOTHER$C1D9@bank0 }
. { #YAKFTWO$D06D }
. LIST#
  $F321,$07 Jump to #R$F377 if *#R$F2FF isn't player one.
N $F328 Look at the digit of the score which counts tens of thousands.
  $F328,$09 Return if this digit isn't the same as *#R$F31D.
  $F331,$07 Add #N$02 to the digit for the next extra life, and jump to #R$F339
. if it still fits in one digit.
  $F338,$01 Go back to #N$00.
N $F339 The next extra life comes when the score reaches this digit.
@ $F339 label=AwardExtraLife_StoreNext
  $F339,$03 Write the digit to *#R$F31D.
  $F33C,$07 Add one to *#R$F303, and jump to #R$F344 if this hasn't gone past
. #N$FF.
  $F343,$01 Go back to #N$FF.
N $F344 This stops the lives at #N$FF instead of going back to zero.
@ $F344 label=AwardExtraLife_StoreLives
  $F344,$03 Write the result to *#R$F303.
N $F347 Show the lives for each player. This doesn't count the life being used,
. and there is only room to show eight.
@ $F347 label=ShowLives
  $F347,$03 Point #REGhl at #N$5841 (attribute buffer).
  $F34A,$07 Jump to #R$F353 if *#R$F303 is less than #N$0A.
  $F351,$02 Use #N$09 as the limit.
N $F353 #REGa holds the number of lives, up to the limit.
@ $F353 label=ShowLives_PlayerOne
  $F353,$04 Take away the life being used, and jump to #R$F35C if there are none
. left to show.
N $F357 The markers are already on the screen, so they only need some colour.
@ $F357 label=ShowLives_PlayerOne_Loop
  $F357,$02 Write #COLOUR$32 to the attribute buffer.
  $F359,$01 Move one column to the right.
  $F35A,$02 Decrease the counter by one and loop back to #R$F357 until it is
. zero.
N $F35C Player one is finished, so see if there is a player two.
@ $F35C label=ShowLives_TestPlayers
  $F35C,$06 Return if this is a one player game.
N $F362 The lives for player two start on the right and work backwards.
  $F362,$03 Point #REGhl at #N$585E (attribute buffer).
  $F365,$07 Jump to #R$F36E if *#R$F30E is less than #N$0A.
  $F36C,$02 Use #N$09 as the limit.
N $F36E #REGa holds the number of lives, up to the limit.
@ $F36E label=ShowLives_PlayerTwo
  $F36E,$03 Take away the life being used, and return if there are none left to
. show.
N $F371 The marker nearest to the edge of the screen is coloured in first.
@ $F371 label=ShowLives_PlayerTwo_Loop
  $F371,$02 Write #COLOUR$32 to the attribute buffer.
  $F373,$01 Move one column to the left.
  $F374,$02 Decrease the counter by one and loop back to #R$F371 until it is
. zero.
  $F376,$01 Return.
N $F377 Do the same for player two.
@ $F377 label=AwardExtraLife_PlayerTwo
  $F377,$09 Return if this digit of the score isn't the same as *#R$F31E.
  $F380,$07 Add #N$02 to the digit for the next extra life, and jump to #R$F388
. if it still fits in one digit.
  $F387,$01 Go back to #N$00.
N $F388 The next extra life comes when the score reaches this digit.
@ $F388 label=AwardExtraLife_StoreNextPlayerTwo
  $F388,$03 Write the digit to *#R$F31E.
  $F38B,$07 Add one to *#R$F30E, and jump to #R$F393 if this hasn't gone past
. #N$FF.
  $F392,$01 Go back to #N$FF.
N $F393 This stops the lives at #N$FF instead of going back to zero.
@ $F393 label=AwardExtraLife_StoreLivesPlayerTwo
  $F393,$03 Write the result to *#R$F30E.
  $F396,$03 Jump to #R$F347.

c $F399 Play Fight Sounds
@ $F399 label=PlayFightSounds
D $F399 Plays any sounds which the fighters have asked for. The game stops while
. each one plays.
  $F399,$06 Jump to #R$F3A6 if *#R$F320 isn't set.
  $F39F,$03 Call #R$F3B3.
  $F3A2,$04 Write #N$00 to *#R$F320.
N $F3A6 The opponent is finished, so see if the player has a sound too.
@ $F3A6 label=PlayFightSounds_Player
  $F3A6,$05 Return if *#R$F31F isn't set.
  $F3AB,$03 Call #R$F3B3.
  $F3AE,$04 Write #N$00 to *#R$F31F.
  $F3B2,$01 Return.
N $F3B3 Play the sound in #REGa. The code which sets up each one is eight bytes
. long.
@ $F3B3 label=PlayFightSound
  $F3B3,$0E Work out which part of #R$F3C2 to use.
  $F3C1,$01 Jump to it.

c $F3C2 Handler: Fight Sound
@ $F3C2 label=Handler_FightSound
D $F3C2 Makes one of the three fight sounds, using the contents of the ROM as
. noise.
N $F3C2 The first sound is for an attack, and gets lower.
N $F3C2 #HTML(#AUDIO0(attack.wav)(#INCLUDE(Attack)))
  $F3C2,$02 Set the length of the sound to #N$64.
  $F3C4,$02 Start with the shortest delay.
  $F3C6,$02 Make the delay longer by #N$02 each time.
  $F3C8,$02 Jump to #R$F3D8.
N $F3CA The second sound is for a hit. It is longer, and gets lower more slowly.
N $F3CA #HTML(#AUDIO0(hit.wav)(#INCLUDE(Hit)))
@ $F3CA label=Handler_FightSound_Second
  $F3CA,$02 Set the length of the sound to #N$C8.
  $F3CC,$02 Start with the shortest delay.
  $F3CE,$02 Make the delay longer by #N$01 each time.
  $F3D0,$02 Jump to #R$F3D8.
N $F3D2 The third sound is for jumps and special attacks, and gets higher.
N $F3D2 #HTML(#AUDIO0(jump.wav)(#INCLUDE(Jump)))
@ $F3D2 label=Handler_FightSound_Third
  $F3D2,$02 Set the length of the sound to #N$64.
  $F3D4,$02 Start with a long delay.
  $F3D6,$02 Make the delay shorter by #N$02 each time.
N $F3D8 Play the sound.
@ $F3D8 label=Handler_FightSound_Play
  $F3D8,$03 Start reading from the beginning of the ROM.
N $F3DB Each byte of the ROM sets the speaker on or off, and the delay between
. them sets the pitch.
@ $F3DB label=Handler_FightSound_Play_Loop
  $F3DB,$01 Stash the length and the delay on the stack.
  $F3DC,$01 Fetch the next byte from the ROM.
  $F3DD,$02,b$01 Keep only bits 3-4, which control the sound.
  $F3DF,$02 Send this to the speaker, which also keeps the border #INK$00.
N $F3E1 A longer delay between changes to the speaker makes a lower sound.
@ $F3E1 label=Handler_FightSound_Delay_Loop
  $F3E1,$03 Decrease the delay by one and loop back to #R$F3E1 until it is zero.
  $F3E4,$01 Restore the length and the delay from the stack.
  $F3E5,$03 Change the delay, ready for next time.
  $F3E8,$01 Move on to the next byte of the ROM.
  $F3E9,$02 Decrease the length by one and loop back to #R$F3DB until it is
. zero.
  $F3EB,$01 Return.

u $F3EC
B $F3EC,$14

b $F400 Backdrop Copy
@ $F400 label=BackdropCopy
D $F400 This starts out holding the first #N$0800 bytes of #R$5D00. During a
. fight, everything from here to the end of memory holds a copy of the backdrop
. behind the fighters.
E $F400 View the equivalent data in;
. #LIST
. { #YAKFOTHER$5B00 }
. LIST#
  $F400,$0800,$10

c $FC00 Wipe Memory
@ $FC00 label=WipeMemory
D $FC00 Used when loading fails, so that nothing is left in memory. The game
. overwrites all of the loading code with its copy of the backdrop, #R$F400.
E $FC00 View the equivalent code in;
. #LIST
. { #YAKFOTHER$A49C }
. LIST#
  $FC00,$04 Start with #REGiy at #N($0000,$04,$04).
N $FC04 This has no end. It keeps going until it overwrites itself.
@ $FC04 label=WipeMemory_Loop
  $FC04,$04 Clear the byte which is #N$75 bytes after #REGiy.
  $FC08,$02 Move on to the next byte.
  $FC0A,$02 Jump back to #R$FC04.

c $FC0C Find Tape Edge
@ $FC0C label=FindTapeEdge
D $FC0C Waits for the signal from the tape to change. This works like
. #SKOOLKID$05E7(LD_EDGE_1) in the ROM, but it doesn't look for the BREAK key.
R $FC0C A How long to wait before looking
R $FC0C B Time counter, which gives up on reaching zero
R $FC0C C Current state of the signal and the border
R $FC0C O:B Time counter when the change was found
R $FC0C O:F Carry flag is set if a change was found
E $FC0C View the equivalent code in;
. #LIST
. { #YAKFOTHER$A4A8 }
. LIST#
  $FC0C,$03 Decrease the delay by one and loop back to #R$FC0C until it is zero.
  $FC0F,$01 Clear the carry flag.
N $FC10 Count the time until the signal changes.
@ $FC10 label=FindTapeEdge_Loop
  $FC10,$02 Increment the time counter by one, and return if the time has run
. out.
  $FC12,$05 Read the signal from the tape, and move it to bit 5.
  $FC17,$01 Compare this with the last state of the signal.
  $FC18,$02,b$01 Keep only bit 5.
  $FC1A,$02 Jump back to #R$FC10 until the signal changes.
N $FC1C The signal has changed, so change the border to match.
  $FC1C,$03 Flip the state of the signal and the border.
  $FC1F,$02,b$01 Keep only bits 0-2, which are the border colour.
  $FC21,$02,b$01 Set bit 3, to keep the tape output turned off.
  $FC23,$02 Set the border colour.
  $FC25,$01 Set the carry flag, to show that a change was found.
  $FC26,$01 Return.

c $FC27 Load Block
@ $FC27 label=LoadBlock
D $FC27 Loads a block from the tape. This is based on #SKOOLKID$0556(LD_BYTES)
. in the ROM, but the start of the block is different. If anything goes wrong,
. #R$FDBF wipes the memory.
R $FC27 DE Number of bytes to load
R $FC27 IX Where to put them
E $FC27 View the equivalent code in;
. #LIST
. { #YAKFOTHER$A4C3 }
. LIST#
  $FC27,$01 Disable interrupts.
  $FC28,$02 This changes the zero flag, but nothing uses it.
  $FC2A,$04 Set the border colour to #INK$07.
  $FC2E,$04 Return to #R$FDBF when this is finished, by putting it on the stack.
M $FC32,$08 Store the current state of the signal in #REGc.
  $FC32,$03 Read the signal from the tape, and move it to bit 5.
  $FC35,$02,b$01 Keep only bit 5.
  $FC37,$02,b$01 Start with the border as #INK$02.
  $FC39,$01 Store the result in #REGc.
  $FC3A,$01 This sets the zero flag, but nothing uses it.
N $FC3B Wait for any signal at all. Everything starts again from here if the
. signal stops too early.
@ $FC3B label=LoadBlock_FindSignal
  $FC3B,$05 Call #R$FC0C, and jump back to #R$FC3B until there is a change.
  $FC40,$03 Set a counter for a delay of about a second.
N $FC43 Nothing sets #REGb first, but this only changes the length of the first
. trip.
@ $FC43 label=LoadBlock_Delay_Loop
  $FC43,$02 Decrease #REGb by one and loop back to #R$FC43 until it is zero.
  $FC45,$05 Decrease the delay by one and loop back to #R$FC43 until it is zero.
  $FC4A,$07 Call #R$FC0C, and jump back to #R$FC3B if the signal has stopped.
N $FC51 Look for two short pulses, one after the other. The time counter counts
. upwards, so a higher value is a longer pulse.
@ $FC51 label=LoadBlock_FindShortPulses
  $FC51,$09 Time one pulse using #R$FC0C, and jump back to #R$FC3B if the signal
. has stopped.
  $FC5A,$05 Jump back to #R$FC51 if this is a long pulse.
N $FC5F A short pulse has just been found, so see if another one follows it.
@ $FC5F label=LoadBlock_NextShortPulse
  $FC5F,$09 Time the next pulse using #R$FC0C, and jump back to #R$FC3B if the
. signal has stopped.
  $FC68,$05 Jump back to #R$FC51 if this is a long pulse.
N $FC6D The start of a block is made of groups of long pulses, in a pattern
. which repeats until the data begins.
@ $FC6D label=LoadBlock_StartPattern
  $FC6D,$04 Point #REGiy at #R$FDCF.
N $FC71 #REGiy points at the current group in the pattern.
@ $FC71 label=LoadBlock_NextGroup
  $FC71,$03 Fetch the number of long pulses to look for.
N $FC74 Every pulse in the group has to be long, or the search for the pattern
. starts again.
@ $FC74 label=LoadBlock_LongPulse_Loop
  $FC74,$09 Time one pulse using #R$FC0C, and jump back to #R$FC3B if the signal
. has stopped.
  $FC7D,$05 Jump back to #R$FC5F if this is a short pulse, which doesn't belong
. in a group.
  $FC82,$03 Count this pulse, and loop back to #R$FC74 until all of them have
. been found.
N $FC85 The two pulses after each group are timed together. If they take long
. enough, the pattern has finished.
  $FC85,$09 Time one pulse using #R$FC0C, and jump back to #R$FC3B if the signal
. has stopped.
  $FC8E,$07 Carry on timing for another pulse, and jump back to #R$FC3B if the
. signal has stopped.
  $FC95,$05 Jump to #R$FCA4 if this is the end of the pattern.
  $FC9A,$02 Move on to the next group in #R$FDCF.
  $FC9C,$06 Jump back to #R$FC71 if this isn't the end of the table.
  $FCA2,$02 Jump back to #R$FC6D to start the pattern again.
N $FCA4 The data comes next, so use different border colours.
@ $FCA4 label=LoadBlock_ReadMarker
M $FCA4,$04 Change the border colours.
  $FCA4,$01 Fetch the state of the signal and the border.
  $FCA5,$02,b$01 Flip bits 0-1.
  $FCA7,$01 Store the result back in #REGc.
N $FCA8 There is a marker before the data, which is only six bits long. Bit 2 of
. #REGl comes out at the other end when all six have been read.
  $FCA8,$02 Set the time counter.
  $FCAA,$02 Set up #REGl to receive six bits.
  $FCAC,$02 Set the delay for the first pulse.
  $FCAE,$02 Jump to #R$FCB2.
N $FCB0 Read the next bit, which is made of two pulses.
@ $FCB0 label=LoadBlock_ReadMarker_Loop
  $FCB0,$02 Set the delay for the first pulse.
N $FCB2 The first bit joins here, as it uses a slightly shorter delay.
@ $FCB2 label=LoadBlock_ReadMarkerBit
  $FCB2,$04 Call #R$FC0C, and return if the signal has stopped.
  $FCB6,$02 Store the time in #REGaf', although nothing uses it.
  $FCB8,$06 Time the second pulse using #R$FC0C, and return if the signal has
. stopped.
  $FCBE,$02 This has no effect.
  $FCC0,$03 Compare the time with #N($C3), which sets the carry flag for a long
. bit.
  $FCC3,$02 Move the bit into #REGl.
  $FCC5,$05 Set the time counter again, and loop back to #R$FCB0 until there are
. six bits.
  $FCCA,$06 Jump to #R$FC00 if the marker isn't #N$3A.
N $FCD0 The marker is right, so load the data. All of the bytes are combined in
. #REGh, to check for errors.
  $FCD0,$03 These have no effect.
  $FCD3,$02 Start the error check at #N$00.
  $FCD5,$02 Set the time counter.
  $FCD7,$02 Set up #REGl to receive eight bits.
  $FCD9,$02 Set the delay for the first pulse.
  $FCDB,$02 Jump to #R$FCEE.
N $FCDD Store the last byte, then set up for the next one.
@ $FCDD label=LoadBlock_StoreByte
  $FCDD,$03 Write the byte to memory.
  $FCE0,$02 Move on to the next address.
  $FCE2,$01 Decrease the number of bytes left by one.
  $FCE3,$02 Set the time counter.
  $FCE5,$02 Set up #REGl to receive eight bits.
  $FCE7,$01 This only takes up time.
  $FCE8,$02 Set a shorter delay, to make up for the time taken to store the
. byte.
  $FCEA,$02 Jump to #R$FCEE.
N $FCEC Read the next bit, which is made of two pulses.
@ $FCEC label=LoadBlock_ReadByte_Loop
  $FCEC,$02 Set the delay for the first pulse.
N $FCEE The first bit of each byte joins here, as it uses a shorter delay.
@ $FCEE label=LoadBlock_ReadBit
  $FCEE,$04 Call #R$FC0C, and return if the signal has stopped.
  $FCF2,$02 Store the time in #REGaf', although nothing uses it.
  $FCF4,$06 Time the second pulse using #R$FC0C, and return if the signal has
. stopped.
  $FCFA,$02 This has no effect.
  $FCFC,$03 Compare the time with #N($D7), which sets the carry flag for a long
. bit.
  $FCFF,$02 Move the bit into #REGl.
  $FD01,$05 Set the time counter again, and loop back to #R$FCEC until there are
. eight bits.
  $FD06,$03 Combine this byte with the error check.
  $FD09,$04 Jump back to #R$FCDD until all of the bytes have been loaded.
N $FD0D The last byte on the tape makes the error check come out as #N$00.
  $FD0D,$03 Set the carry flag if there were no errors.
  $FD10,$01 Return to #R$FDBF.

c $FD11 Test Tape Signal
@ $FD11 label=TestTapeSignal
D $FD11 Loads a short block, then measures the signal which comes after it on
. the tape. The block itself isn't used, as the measurements are written over
. it. The game is loaded over all of this later on.
R $FD11 DE Number of bytes to load
R $FD11 IX Where to put them
E $FD11 View the equivalent code in;
. #LIST
. { #YAKFOTHER$A641 }
. LIST#
  $FD11,$03 Call #R$FC27.
  $FD14,$03 Point #REGhl at #R$8000.
  $FD17,$02 Set a counter for #N$FF measurements.
N $FD19 Each measurement takes up one byte, with the newest at the end.
@ $FD19 label=TestTapeSignal_Loop
  $FD19,$01 Stash the counter on the stack.
  $FD1A,$03 Call #R$FD26.
  $FD1D,$02 Write the measurement to memory, and move on.
  $FD1F,$01 Restore the counter from the stack.
  $FD20,$02 Decrease the counter by one and loop back to #R$FD19 until it is
. zero.
  $FD22,$03 Call #R$FD42.
  $FD25,$01 Return.

c $FD26 Measure Tape Signal
@ $FD26 label=MeasureTapeSignal
D $FD26 Counts how many times the signal from the tape changes in a fixed time.
R $FD26 O:E Number of changes
E $FD26 View the equivalent code in;
. #LIST
. { #YAKFOTHER$A656 }
. LIST#
  $FD26,$03 Start with no changes, and the signal off.
  $FD29,$02 Set a counter to read the signal #N$FF times.
N $FD2B The more changes there are, the higher the pitch of the signal.
@ $FD2B label=MeasureTapeSignal_Loop
  $FD2B,$04 Read the signal from the tape.
  $FD2F,$02,b$01 Keep only bit 6.
  $FD31,$03 Jump to #R$FD3D if the signal hasn't changed.
  $FD34,$01 Count this change.
M $FD35,$05 Store the new state of the signal in #REGc.
  $FD35,$02 Flip the last state of the signal.
  $FD37,$02,b$01 Keep only bit 6.
  $FD39,$01 Store the result in #REGc.
N $FD3A Both paths meet here, whether the signal changed or not.
@ $FD3A label=MeasureTapeSignal_Next
  $FD3A,$02 Decrease the counter by one and loop back to #R$FD2B until it is
. zero.
  $FD3C,$01 Return.
N $FD3D The signal hasn't changed. Waste some time, so that this takes about as
. long as counting a change.
@ $FD3D label=MeasureTapeSignal_NoChange
  $FD3D,$02 Do nothing twice.
  $FD3F,$03 Jump to #R$FD3A.

c $FD42 Compare Measurements
@ $FD42 label=CompareMeasurements
D $FD42 Checks that the signal was much the same at the start and the end of the
. measurements. If not, this sets *#R$FD84 so that loading fails.
E $FD42 View the equivalent code in;
. #LIST
. { #YAKFOTHER$A672 }
. LIST#
  $FD42,$03 Start the total at #N($0000,$04,$04).
  $FD45,$03 Point #REGde at the first measurement, at #R$8000.
  $FD48,$02 Set a counter for #N$32 measurements.
N $FD4A These are the oldest measurements, from just after the short block.
@ $FD4A label=CompareMeasurements_First_Loop
  $FD4A,$01 Stash the counter on the stack.
  $FD4B,$05 Add this measurement to the total.
  $FD50,$01 Move on to the next measurement.
  $FD51,$01 Restore the counter from the stack.
  $FD52,$02 Decrease the counter by one and loop back to #R$FD4A until it is
. zero.
  $FD54,$01 Stash the first total on the stack.
N $FD55 Do the same for the last #N$32 measurements.
  $FD55,$03 Start the total at #N($0000,$04,$04).
  $FD58,$03 Point #REGde at the first one of these, at #R$8000(#N$80CD).
  $FD5B,$02 Set a counter for #N$32 measurements.
N $FD5D These are the newest measurements.
@ $FD5D label=CompareMeasurements_Last_Loop
  $FD5D,$01 Stash the counter on the stack.
  $FD5E,$05 Add this measurement to the total.
  $FD63,$01 Move on to the next measurement.
  $FD64,$01 Restore the counter from the stack.
  $FD65,$02 Decrease the counter by one and loop back to #R$FD5D until it is
. zero.
  $FD67,$01 Restore the first total from the stack.
  $FD68,$05 Jump to #R$FD80 if the last total is #N$0100 or more.
  $FD6D,$03 Subtract the first total from the last total.
  $FD70,$07 Return if the last total is higher by less than #N$32.
  $FD77,$01 Restore the difference.
  $FD78,$07 Return if the last total is lower by no more than #N$33.
  $FD7F,$01 The totals are too far apart, so use #N$01 to show this.
N $FD80 #REGa isn't zero, which makes the loading fail.
@ $FD80 label=CompareMeasurements_Fail
  $FD80,$03 Write the result to *#R$FD84.
  $FD83,$01 Return.

g $FD84 Tape Loader Flag
@ $FD84 label=TapeLoaderFlag
D $FD84 If this isn't #N$00 after loading, the memory is wiped.
E $FD84 View the equivalent data in;
. #LIST
. { #YAKFOTHER$A6AE }
. LIST#
  $FD84,$01

c $FD85 Start Tape Loader
@ $FD85 label=StartTapeLoader
D $FD85 Sets up the stack and the screen, then tests the tape and loads the
. game.
E $FD85 Continue on to #R$FDAE.
E $FD85 View the equivalent code in;
. #LIST
. { #YAKFOTHER$A6AF }
. LIST#
  $FD85,$03 Set the stack pointer to the end of memory.
N $FD88 Hide the bottom two rows of the screen.
  $FD88,$02 Set a counter for #N$40 attributes.
  $FD8A,$03 Point #REGhl at #N$5AC0 (attribute buffer).
N $FD8D With the same colour for INK and PAPER, anything in these rows can't be
. seen.
@ $FD8D label=StartTapeLoader_Loop
  $FD8D,$02 Write #COLOUR$00 to the attribute buffer.
  $FD8F,$01 Move on to the next attribute.
  $FD90,$02 Decrease the counter by one and loop back to #R$FD8D until it is
. zero.
  $FD92,$0A Load #N$14 bytes to #R$8000, and test the signal, using #R$FD11.
N $FD9C The whole game is a single block, which starts with the loading screen.
  $FD9C,$0A Load #N$BC00 bytes to #N$4000 (screen buffer), using #R$FC27.
N $FDA6 A tape which failed the test still loads all the way to the end, before
. the memory is wiped.
  $FDA6,$08 Jump to #R$FC00 if *#R$FD84 is set.

c $FDAE Game Entry Point
@ $FDAE label=GameEntryPoint
D $FDAE Sets up the registers and interrupts which the ROM needs, then starts
. the game.
E $FDAE View the equivalent code in;
. #LIST
. { #YAKFOTHER$A6E6 }
. { #YAKFTWO$FF27 }
. LIST#
  $FDAE,$03 #REGhl=#N$2758.
  $FDB1,$01 Switch to the shadow registers, as the ROM expects this value there.
  $FDB2,$04 Point #REGiy at #SKOOLKID$5C3A(ERR_NR).
  $FDB6,$03 Set the stack pointer to #R$5D00(#N$64FE).
  $FDB9,$02 Set interrupt mode 1.
  $FDBB,$01 Enable interrupts.
  $FDBC,$03 Jump to #R$6A80.

c $FDBF Restore Border
@ $FDBF label=RestoreBorder
D $FDBF Restores the border after a block has loaded, and wipes the memory if
. there was an error.
R $FDBF F Carry flag is set if the block loaded properly
E $FDBF View the equivalent code in;
. #LIST
. { #YAKFOTHER$A707 }
. LIST#
  $FDBF,$01 Stash the carry flag on the stack.
M $FDC0,$0A Set the border back to the colour in *#SKOOLKID$5C48(BORDCR).
  $FDC0,$03 Fetch *#SKOOLKID$5C48(BORDCR).
  $FDC3,$02,b$01 Keep only bits 3-5, which are the border colour.
  $FDC5,$03 Move the colour down to bits 0-2.
  $FDC8,$02 Set the border colour.
  $FDCA,$01 Restore the carry flag from the stack.
  $FDCB,$01 Return if the block loaded properly.
  $FDCC,$03 Jump to #R$FC00.

b $FDCF Table: Leader Pattern
@ $FDCF label=Table_LeaderPattern
D $FDCF Used by #R$FC27 to recognise the start of a block on the tape. Each of
. these is taken away from #N$0100 to give the number of long pulses in a group.
E $FDCF View the equivalent data in;
. #LIST
. { #YAKFOTHER$A719 }
. LIST#
  $FDCF,$04,$01 #N($0100-#PEEK(#PC)) long pulses.

u $FDD3
B $FDD3,$022D,$08
