EXTEND_BOTTOM WSMITH01 13

IF ~PartyHasItem("ktshouz")~ THEN GOTO ktupgradesz

END

APPEND WSMITH01

IF ~~ THEN BEGIN ktupgradesz
SAY @1012
IF ~Global("ktForgesz","GLOBAL",0)
    PartyGoldGT(4999)
    PartyHasItem("ktshouz")
    NumItemsPartyGT("ktanfen",4)
    NumItemsPartyGT("ktqifen",4)~
    THEN REPLY @1013
    DO ~SetGlobal("ktForgesz","GLOBAL",1)
	SetGlobal("ktCromwellsz","GLOBAL",1)
    TakePartyGold(5000)
    DestroyGold(5000)~
    GOTO 56

IF ~~ THEN REPLY @1014 GOTO ktupgradeNosz
END

IF ~~ THEN BEGIN ktupgradeNosz
SAY @1015
COPY_TRANS WSMITH01 13
END

END