////////////////////////////////////////////////////////////////////////////////
/*	ROMANCE ENHANCEMENT
	
	jc_inc_rom
	
	Include script for Romance Enhancement.
                                                                              */
////////////////////////////////////////////////////////////////////////////////

////////////////////////////////////////////////////////////////////////////////
/*	ROM_LeviathanCheck()

	TRUE if:
	- Progress with Bastila's romance is greater than Carth's, regardless of
	  player gender.
	- Progress in both romances is equal and the player is male.
	- The player is male and he has either failed Carth's romance or has not
	  progressed far enough to complete it.
	
	FALSE if:
	- Progress in Carth's romance is greater than Bastila's, regardless of gender.
	- Progress in both romances is equal and the player is female.
	- The player is female and has either failed Bastila's romance or has not
	  progressed far enough to complete it.
	
	Note to future modders:
	
	Currently this only checks the globals K_SWG_BASTILA and K_SWG_CARTH, which
	track the party members' personal quests as well as their romance progress.
	The goal is to eventually have separate globals for just the romance so	this
	can be more like "Is the player romantically interested in Bastila/Carth?"
	and not just "Has the player talked to Bastila/Carth?" But that	will require
	an overhaul and different logic, so this must suffice for now.
	
	JC 2020-01-16                                                             */
////////////////////////////////////////////////////////////////////////////////
int ROM_LeviathanCheck() {

int nMale = GetGender(GetFirstPC()) == GENDER_MALE;
int nBast = GetGlobalNumber("K_SWG_BASTILA");
int nCarth = GetGlobalNumber("K_SWG_CARTH");

// 99 means failure
if( nBast == 99 )
	nBast = 0;
if( nCarth == 99 )
	nCarth = 0;
// 12 means they kissed, 13 means they talked about it after,
// treat those equally as far as the romance progress is concerned
if( nBast == 12 )
	nBast = 13;

if( nBast > nCarth )
	return TRUE;
if( nBast == nCarth && nMale )
	return TRUE;
if( nMale && nCarth < 13 )
	return TRUE;
return FALSE;

}

////////////////////////////////////////////////////////////////////////////////
/*	ROM_LeviathanCheck()

	Final check for Bastila's romance used on the Unknown World & Star Forge.
	
	Returns true if the romance is still active.
	
	JC 2020-01-18                                                             */
////////////////////////////////////////////////////////////////////////////////
int ROM_BastFinalCheck() {

int nBast = GetGlobalNumber("K_SWG_BASTILA");

return nBast >= 12 && nBast != 99;

}