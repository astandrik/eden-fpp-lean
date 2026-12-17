import Integer01
import Shift01

/- Boundary checks for the explanatory examples in Section 7.1. -/
namespace G01Examples
open EdenForty
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 32768

def raw : Atm := some (0,2)

theorem unprocessed :
    (1623:ℝ) / 10^6 < contact g01 join01 edge01 0 0 raw raw := by
  rw [contact01_eq, div_lt_div_iff₀ (by norm_num) cd01_pos]
  have witness : (1623:ℤ)*cd01 < contactInt01 0 0 raw raw * 10^6 := by decide +kernel
  exact_mod_cast witness

theorem different_at_fifteen :
    contact g01 join01 edge01 (-16) 0 none none <
    contact g01 join01 edge01 (-15) 0 none none := by
  rw [contact01_eq,contact01_eq,div_lt_div_iff_of_pos_right cd01_pos]
  have witness : contactInt01 (-16) 0 none none < contactInt01 (-15) 0 none none := by decide +kernel
  exact_mod_cast witness

theorem from_sixteen (i : ℤ) (hi : i ≤ -16) (x y : Atm) :
    contact g01 join01 edge01 i 0 x y = contact g01 join01 edge01 (-16) 0 x y :=
  contact01_gap i hi x y

end G01Examples
#check G01Examples.unprocessed
#check G01Examples.different_at_fifteen
#check G01Examples.from_sixteen
#print axioms G01Examples.unprocessed
#print axioms G01Examples.different_at_fifteen
#print axioms G01Examples.from_sixteen
