import PriceArithmetic1G00
import PriceArithmetic1G01
import PriceArithmetic1G02
import PriceArithmetic1G03
import PriceArithmetic1G04
import PriceArithmetic1G05
import PriceArithmetic1G06
import PriceArithmetic1G07
import PriceArithmetic1G08
import PriceArithmetic1G09
import PriceArithmetic1G10
import PriceArithmetic1G11
import PriceArithmetic1G12
import PriceArithmetic1G13
import PriceArithmetic1G14
import PriceArithmetic1G15
import PriceArithmetic1G16
import PriceArithmetic1G17
import PriceArithmetic1G18
import PriceArithmetic1G19
import PriceArithmetic1G20
import PriceArithmetic1G21
import PriceArithmetic1G22
import PriceArithmetic1G23

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem numbers1 : sliceCheck 1 matrixRows1 plan1 = true := by
  have h0 := verified1_00
  have h1 := verified1_01
  have h2 := verified1_02
  have h3 := verified1_03
  have h4 := verified1_04
  have h5 := verified1_05
  have h6 := verified1_06
  have h7 := verified1_07
  have h8 := verified1_08
  have h9 := verified1_09
  have h10 := verified1_10
  have h11 := verified1_11
  have h12 := verified1_12
  have h13 := verified1_13
  have h14 := verified1_14
  have h15 := verified1_15
  have h16 := verified1_16
  have h17 := verified1_17
  have h18 := verified1_18
  have h19 := verified1_19
  have h20 := verified1_20
  have h21 := verified1_21
  have h22 := verified1_22
  have h23 := verified1_23
  unfold sliceCheck at *
  unfold plan1
  simp only [List.all_append, h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, Bool.and_true]

end EdenPrice
#check EdenPrice.numbers1
#print axioms EdenPrice.numbers1
