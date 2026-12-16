import PriceArithmetic0G00
import PriceArithmetic0G01
import PriceArithmetic0G02
import PriceArithmetic0G03
import PriceArithmetic0G04
import PriceArithmetic0G05
import PriceArithmetic0G06
import PriceArithmetic0G07
import PriceArithmetic0G08
import PriceArithmetic0G09
import PriceArithmetic0G10
import PriceArithmetic0G11
import PriceArithmetic0G12
import PriceArithmetic0G13
import PriceArithmetic0G14

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem numbers0 : sliceCheck 0 matrixRows0 plan0 = true := by
  have h0 := verified0_00
  have h1 := verified0_01
  have h2 := verified0_02
  have h3 := verified0_03
  have h4 := verified0_04
  have h5 := verified0_05
  have h6 := verified0_06
  have h7 := verified0_07
  have h8 := verified0_08
  have h9 := verified0_09
  have h10 := verified0_10
  have h11 := verified0_11
  have h12 := verified0_12
  have h13 := verified0_13
  have h14 := verified0_14
  unfold sliceCheck at *
  unfold plan0
  simp only [List.all_append, h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, Bool.and_true]

end EdenPrice
#check EdenPrice.numbers0
#print axioms EdenPrice.numbers0
