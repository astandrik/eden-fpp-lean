import PriceArithmetic2G00
import PriceArithmetic2G01
import PriceArithmetic2G02
import PriceArithmetic2G03
import PriceArithmetic2G04
import PriceArithmetic2G05
import PriceArithmetic2G06
import PriceArithmetic2G07
import PriceArithmetic2G08
import PriceArithmetic2G09
import PriceArithmetic2G10
import PriceArithmetic2G11
import PriceArithmetic2G12
import PriceArithmetic2G13

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem numbers2 : sliceCheck 2 matrixRows2 plan2 = true := by
  have h0 := verified2_00
  have h1 := verified2_01
  have h2 := verified2_02
  have h3 := verified2_03
  have h4 := verified2_04
  have h5 := verified2_05
  have h6 := verified2_06
  have h7 := verified2_07
  have h8 := verified2_08
  have h9 := verified2_09
  have h10 := verified2_10
  have h11 := verified2_11
  have h12 := verified2_12
  have h13 := verified2_13
  unfold sliceCheck at *
  unfold plan2
  simp only [List.all_append, h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, Bool.and_true]

end EdenPrice
#check EdenPrice.numbers2
#print axioms EdenPrice.numbers2
