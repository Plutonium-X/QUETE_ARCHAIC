BEGIN KTYONGR

CHAIN IF~Global("ktyongren","GLOBAL",1)~THEN KTYONGR YR0
	@0
	END
	IF ~~ THEN REPLY @1 GOTO YR1	
	IF ~~ THEN REPLY @2 GOTO YR1
	
CHAIN KTYONGR YR1
	@3
	END
	IF ~~ THEN REPLY @4 GOTO YR2 	
	
CHAIN KTYONGR YR2	
	@5
	END
	IF ~~ THEN REPLY @6 GOTO YR3 	 	
	IF ~~ THEN REPLY @7 GOTO YR3 	
	
CHAIN KTYONGR YR3
	@8
	=@9
	END
	IF ~~ THEN REPLY @10 GOTO YR4
	IF ~~ THEN REPLY @11 GOTO YR4	
	
CHAIN KTYONGR YR4	
	@12
	=@13
	END
	IF ~~ THEN REPLY @14 GOTO YR5 	
	
CHAIN KTYONGR YR5
	@15
	=@16
	END
	IF ~~ THEN REPLY @17 GOTO YR6  	
	IF ~~ THEN REPLY @18 GOTO YR6  		

CHAIN KTYONGR YR6
	@19
	END
	IF ~~ THEN 	
	DO ~SetGlobal("ktyongren","GLOBAL",2)
		AddJournalEntry(@10012,QUEST)~	
EXIT
	
CHAIN IF~Global("ktyongren","GLOBAL",2)~THEN KTYONGR YR7	
	@20
	END
	IF ~~ THEN REPLY @21 GOTO YR7.1	 	
	IF ~~ THEN REPLY @22 GOTO YR7.2	 		
	IF ~~ THEN REPLY @23 GOTO YR7.3		
	
CHAIN KTYONGR YR7.3
	@24
	END
	IF ~~ THEN REPLY @25 GOTO YR7.31	 	 	
	
CHAIN KTYONGR YR7.31	
	@26
	=@27
	END
	IF ~~ THEN	
EXIT

CHAIN KTYONGR YR7.2
	@28
	=@29
	END
	IF ~~ THEN REPLY @30 GOTO YR7.21	 	 

CHAIN KTYONGR YR7.21
	@31
	END
	IF ~~ THEN	
EXIT

CHAIN KTYONGR YR7.1
	@32
	=@33
	END
	IF ~~ THEN	
EXIT

CHAIN IF~Global("ktyongren","GLOBAL",3)~THEN KTYONGR YR8
	@34
	== KTBLOCK @35
	== KTYONGR @36 
	== KTBLOCK @37	
	== KTYONGR @38	
	END
	IF ~~ THEN REPLY @39 EXTERN KTLAGRE YR9
	
CHAIN KTLAGRE YR9
	@40
	== KTBLOCK @41
	== KTBLOCK @42
	END
	IF ~~ THEN REPLY @43 EXTERN KTYONGR YR10	
	
CHAIN KTYONGR YR10	
	@44
	=@45
	END
	IF ~~ THEN
	DO ~SetGlobal("ktyongren","GLOBAL",4)
		MoveToPointNoInterrupt([660.810])
		DestroySelf()~
EXIT	
	
CHAIN IF~Global("ktyongren","GLOBAL",4)~THEN KTYONGR YR11 
	@46
	END	
	IF ~~ THEN REPLY @47 GOTO YR11.1
	IF ~~ THEN REPLY @48 GOTO YR11.2	
	IF ~~ THEN REPLY @21 GOTO YR7.1	 	
	IF ~~ THEN REPLY @22 GOTO YR7.2	 		
	IF ~~ THEN REPLY @23 GOTO YR7.3	
	
CHAIN KTYONGR YR11.2	
	@49
	=@50
	END
	IF ~~ THEN
	DO ~SetGlobal("KTDisplay","KETE01",6)
		SetGlobal("ktyongren","GLOBAL",5)
		SetGlobal("ktxiaoshi","KETE01",3)		
		EraseJournalEntry(@10012)	
		AddJournalEntry(@10013,QUEST_DONE)
		MoveToPointNoInterrupt([340.670])
		DestroySelf()~
EXIT
	
CHAIN KTYONGR YR11.1	
	@51
	=@52
	END
	IF ~~ THEN
	DO ~SetGlobal("KTDisplay","KETE01",7)
		SetGlobal("ktyongren","GLOBAL",6)
		SetGlobal("ktxiaoshi","KETE01",3)
		AddExperienceParty(1000)	
		EraseJournalEntry(@10012)			
		AddJournalEntry(@10014,QUEST_DONE)~
EXIT
		
CHAIN IF~Global("ktyongren","GLOBAL",6)~THEN KTYONGR ER0
	@53
	END
	IF ~Global("ktfangdong","GLOBAL",4) PartyHasItem("ktdongx")~ THEN REPLY @66 GOTO ER4
	IF ~Global("ktxiaoshi","KETE01",3)~ THEN REPLY @54 GOTO ER1
	IF ~Global("ktxiaoshi","KETE01",4)~ THEN REPLY @55 GOTO ER2	
	IF ~~ THEN REPLY @22 GOTO YR7.2	
	IF ~~ THEN REPLY @23 GOTO YR7.3	
	IF ~Global("ktchush","GLOBAL",1)~ THEN REPLY @78 GOTO EW1
	IF ~Global("ktchush","GLOBAL",2)~ THEN REPLY @94 GOTO EW4
	IF ~Global("ktnvair","GLOBAL",2)~ THEN REPLY @101 GOTO MH1
	IF ~Global("ktrenwu","GLOBAL",26)~ THEN REPLY @133 GOTO WS2
	IF ~Global("ktrenwu","GLOBAL",27)~ THEN REPLY @131 GOTO WS7

CHAIN KTYONGR ER1
	@56
	=@57
	END
	IF ~~ THEN REPLY @58 GOTO ER3

CHAIN KTYONGR ER3
	@59
	=@60
	=@61
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktxiaoshi","KETE01",4)	
		SetGlobal("ktfangdong","GLOBAL",1)
		AddJournalEntry(@10015,QUEST)~
EXIT

CHAIN KTYONGR ER2
	@62
	END
	IF ~~ THEN REPLY @63 GOTO ER2.1 	
	IF ~~ THEN REPLY @64 GOTO ER2.1
	
CHAIN KTYONGR ER2.1
	@65
	END
	IF ~~ THEN 
EXIT	
	
CHAIN KTYONGR ER4
	@67
	=@68
	=@69
	END
	IF ~~ THEN REPLY @70 GOTO ER5
	
CHAIN KTYONGR ER5
	@71
	=@72
	END
	IF ~~ THEN REPLY @73 GOTO ER6
	IF ~~ THEN REPLY @74 GOTO ER6		
	
CHAIN KTYONGR ER6
	@75
	=@76
	=@77
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktfangdong","GLOBAL",5)
		GiveItemCreate("ktdongy",Player1,1,0,0)
		TakePartyItemNum("ktdongx",1)	
		DestroyItem("ktdongx") 
		EraseJournalEntry(@10015)	
		EraseJournalEntry(@10016)	
		EraseJournalEntry(@10017)
		EraseJournalEntry(@10018)	
		AddExperienceParty(2000)		
		AddJournalEntry(@10019,QUEST_DONE)~
EXIT

CHAIN KTYONGR EW1
	@79
	END
	IF ~~ THEN REPLY @80 GOTO EW2		 

CHAIN KTYONGR EW2
	@81
	END
	IF ~~ THEN REPLY @82 GOTO EW3		 

CHAIN KTYONGR EW3
	@83
	=@84
	END
	IF ~~ THEN REPLY @85 GOTO EW4		 
	IF ~~ THEN REPLY @86 GOTO EW4

CHAIN KTYONGR EW4
	@87
	=@88
	END
	IF ~~ THEN REPLY @89 GOTO EW5

CHAIN KTYONGR EW5
	@90
	END
	IF ~PartyGoldGT(599)~ THEN REPLY @91 GOTO EW6
	IF ~PartyGoldGT(999)~ THEN REPLY @97 GOTO EW6.2	
	IF ~~ THEN REPLY @92 GOTO EW6.1

CHAIN KTYONGR EW6.1
	@93
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktchush","GLOBAL",2)~
EXIT

CHAIN KTYONGR EW6
	@95
	=@96
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktchush","GLOBAL",3)
		SetGlobal("ktchuqian1","KETE01",1)
		TakePartyGold(500)	
		AddJournalEntry(@10027,QUEST)
		MoveToPointNoInterrupt([340.670])
		DestroySelf()~
EXIT

CHAIN KTYONGR EW6.2
	@95
	=@96
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktchush","GLOBAL",3)
		SetGlobal("ktchuqian2","KETE01",1)
		TakePartyGold(1000)	
		AddJournalEntry(@10027,QUEST)
		MoveToPointNoInterrupt([340.670])
		DestroySelf()~
EXIT
		
CHAIN IF~Global("ktyongren","GLOBAL",7) Global("ktchush","GLOBAL",5)~THEN KTYONGR CG1
	@98
	=@99
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktchush","GLOBAL",6)
		SetGlobal("ktyongren","GLOBAL",6)
		GiveItemCreate("ktshiwu",Player1,1,0,0)
		AddJournalEntry(@10028,QUEST)~
EXIT

CHAIN IF~Global("ktyongren","GLOBAL",7) Global("ktchush","GLOBAL",6)~THEN KTYONGR CG2
	@100
	=@99
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktchush","GLOBAL",7)
		SetGlobal("ktyongren","GLOBAL",6)
		GiveItemCreate("ktshiwu",Player1,1,0,0)
		AddJournalEntry(@10028,QUEST)~
EXIT

CHAIN KTYONGR MH1
	@102
	END
	IF ~~ THEN REPLY @104 GOTO MH2.1
	IF ~~ THEN REPLY @103 GOTO MH2 

CHAIN KTYONGR MH2.1
	@105
	END
	IF ~~ THEN REPLY @103 GOTO MH2   

CHAIN KTYONGR MH2
	@106
	END
	IF ~~ THEN REPLY @107 GOTO MH3   

CHAIN KTYONGR MH3
	@108
	=@109
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktnvair","GLOBAL",3)
		AddJournalEntry(@10036,QUEST)~
EXIT

CHAIN IF~Global("ktyongren","GLOBAL",10)~THEN KTYONGR WS0
	@110
	=@111
	END
	IF ~~ THEN REPLY @112 GOTO WS1

CHAIN KTYONGR WS1
	@113
	=@114
	END
	IF ~~ THEN REPLY @115 GOTO WS2

CHAIN KTYONGR WS2
	@116
	=@117
	END
	IF ~~ THEN REPLY @118 GOTO WS3
	IF ~~ THEN REPLY @119 GOTO WS4

CHAIN KTYONGR WS4
	@120
	=@121
	=@122
	END
	IF ~~ THEN 
	DO ~MoveToPointNoInterrupt([340.670])
		DestroySelf()~
EXIT	

CHAIN KTYONGR WS3
	@123
	=@124
	END
	IF ~~ THEN REPLY @125 GOTO WS5 

CHAIN KTYONGR WS5
	@126
	=@127
	END
	IF ~~ THEN REPLY @128 GOTO WS6 
	IF ~~ THEN REPLY @119 GOTO WS4

CHAIN KTYONGR WS6
	@129
	=@130
	END
	IF ~~ THEN 
	DO ~SetGlobal("ktyongren","GLOBAL",6)
            SetGlobal("ktrenwu","GLOBAL",27)~	
EXIT

CHAIN KTYONGR WS7
	@132
	END
	IF ~~ THEN 
	DO ~StartStore("ktdaca2",LastTalkedToBy())~
EXIT
