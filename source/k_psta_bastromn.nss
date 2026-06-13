////////////////////////////////////////////////////////////////////////////////
/*	ROMANCE ENHANCEMENT
	
	k_psta_bastromn
	
	Returns true if Bastila romance is not active.
	
	JC 2020-01-18                                                             */
////////////////////////////////////////////////////////////////////////////////
#include "jc_inc_rom"

int StartingConditional() {

return !ROM_BastFinalCheck();

}