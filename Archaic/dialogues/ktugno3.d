EXTEND_BOTTOM WSMITH01 13

IF ~PartyHasItem("kthalbj")~ THEN GOTO ktupgradezj

END

APPEND WSMITH01

IF ~~ THEN BEGIN ktupgradezj
SAY @1008
IF ~Global("ktForgezj","GLOBAL",0)
    PartyGoldGT(4999)
    PartyHasItem("kthalbj")
    NumItemsPartyGT("ktanfen",4)
    NumItemsPartyGT("ktqifen",4)~
    THEN REPLY @1009
    DO ~SetGlobal("ktForgezj","GLOBAL",1)
	SetGlobal("ktCromwellzj","GLOBAL",1)
    TakePartyGold(5000)
    DestroyGold(5000)~
    GOTO 56

IF ~~ THEN REPLY @1010 GOTO ktupgradeNozj
END

IF ~~ THEN BEGIN ktupgradeNozj
SAY @1011
COPY_TRANS WSMITH01 13
END

END