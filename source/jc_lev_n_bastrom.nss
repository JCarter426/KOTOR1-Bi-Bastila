////////////////////////////////////////////////////////////////////////////////
/*	ROMANCE ENHANCEMENT
	
	jc_n_lev_bastrom
	
	Returns true if Saul does NOT torture Bastila to goad the player
	(i.e. he tortures Carth).
	Based on romance progress rather than strictly gender.
	
	JC 2020-01-16                                                             */
////////////////////////////////////////////////////////////////////////////////

#include "jc_inc_rom"

int StartingConditional() {

return !ROM_LeviathanCheck();

}