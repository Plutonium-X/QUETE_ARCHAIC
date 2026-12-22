BEGIN KTFANGD

CHAIN IF~Global("ktfangdong","GLOBAL",2)~THEN KTFANGD FD0
	@0
	=@1
	END
	IF ~~ THEN REPLY @2 GOTO FD1
	IF ~~ THEN REPLY @3 GOTO FD1	
	
CHAIN KTFANGD FD1
	@4
	END
	IF ~~ THEN REPLY @5 GOTO FD2 	
	IF ~~ THEN REPLY @6 GOTO FD2.1		
	
CHAIN KTFANGD FD2	
	@7
	END
	IF ~~ THEN REPLY @6 GOTO FD2.1		 	
	
CHAIN KTFANGD FD2.1
	@8
	END
	IF ~~ THEN REPLY @9 GOTO FD3
	
CHAIN KTFANGD FD3
	@10
	=@11
	END
	IF ~~ THEN REPLY @12 GOTO FD4 	
	IF ~~ THEN REPLY @13 GOTO FD4.1	
	
CHAIN KTFANGD FD4	
	@14
	END	
	IF ~~ THEN REPLY @13 GOTO FD4.1		
	
CHAIN KTFANGD FD4.1
	@15
	=@16
	END
	IF ~~ THEN REPLY @19 GOTO FD5 		
	IF ~PartyGoldGT(999)~ THEN REPLY @17 GOTO FD5.1	
	IF ~~ THEN REPLY @18 GOTO FD5.2
	
CHAIN KTFANGD FD5
	@20
	END
	IF ~PartyGoldGT(999)~ THEN REPLY @17 GOTO FD5.1	
	IF ~~ THEN REPLY @18 GOTO FD5.2
	
CHAIN KTFANGD FD5.1
	@21
	END
	IF ~~ THEN 	
	DO ~SetGlobal("ktfangdong","GLOBAL",4)	
		TakePartyGold(1000)
		GiveItemCreate("ktdongx",Player1,1,0,0)		
		AddJournalEntry(@10016,QUEST)
		EscapeArea()~
EXIT
	
CHAIN KTFANGD FD5.2	
	@22
	END
	IF ~~ THEN REPLY @23 GOTO FD6
	IF ~~ THEN REPLY @24 GOTO FD6
	
CHAIN KTFANGD FD6
	@25
	END
	IF ~~ THEN 	
	DO ~SetGlobal("ktfangdong","GLOBAL",3)		
		AddJournalEntry(@10017,QUEST)~	
EXIT	
	
CHAIN IF~Global("ktfangdong","GLOBAL",3)~THEN KTFANGD FD7	
	@26
	END
	IF ~PartyHasItem("POTN14") PartyHasItem("POTN36") ~ THEN REPLY @27 GOTO FD8		
	IF ~PartyGoldGT(999)~ THEN REPLY @32 GOTO FD5.1		
	IF ~~ THEN REPLY @28 GOTO FD9	
	
CHAIN KTFANGD FD9
	@29
	END	
	IF ~~ THEN 	
EXIT		
	
CHAIN KTFANGD FD8
	@30
	=@31
	END	
	IF ~~ THEN	
	DO ~SetGlobal("ktfangdong","GLOBAL",4)	
		TakePartyItemNum("POTN36",1)		
		TakePartyItemNum("POTN14",1)
		DestroyItem("POTN36") 
		DestroyItem("POTN14") 
		GiveItemCreate("ktdongx",Player1,1,0,0)		
		AddJournalEntry(@10018,QUEST)
		EscapeArea()~
EXIT	

CHAIN IF~Global("ktfangdong","GLOBAL",6)~THEN KTFANGD XD0	
	@33
	== KTMAIHA @34
	== KTFANGD @35
	== KTMAIHA @36
	== KTFANGD @37 
	END	
	IF ~~ THEN REPLY @38 GOTO XD1
	IF ~~ THEN REPLY @39 GOTO XD1

CHAIN KTFANGD XD1	
	@40
	== KTMAIHA @41 
	== KTFANGD @42
	END	
	IF ~~ THEN REPLY @43 GOTO XD2 	
	IF ~~ THEN REPLY @44 GOTO XD3 	

CHAIN KTFANGD XD2			
	@45
	END	
	IF ~~ THEN REPLY @46 GOTO XD2.1	
	IF ~~ THEN REPLY @44 GOTO XD3 	

CHAIN KTFANGD XD2.1
	@47
	=@48
	=@49
	END	
	IF ~~ THEN 	
	DO ~SetGlobal("ktfangdong","GLOBAL",7)	
		SetGlobal("ktmaiha","GLOBAL",5)
		ReputationInc(-2)
		GiveGoldForce(1500)	
		ActionOverride("ktfangs",MoveToPointNoInterrupt([2260.2010]))
		ActionOverride("ktfangs",DestroySelf())	
		ActionOverride("ktmaiha",MoveToPointNoInterrupt([2260.2010]))
		ActionOverride("ktmaiha",DestroySelf())~
EXIT	

CHAIN KTFANGD XD3	
	@50
	== KTMAIHA @51  
	== KTFANGD @52
	== KTMAIHA @53
	END	
	IF ~~ THEN
	DO ~SetGlobal("ktfangdong","GLOBAL",7)	
		SetGlobal("ktmaiha","GLOBAL",5)
		ActionOverride("ktmaiha",EscapeArea())
		ChangeEnemyAlly("ktfangs",ENEMY)~
EXIT	
