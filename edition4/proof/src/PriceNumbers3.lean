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
import PriceArithmetic3G17
import PriceArithmetic3G18
import PriceArithmetic3G19
import PriceArithmetic3G20
import PriceArithmetic3G21
import PriceArithmetic3G22
import PriceArithmetic3G23
import PriceArithmetic3G24
import PriceArithmetic3G25
import PriceArithmetic3G26
import PriceArithmetic3G27
import PriceArithmetic3G28
import PriceArithmetic3G29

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
  have h17 := verified3_17
  have h18 := verified3_18
  have h19 := verified3_19
  have h20 := verified3_20
  have h21 := verified3_21
  have h22 := verified3_22
  have h23 := verified3_23
  have h24 := verified3_24
  have h25 := verified3_25
  have h26 := verified3_26
  have h27 := verified3_27
  have h28 := verified3_28
  have h29 := verified3_29
  unfold sliceCheck at *
  unfold plan3
  simp only [List.all_append, h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, Bool.and_true]

end EdenPrice
#check EdenPrice.numbers3
#print axioms EdenPrice.numbers3
