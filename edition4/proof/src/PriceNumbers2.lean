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
import PriceArithmetic2G14
import PriceArithmetic2G15
import PriceArithmetic2G16
import PriceArithmetic2G17
import PriceArithmetic2G18
import PriceArithmetic2G19
import PriceArithmetic2G20
import PriceArithmetic2G21
import PriceArithmetic2G22
import PriceArithmetic2G23
import PriceArithmetic2G24
import PriceArithmetic2G25
import PriceArithmetic2G26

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
  have h14 := verified2_14
  have h15 := verified2_15
  have h16 := verified2_16
  have h17 := verified2_17
  have h18 := verified2_18
  have h19 := verified2_19
  have h20 := verified2_20
  have h21 := verified2_21
  have h22 := verified2_22
  have h23 := verified2_23
  have h24 := verified2_24
  have h25 := verified2_25
  have h26 := verified2_26
  unfold sliceCheck at *
  unfold plan2
  simp only [List.all_append, h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, Bool.and_true]

end EdenPrice
#check EdenPrice.numbers2
#print axioms EdenPrice.numbers2
