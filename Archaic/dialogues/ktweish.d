BEGIN KTWEISH

CHAIN IF~RandomNum(5,1) Global("ktweish","GLOBAL",0)~THEN KTWEISH WS0
	@0
	END
	IF ~~ THEN 
EXIT
	
CHAIN IF~RandomNum(5,2) Global("ktweish","GLOBAL",0)~THEN KTWEISH WS1
	@1
	END
	IF ~~ THEN 
EXIT
		
CHAIN IF~RandomNum(5,3) Global("ktweish","GLOBAL",0)~THEN KTWEISH WS2
	@2
	END	
	IF ~~ THEN 
EXIT
	
CHAIN IF~RandomNum(5,4) Global("ktweish","GLOBAL",0)~THEN KTWEISH WS3
	@3
	END	
	IF ~~ THEN 
EXIT
	
CHAIN IF~RandomNum(5,5) Global("ktweish","GLOBAL",0)~THEN KTWEISH WS4
	@4
	END	
	IF ~~ THEN 
EXIT		
	