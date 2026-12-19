import S6Tag
import S6Forestk01120
import S6Raw0112

namespace EdenSix.Rk01120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0112.length = 280 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest286 : LeftTag (leftPass book paymentL 1 flagL) branchforest286 := ⟨by decide +kernel⟩
theorem okbranchforest510 : LeftTag (leftPass book paymentL 1 flagL) branchforest510 := ⟨by decide +kernel⟩
theorem okbranchforest511 : LeftTag (leftPass book paymentL 1 flagL) branchforest511 := tagTree (k:=8632) okbranchforest286 okbranchforest510
theorem okbranchforest617 : LeftTag (leftPass book paymentL 1 flagL) branchforest617 := ⟨by decide +kernel⟩
theorem okbranchforest689 : LeftTag (leftPass book paymentL 1 flagL) branchforest689 := ⟨by decide +kernel⟩
theorem okbranchforest690 : LeftTag (leftPass book paymentL 1 flagL) branchforest690 := tagTree (k:=14181) okbranchforest617 okbranchforest689
theorem okbranchforest691 : LeftTag (leftPass book paymentL 1 flagL) branchforest691 := tagTree (k:=24025) okbranchforest511 okbranchforest690
theorem okforest : LeftTag (leftPass book paymentL 1 flagL) forest := tagShift (k:=77) okbranchforest691
theorem part0to18 : RegionTag forest book 1 flagR c0112 0 18 := ⟨by decide +kernel⟩
theorem part18to36 : RegionTag forest book 1 flagR c0112 18 18 := ⟨by decide +kernel⟩
theorem part0to36 : RegionTag forest book 1 flagR c0112 0 36 := tagJoin part0to18 part18to36
theorem part36to54 : RegionTag forest book 1 flagR c0112 36 18 := ⟨by decide +kernel⟩
theorem part54to72 : RegionTag forest book 1 flagR c0112 54 18 := ⟨by decide +kernel⟩
theorem part36to72 : RegionTag forest book 1 flagR c0112 36 36 := tagJoin part36to54 part54to72
theorem part0to72 : RegionTag forest book 1 flagR c0112 0 72 := tagJoin part0to36 part36to72
theorem part72to90 : RegionTag forest book 1 flagR c0112 72 18 := ⟨by decide +kernel⟩
theorem part90to108 : RegionTag forest book 1 flagR c0112 90 18 := ⟨by decide +kernel⟩
theorem part72to108 : RegionTag forest book 1 flagR c0112 72 36 := tagJoin part72to90 part90to108
theorem part108to126 : RegionTag forest book 1 flagR c0112 108 18 := ⟨by decide +kernel⟩
theorem part126to144 : RegionTag forest book 1 flagR c0112 126 18 := ⟨by decide +kernel⟩
theorem part108to144 : RegionTag forest book 1 flagR c0112 108 36 := tagJoin part108to126 part126to144
theorem part72to144 : RegionTag forest book 1 flagR c0112 72 72 := tagJoin part72to108 part108to144
theorem part0to144 : RegionTag forest book 1 flagR c0112 0 144 := tagJoin part0to72 part72to144
theorem part144to162 : RegionTag forest book 1 flagR c0112 144 18 := ⟨by decide +kernel⟩
theorem part162to180 : RegionTag forest book 1 flagR c0112 162 18 := ⟨by decide +kernel⟩
theorem part144to180 : RegionTag forest book 1 flagR c0112 144 36 := tagJoin part144to162 part162to180
theorem part180to198 : RegionTag forest book 1 flagR c0112 180 18 := ⟨by decide +kernel⟩
theorem part198to216 : RegionTag forest book 1 flagR c0112 198 18 := ⟨by decide +kernel⟩
theorem part180to216 : RegionTag forest book 1 flagR c0112 180 36 := tagJoin part180to198 part198to216
theorem part144to216 : RegionTag forest book 1 flagR c0112 144 72 := tagJoin part144to180 part180to216
theorem part216to234 : RegionTag forest book 1 flagR c0112 216 18 := ⟨by decide +kernel⟩
theorem part234to252 : RegionTag forest book 1 flagR c0112 234 18 := ⟨by decide +kernel⟩
theorem part216to252 : RegionTag forest book 1 flagR c0112 216 36 := tagJoin part216to234 part234to252
theorem part252to270 : RegionTag forest book 1 flagR c0112 252 18 := ⟨by decide +kernel⟩
theorem part270to280 : RegionTag forest book 1 flagR c0112 270 10 := ⟨by decide +kernel⟩
theorem part252to280 : RegionTag forest book 1 flagR c0112 252 28 := tagJoin part252to270 part270to280
theorem part216to280 : RegionTag forest book 1 flagR c0112 216 64 := tagJoin part216to252 part252to280
theorem part144to280 : RegionTag forest book 1 flagR c0112 144 136 := tagJoin part144to216 part216to280
theorem part0to280 : RegionTag forest book 1 flagR c0112 0 280 := tagJoin part0to144 part144to280

theorem complete : Complete forest book 1 paymentL paymentR flagL flagR c0112 :=
  tagFinish colsCount clean funds okforest part0to280

end EdenSix.Rk01120
#print axioms EdenSix.Rk01120.complete
