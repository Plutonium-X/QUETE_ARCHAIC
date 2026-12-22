EXTEND_BOTTOM WSMITH01 13

IF ~PartyHasItem("ktwudao")~ THEN GOTO ktupgradewd

END

APPEND WSMITH01

IF ~~ THEN BEGIN ktupgradewd
SAY @1004
IF ~Global("ktForgewd","GLOBAL",0)
    PartyGoldGT(4999)
    PartyHasItem("ktwudao")
    NumItemsPartyGT("ktanfen",4)
    NumItemsPartyGT("ktqifen",4)~
    THEN REPLY @1005
    DO ~SetGlobal("ktForgewd","GLOBAL",1)
	SetGlobal("ktCromwellwd","GLOBAL",1)
    TakePartyGold(5000)
    DestroyGold(5000)~
    GOTO 56

IF ~~ THEN REPLY @1006 GOTO ktupgradeNowd
END

IF ~~ THEN BEGIN ktupgradeNowd
SAY @1007
COPY_TRANS WSMITH01 13
END

END