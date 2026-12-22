EXTEND_BOTTOM WSMITH01 13

IF ~PartyHasItem("ktdingc")~ THEN GOTO ktupgradecz

END

APPEND WSMITH01

IF ~~ THEN BEGIN ktupgradecz
SAY @1016
IF ~Global("ktForgecz","GLOBAL",0)
    PartyGoldGT(4999)
    PartyHasItem("ktdingc")
    NumItemsPartyGT("ktyofen",4)~
    THEN REPLY @1017
    DO ~SetGlobal("ktForgecz","GLOBAL",1)
	SetGlobal("ktCromwellcz","GLOBAL",1)
    TakePartyGold(5000)
    DestroyGold(5000)~
    GOTO 56

IF ~~ THEN REPLY @1018 GOTO ktupgradeNocz
END

IF ~~ THEN BEGIN ktupgradeNocz
SAY @1019
COPY_TRANS WSMITH01 13
END

END