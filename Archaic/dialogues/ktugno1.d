EXTEND_BOTTOM WSMITH01 13

IF ~PartyHasItem("ktchang")~ THEN GOTO ktupgradecg

END

APPEND WSMITH01

IF ~~ THEN BEGIN ktupgradecg
SAY @1000
IF ~Global("ktForgecg","GLOBAL",0)
    PartyGoldGT(4999)
    PartyHasItem("ktchang")
    NumItemsPartyGT("ktanfen",4)
    NumItemsPartyGT("ktqifen",4)~
    THEN REPLY @1001
    DO ~SetGlobal("ktForgecg","GLOBAL",1)
	SetGlobal("ktCromwellcg","GLOBAL",1)
    TakePartyGold(5000)
    DestroyGold(5000)~
    GOTO 56

IF ~~ THEN REPLY @1002 GOTO ktupgradeNocg
END

IF ~~ THEN BEGIN ktupgradeNocg
SAY @1003
COPY_TRANS WSMITH01 13
END

END