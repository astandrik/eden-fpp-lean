import S6Tag
import S6Forestk02210
import S6Raw0221

namespace EdenSix.Rk02210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0221.length = 284 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest389 : LeftTag (leftPass book paymentL 2 flagL) branchforest389 := ⟨by decide +kernel⟩
theorem okbranchforest563 : LeftTag (leftPass book paymentL 2 flagL) branchforest563 := ⟨by decide +kernel⟩
theorem okbranchforest564 : LeftTag (leftPass book paymentL 2 flagL) branchforest564 := tagTree (k:=9249) okbranchforest389 okbranchforest563
theorem okbranchforest646 : LeftTag (leftPass book paymentL 2 flagL) branchforest646 := ⟨by decide +kernel⟩
theorem okbranchforest672 : LeftTag (leftPass book paymentL 2 flagL) branchforest672 := ⟨by decide +kernel⟩
theorem okbranchforest673 : LeftTag (leftPass book paymentL 2 flagL) branchforest673 := tagTree (k:=15089) okbranchforest646 okbranchforest672
theorem okbranchforest674 : LeftTag (leftPass book paymentL 2 flagL) branchforest674 := tagTree (k:=24027) okbranchforest564 okbranchforest673
theorem okforest : LeftTag (leftPass book paymentL 2 flagL) forest := tagShift (k:=77) okbranchforest674
theorem part0to18 : RegionTag forest book 2 flagR c0221 0 18 := ⟨by decide +kernel⟩
theorem part18to36 : RegionTag forest book 2 flagR c0221 18 18 := ⟨by decide +kernel⟩
theorem part0to36 : RegionTag forest book 2 flagR c0221 0 36 := tagJoin part0to18 part18to36
theorem part36to54 : RegionTag forest book 2 flagR c0221 36 18 := ⟨by decide +kernel⟩
theorem part54to72 : RegionTag forest book 2 flagR c0221 54 18 := ⟨by decide +kernel⟩
theorem part36to72 : RegionTag forest book 2 flagR c0221 36 36 := tagJoin part36to54 part54to72
theorem part0to72 : RegionTag forest book 2 flagR c0221 0 72 := tagJoin part0to36 part36to72
theorem part72to90 : RegionTag forest book 2 flagR c0221 72 18 := ⟨by decide +kernel⟩
theorem part90to108 : RegionTag forest book 2 flagR c0221 90 18 := ⟨by decide +kernel⟩
theorem part72to108 : RegionTag forest book 2 flagR c0221 72 36 := tagJoin part72to90 part90to108
theorem part108to126 : RegionTag forest book 2 flagR c0221 108 18 := ⟨by decide +kernel⟩
theorem part126to144 : RegionTag forest book 2 flagR c0221 126 18 := ⟨by decide +kernel⟩
theorem part108to144 : RegionTag forest book 2 flagR c0221 108 36 := tagJoin part108to126 part126to144
theorem part72to144 : RegionTag forest book 2 flagR c0221 72 72 := tagJoin part72to108 part108to144
theorem part0to144 : RegionTag forest book 2 flagR c0221 0 144 := tagJoin part0to72 part72to144
theorem part144to162 : RegionTag forest book 2 flagR c0221 144 18 := ⟨by decide +kernel⟩
theorem part162to180 : RegionTag forest book 2 flagR c0221 162 18 := ⟨by decide +kernel⟩
theorem part144to180 : RegionTag forest book 2 flagR c0221 144 36 := tagJoin part144to162 part162to180
theorem part180to198 : RegionTag forest book 2 flagR c0221 180 18 := ⟨by decide +kernel⟩
theorem part198to216 : RegionTag forest book 2 flagR c0221 198 18 := ⟨by decide +kernel⟩
theorem part180to216 : RegionTag forest book 2 flagR c0221 180 36 := tagJoin part180to198 part198to216
theorem part144to216 : RegionTag forest book 2 flagR c0221 144 72 := tagJoin part144to180 part180to216
theorem part216to234 : RegionTag forest book 2 flagR c0221 216 18 := ⟨by decide +kernel⟩
theorem part234to252 : RegionTag forest book 2 flagR c0221 234 18 := ⟨by decide +kernel⟩
theorem part216to252 : RegionTag forest book 2 flagR c0221 216 36 := tagJoin part216to234 part234to252
theorem part252to270 : RegionTag forest book 2 flagR c0221 252 18 := ⟨by decide +kernel⟩
theorem part270to284 : RegionTag forest book 2 flagR c0221 270 14 := ⟨by decide +kernel⟩
theorem part252to284 : RegionTag forest book 2 flagR c0221 252 32 := tagJoin part252to270 part270to284
theorem part216to284 : RegionTag forest book 2 flagR c0221 216 68 := tagJoin part216to252 part252to284
theorem part144to284 : RegionTag forest book 2 flagR c0221 144 140 := tagJoin part144to216 part216to284
theorem part0to284 : RegionTag forest book 2 flagR c0221 0 284 := tagJoin part0to144 part144to284

theorem complete : Complete forest book 2 paymentL paymentR flagL flagR c0221 :=
  tagFinish colsCount clean funds okforest part0to284

end EdenSix.Rk02210
#print axioms EdenSix.Rk02210.complete
