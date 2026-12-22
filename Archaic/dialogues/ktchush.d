BEGIN KTCHUSH

CHAIN IF~Global("ktchush","GLOBAL",0)~THEN KTCHUSH CS0
	@0
	=@1
	END
	IF ~~ THEN REPLY @2 GOTO CS1

CHAIN KTCHUSH CS1
	@3
	=@4
	END
	IF ~~ THEN REPLY @5 GOTO CS2
	
CHAIN KTCHUSH CS2
	@6
	=@7
	END
	IF ~~ THEN REPLY @8 GOTO CS3

CHAIN KTCHUSH CS3	
	@9
	END
	IF ~~ THEN REPLY @10 GOTO CS4
	
CHAIN KTCHUSH CS4	
	@11
	=@12
	END
	IF ~~ THEN
	DO ~SetGlobal("ktchush","GLOBAL",1)
		AddJournalEntry(@10024,QUEST)~
EXIT
	
CHAIN IF~GlobalLT("ktchush","GLOBAL",10)~THEN KTCHUSH CS5	
	@13
	END
	IF ~Global("ktanhao","GLOBAL",6) Global("ktfeidou","KETE06",0)~ THEN REPLY @51 GOTO FB5
	IF ~PartyHasItem("ktmiyao") PartyHasItem("ktkadou") Global("ktanhao","GLOBAL",6) Global("ktfeidou","KETE06",2)~ THEN REPLY @64 GOTO FB5.3
	IF ~Global("ktnvgui","GLOBAL",2) Global("ktmaomi","GLOBAL",0)~ THEN REPLY @32 GOTO CS9	
	IF ~~ THEN REPLY @14 GOTO CS6	
	IF ~~ THEN REPLY @16 GOTO CS8	
	IF ~!Global("ktchush","GLOBAL",8) !Global("ktchush","GLOBAL",9)~ THEN REPLY @15 GOTO CS7
	IF ~Global("ktchush","GLOBAL",8)~ THEN REPLY @15 GOTO FB3	
	IF ~Global("ktchush","GLOBAL",9)~ THEN REPLY @15 GOTO FB4		
	IF ~PartyHasItem("ktshiwu") Global("ktchush","GLOBAL",6)~ THEN REPLY @39 GOTO FB1
	IF ~PartyHasItem("ktshiwu") Global("ktchush","GLOBAL",7)~ THEN REPLY @39 GOTO FB2
		
CHAIN KTCHUSH CS8		
	@17
	=@18
	END
	IF ~~ THEN 	
EXIT	
	
CHAIN KTCHUSH CS7
	@19
	END
	IF ~~ THEN REPLY @20 GOTO CS7.1
	
CHAIN KTCHUSH CS7.1		
	@21
	END
	IF ~~ THEN 	
EXIT	

CHAIN KTCHUSH CS6		
	@22
	=@23
	=@24
	=@25
	END
	IF ~~ THEN REPLY @26 GOTO CS6.1 	
	IF ~Global("ktyinjiu","GLOBAL",4)~ THEN REPLY @29 GOTO CS6.2	

CHAIN KTCHUSH CS6.1		
	@27
	=@28
	END
	IF ~~ THEN 	
EXIT	
	
CHAIN KTCHUSH CS6.2
	@30
	=@31
	END
	IF ~~ THEN 	
EXIT	

CHAIN KTCHUSH CS9
	@33
	=@34
	END
	IF ~~ THEN REPLY @35 GOTO CS10

CHAIN KTCHUSH CS10
	@36	
	=@37
	=@38
	END
	IF ~~ THEN 	
	DO ~SetGlobal("ktmaomi","GLOBAL",1)
		GiveItemCreate("ktmaoli",Player1,1,0,0)
		AddJournalEntry(@10025,QUEST)~
EXIT
	
CHAIN KTCHUSH FB1	
	@40
	=@41
	=@42
	END
	IF ~~ THEN REPLY @44 GOTO FB1.1

CHAIN KTCHUSH FB1.1	
	@45
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktchush","GLOBAL",8)
		TakePartyItemNum("ktshiwu",1)		
		DestroyItem("ktshiwu") 
		EraseJournalEntry(@10028)
		EraseJournalEntry(@10027)
		EraseJournalEntry(@10024)
		AddExperienceParty(2000)			
		AddJournalEntry(@10029,QUEST_DONE)~
EXIT

CHAIN KTCHUSH FB2	
	@40
	=@41
	=@43
	END
	IF ~~ THEN REPLY @44 GOTO FB2.1

CHAIN KTCHUSH FB2.1	
	@46
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktchush","GLOBAL",9)
		TakePartyItemNum("ktshiwu",1)
		DestroyItem("ktshiwu")
		EraseJournalEntry(@10028)
		EraseJournalEntry(@10027)
		EraseJournalEntry(@10024)
		AddExperienceParty(2500)
		AddJournalEntry(@10029,QUEST_DONE)~
EXIT

CHAIN KTCHUSH FB3	
	@47
	=@48
	END
	IF ~~ THEN 
	DO ~StartStore("ktdacai",LastTalkedToBy())~
EXIT

CHAIN KTCHUSH FB4	
	@49
	=@50
	END
	IF ~~ THEN 
	DO ~StartStore("ktdacan",LastTalkedToBy())~
EXIT

CHAIN KTCHUSH FB5
	@52
	=@53
	=@58
	END
	IF ~~ THEN REPLY @59 GOTO FB5.1 	

CHAIN KTCHUSH FB5.1
	@60
	=@61
	END
	IF ~~ THEN REPLY @62 GOTO FB5.2

CHAIN KTCHUSH FB5.2	
	@63
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktfeidou","KETE06",1)
		AddJournalEntry(@10045,QUEST)~
EXIT

CHAIN KTCHUSH FB5.3		
	@65
	END	
	IF ~~ THEN REPLY @66 GOTO FB5.4	
	IF ~~ THEN REPLY @67 GOTO FB5.4	

CHAIN KTCHUSH FB5.4	
	@68
	=@69
	=@54
	END
	IF ~~ THEN REPLY @55 GOTO FB6
	IF ~~ THEN REPLY @56 GOTO FB7

CHAIN KTCHUSH FB6
	@57
	END
	IF ~~ THEN
	DO ~SetGlobal("ktjieju","GLOBAL",1)
		SetGlobal("ktanhao","GLOBAL",7)
		TakePartyItemNum("ktmiyao",1)
		TakePartyItemNum("ktkadou",1)
		DestroyItem("ktmiyao") 
		GiveItemCreate("ktkafei",Player1,1,0,0)~
EXIT

CHAIN KTCHUSH FB7
	@57
	END
	IF ~~ THEN
	DO ~SetGlobal("ktjieju","GLOBAL",2)
		SetGlobal("ktanhao","GLOBAL",7)
		TakePartyItemNum("ktmiyao",1)
		TakePartyItemNum("ktkadou",1)	
		DestroyItem("ktmiyao") 
		GiveItemCreate("ktkafei",Player1,1,0,0)~
EXIT
