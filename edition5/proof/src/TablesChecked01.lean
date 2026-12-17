import Joined01
import AllRows00
import AllRows01
import AllRows02
import AllRows03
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
    Band.exactRows04,
    Band.exactRows05,
    Band.exactRows06,
    Band.exactRows07,
    Band.exactRows08,
    Band.exactRows09,
    Band.exactRows10,
    Band.exactRows11,
    Band.exactRows12,
    Band.exactRows13,
    Band.exactRows14,
    Band.exactRows15,
    Band.exactRows16⟩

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
