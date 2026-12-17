import PriceArithmetic3G00
import PriceArithmetic3G01
import PriceArithmetic3G02
import PriceArithmetic3G03
import PriceArithmetic3G04
import PriceArithmetic3G05
import PriceArithmetic3G06
import PriceArithmetic3G07
import PriceArithmetic3G08
import PriceArithmetic3G09
import PriceArithmetic3G10
import PriceArithmetic3G11
import PriceArithmetic3G12
import PriceArithmetic3G13
import PriceArithmetic3G14
import PriceArithmetic3G15
import PriceArithmetic3G16

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem numbers3 : sliceCheck 3 matrixRows3 plan3 = true := by
  have h0 := verified3_00
  have h1 := verified3_01
  have h2 := verified3_02
  have h3 := verified3_03
  have h4 := verified3_04
  have h5 := verified3_05
  have h6 := verified3_06
  have h7 := verified3_07
  have h8 := verified3_08
  have h9 := verified3_09
  have h10 := verified3_10
  have h11 := verified3_11
  have h12 := verified3_12
  have h13 := verified3_13
  have h14 := verified3_14
  have h15 := verified3_15
  have h16 := verified3_16
  unfold sliceCheck at *
  unfold plan3
  simp only [List.all_append, h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, Bool.and_true]

end EdenPrice
#check EdenPrice.numbers3
#print axioms EdenPrice.numbers3
