BEGIN KTMANDS

CHAIN IF~Global("ktrenwu","GLOBAL",3)~THEN KTMANDS MS0
	@0
	END
	IF ~~ THEN REPLY @1 GOTO MS1	
	IF ~~ THEN REPLY @2 GOTO MS2
	IF ~~ THEN REPLY @3 GOTO MS3
	
CHAIN KTMANDS MS1
	@4
	END
	IF ~~ THEN 	
EXIT	
	
CHAIN KTMANDS MS3
	@5
	END
	IF ~~ THEN 	
EXIT	
	
CHAIN KTMANDS MS2
	@6
	END
	IF ~~ THEN 		
	DO ~SetGlobal("ktrenwu","GLOBAL",4)
		GiveItemCreate("ktqugan",Player1,1,0,0)
		DestroySelf()~
EXIT	

CHAIN IF~Global("ktmandy","GLOBAL",4)~THEN KTMANDS MS10
	@7
	=@8
	END
	IF ~~ THEN 	
EXIT

CHAIN IF~Global("ktmandy","GLOBAL",5)~THEN KTMANDS MS11
	@7
	END
	IF ~PartyHasItem("ktqiyu1")~ THEN REPLY @9 GOTO MS12
	IF ~!PartyHasItem("ktqiyu1")~ THEN REPLY @16 GOTO MS20
	IF ~~ THEN REPLY @10 GOTO MS13 	

CHAIN KTMANDS MS12	
	@11
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktmandy","GLOBAL",6)
		StartCutSceneMode()
		StartCutScene("KTCUTB4")~
EXIT

CHAIN KTMANDS MS13 		
	@12
	END
	IF ~~ THEN 
EXIT	

CHAIN IF~Global("ktmandy","GLOBAL",7)~THEN KTMANDS MS14
	@13
	END
	IF ~PartyHasItem("ktqiyu1")~ THEN REPLY @14 GOTO MS15 
	IF ~!PartyHasItem("ktqiyu1")~ THEN REPLY @16 GOTO MS20	
	IF ~~ THEN REPLY @10 GOTO MS13 	

CHAIN KTMANDS MS15
	@15
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktmandy","GLOBAL",8)
		TakePartyItemNum("ktqiyu1",1)	
		DestroyItem("ktqiyu1") 
		StartCutSceneMode()
		StartCutScene("KTCUTB5")~
EXIT	

CHAIN KTMANDS MS20
	@17
	END
	IF ~~ THEN
EXIT
