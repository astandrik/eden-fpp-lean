import PriceArithmeticSpreadG00
import PriceArithmeticSpreadG01
import PriceArithmeticSpreadG02
import PriceArithmeticSpreadG03
import PriceArithmeticSpreadG04
import PriceArithmeticSpreadG05
import PriceArithmeticSpreadG06
import PriceArithmeticSpreadG07
import PriceArithmeticSpreadG08
import PriceArithmeticSpreadG09
import PriceArithmeticSpreadG10
import PriceArithmeticSpreadG11
import PriceArithmeticSpreadG12
import PriceArithmeticSpreadG13
import PriceArithmeticSpreadG14
import PriceArithmeticSpreadG15
import PriceArithmeticSpreadG16
import PriceArithmeticSpreadG17
import PriceArithmeticSpreadG18

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem numbersSpread : spreadCheck 16 centerRows16 deltaRows16 spreadPlan = true := by
  have h0 := verifiedSpread_00
  have h1 := verifiedSpread_01
  have h2 := verifiedSpread_02
  have h3 := verifiedSpread_03
  have h4 := verifiedSpread_04
  have h5 := verifiedSpread_05
  have h6 := verifiedSpread_06
  have h7 := verifiedSpread_07
  have h8 := verifiedSpread_08
  have h9 := verifiedSpread_09
  have h10 := verifiedSpread_10
  have h11 := verifiedSpread_11
  have h12 := verifiedSpread_12
  have h13 := verifiedSpread_13
  have h14 := verifiedSpread_14
  have h15 := verifiedSpread_15
  have h16 := verifiedSpread_16
  have h17 := verifiedSpread_17
  have h18 := verifiedSpread_18
  unfold spreadCheck at *
  unfold spreadPlan
  simp only [List.all_append, h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, Bool.and_true]

end EdenPrice
#check EdenPrice.numbersSpread
#print axioms EdenPrice.numbersSpread
