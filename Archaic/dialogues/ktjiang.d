BEGIN KTJIANG

CHAIN IF~Global("ktjiang","GLOBAL",0)~THEN KTJIANG JA0
	@0
	=@1
	END
	IF ~~ THEN REPLY @2 GOTO JA1

CHAIN KTJIANG JA1
	@3
	=@4
	END
	IF ~~ THEN REPLY @5 GOTO JA2	
	
CHAIN KTJIANG JA2	
	@6
	=@7
	END
	IF ~~ THEN REPLY @8 GOTO JA3	
	
CHAIN KTJIANG JA3
	@9
	=@10
	=@11
	END
	IF ~~ THEN REPLY @12 GOTO JA4	
	
CHAIN KTJIANG JA4
	@13
	=@14
	END
	IF ~~ THEN 	
	DO ~AddJournalEntry(@10021,QUEST)
		SetGlobal("ktjiang","GLOBAL",1)~
EXIT

CHAIN IF~Global("ktjiang","GLOBAL",1)~THEN KTJIANG JA5	
	@15
	END
	IF ~~ THEN REPLY @16 GOTO JA6 	
	IF ~~ THEN REPLY @17 GOTO JA7 		
	IF ~GlobalLT("ktnvair","GLOBAL",4)~ THEN REPLY @34 GOTO JA10 	
	IF ~Global("ktnvair","GLOBAL",4)~ THEN REPLY @40 GOTO JA11 		
	IF ~NumItemsPartyGT("CHAN04",4) Global("ktjiang","GLOBAL",1)~ THEN REPLY @27 GOTO JA8 		
		
CHAIN KTJIANG JA6
	@18	
	=@19
	END
	IF ~~ THEN REPLY @20 GOTO JA6.1		
	
CHAIN KTJIANG JA6.1	
	@21
	=@22	
	END
	IF ~~ THEN 
EXIT	
	
CHAIN KTJIANG JA7
	@23
	=@24
	=@25
	=@26
	END
	IF ~~ THEN 
EXIT	
	
CHAIN KTJIANG JA8	
	@28
	END
	IF ~~ THEN REPLY @29 GOTO JA8.1		 	
	
CHAIN KTJIANG JA8.1
	@30
	=@31
	=@32
	END
	IF ~~ THEN 	
	DO ~SetGlobal("ktjiang","GLOBAL",2)
		TakePartyItemNum("CHAN04",5)
		DestroyItem("CHAN04") 
		DestroyItem("CHAN04") 
		DestroyItem("CHAN04") 
		DestroyItem("CHAN04") 
		DestroyItem("CHAN04") 
		GiveItemCreate("ktjiube",Player1,1,0,0)		
		AddExperienceParty(2000)
		EraseJournalEntry(@10021)
		AddJournalEntry(@10022,QUEST_DONE)~
EXIT
		
CHAIN IF~Global("ktjiang","GLOBAL",2)~THEN KTJIANG JA9	
	@33
	END
	IF ~~ THEN REPLY @16 GOTO JA6 	
	IF ~~ THEN REPLY @17 GOTO JA7
	IF ~GlobalLT("ktnvair","GLOBAL",4)~ THEN REPLY @34 GOTO JA10 	
	IF ~Global("ktnvair","GLOBAL",4)~ THEN REPLY @40 GOTO JA11 		
	
CHAIN KTJIANG JA10
	@35
	== KTJIANG @36
	== KTNVAIR @37	
	== KTJIANG @38	
	== KTNVAIR @39		
	END
	IF ~~ THEN 
EXIT

CHAIN KTJIANG JA11
	@41
	== KTJIANG @42
	== KTNVAIR @43	
	END
	IF ~~ THEN 
EXIT	
