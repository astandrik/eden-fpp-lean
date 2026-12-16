import Joined01
import AllRows00
import AllRows01
import AllRows02
import AllRows03
import AllRows04
import AllRows05
import AllRows06
import AllRows07
import AllRows08
import AllRows09
import AllRows10
import AllRows11
import AllRows12
import AllRows13
import AllRows14
import AllRows15
import AllRows16
import PriceNumbers0
import PriceNumbers1
import PriceNumbers2
import PriceNumbers3
import PriceNumbersSpread

/-! All finite obligations, with no arguments and no additional axioms. -/
namespace EdenForty.Packed
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 60000

theorem allExact01 : ExactTables01 :=
  ⟨exactRows00,
    exactRows01,
    exactRows02,
    exactRows03,
    exactRows04,
    exactRows05,
    exactRows06,
    exactRows07,
    exactRows08,
    exactRows09,
    exactRows10,
    exactRows11,
    exactRows12,
    exactRows13,
    exactRows14,
    exactRows15,
    exactRows16⟩

theorem allPriced01 : PricedTables01 :=
  ⟨EdenPrice.numbers0, EdenPrice.numbers1, EdenPrice.numbers2,
   EdenPrice.numbers3, EdenPrice.numbersSpread⟩

theorem verified01 : ∀ d : Fin 17, Passed01 d.val :=
  joined01 allExact01 allPriced01

end EdenForty.Packed
#check EdenForty.Packed.verified01
#print axioms EdenForty.Packed.allExact01
#print axioms EdenForty.Packed.allPriced01
#print axioms EdenForty.Packed.verified01
