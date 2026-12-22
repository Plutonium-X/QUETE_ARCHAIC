BEGIN KTMAOER

CHAIN IF~Global("ktmaomi","GLOBAL",2)~THEN KTMAOER MR0
	@0
	=@1
	END
	IF ~RandomNum(6,6)~ THEN REPLY @2 GOTO MR1
	IF ~!RandomNum(6,6)~ THEN REPLY @2 GOTO MR1.1
	IF ~~ THEN REPLY @3 GOTO MR2
	
CHAIN KTMAOER MR1	
	@4
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktmaomi","GLOBAL",3)
		GiveItemCreate("ktzhmao",Player1,1,0,0)
		DestroySelf()~
EXIT		

CHAIN KTMAOER MR1.1	
	@5
	END	
	IF ~RandomNum(6,6)~ THEN REPLY @2 GOTO MR1
	IF ~!RandomNum(6,6)~ THEN REPLY @2 GOTO MR1.1
	IF ~~ THEN REPLY @3 GOTO MR2

CHAIN KTMAOER MR2	
	@6
	=@7
	END	
	IF ~RandomNum(4,4)~ THEN REPLY @2 GOTO MR1
	IF ~!RandomNum(4,4)~ THEN REPLY @2 GOTO MR1.1
	IF ~~ THEN REPLY @3 GOTO MR3		

CHAIN KTMAOER MR3	
	@6
	=@8
	END	
	IF ~RandomNum(2,2)~ THEN REPLY @2 GOTO MR1
	IF ~!RandomNum(2,2)~ THEN REPLY @2 GOTO MR1.1
	IF ~~ THEN REPLY @3 GOTO MR4			

CHAIN KTMAOER MR4	
	@6
	=@9
	END	
	IF ~RandomNum(6,6)~ THEN REPLY @2 GOTO MR1
	IF ~!RandomNum(6,6)~ THEN REPLY @2 GOTO MR1.1
	IF ~~ THEN REPLY @3 GOTO MR2		

CHAIN IF~Global("ktmaomi","GLOBAL",5)~THEN KTMAOER MR5		
	@10
	END
	IF ~~ THEN REPLY @11 GOTO MR6			
	IF ~~ THEN REPLY @12 EXTERN KTNVGUI MR7			
	IF ~PartyHasItem("ktmaoli")~ THEN REPLY @16 GOTO MR8	

CHAIN KTMAOER MR6			
	@13
	=@14
	END
	IF ~~ THEN 
EXIT	

CHAIN KTNVGUI MR7		
	@15
	END
	IF ~~ THEN 
EXIT	

CHAIN KTMAOER MR8		
	@17
	=@18
	END
	IF ~~ THEN
	DO ~TakePartyItemNum("ktmaoli",1)
		DestroyItem("ktmaoli") 	
		SetGlobal("ktyouhao","GLOBAL",1)
		ActionOverride(Player1,ReallyForceSpell(Player1,WIZARD_FRIENDS))~
EXIT
