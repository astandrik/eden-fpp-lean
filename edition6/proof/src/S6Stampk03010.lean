import S6Tag
import S6Forestk03010
import S6Raw0301

namespace EdenSix.Rk03010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0301.length = 288 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest341 : LeftTag (leftPass book paymentL 3 flagL) branchforest341 := ⟨by decide +kernel⟩
theorem okbranchforest540 : LeftTag (leftPass book paymentL 3 flagL) branchforest540 := ⟨by decide +kernel⟩
theorem okbranchforest541 : LeftTag (leftPass book paymentL 3 flagL) branchforest541 := tagTree (k:=9244) okbranchforest341 okbranchforest540
theorem okbranchforest619 : LeftTag (leftPass book paymentL 3 flagL) branchforest619 := ⟨by decide +kernel⟩
theorem okbranchforest666 : LeftTag (leftPass book paymentL 3 flagL) branchforest666 := ⟨by decide +kernel⟩
theorem okbranchforest667 : LeftTag (leftPass book paymentL 3 flagL) branchforest667 := tagTree (k:=15847) okbranchforest619 okbranchforest666
theorem okbranchforest668 : LeftTag (leftPass book paymentL 3 flagL) branchforest668 := tagTree (k:=23580) okbranchforest541 okbranchforest667
theorem okforest : LeftTag (leftPass book paymentL 3 flagL) forest := tagShift (k:=77) okbranchforest668
theorem part0to18 : RegionTag forest book 3 flagR c0301 0 18 := ⟨by decide +kernel⟩
theorem part18to36 : RegionTag forest book 3 flagR c0301 18 18 := ⟨by decide +kernel⟩
theorem part0to36 : RegionTag forest book 3 flagR c0301 0 36 := tagJoin part0to18 part18to36
theorem part36to54 : RegionTag forest book 3 flagR c0301 36 18 := ⟨by decide +kernel⟩
theorem part54to72 : RegionTag forest book 3 flagR c0301 54 18 := ⟨by decide +kernel⟩
theorem part36to72 : RegionTag forest book 3 flagR c0301 36 36 := tagJoin part36to54 part54to72
theorem part0to72 : RegionTag forest book 3 flagR c0301 0 72 := tagJoin part0to36 part36to72
theorem part72to90 : RegionTag forest book 3 flagR c0301 72 18 := ⟨by decide +kernel⟩
theorem part90to108 : RegionTag forest book 3 flagR c0301 90 18 := ⟨by decide +kernel⟩
theorem part72to108 : RegionTag forest book 3 flagR c0301 72 36 := tagJoin part72to90 part90to108
theorem part108to126 : RegionTag forest book 3 flagR c0301 108 18 := ⟨by decide +kernel⟩
theorem part126to144 : RegionTag forest book 3 flagR c0301 126 18 := ⟨by decide +kernel⟩
theorem part108to144 : RegionTag forest book 3 flagR c0301 108 36 := tagJoin part108to126 part126to144
theorem part72to144 : RegionTag forest book 3 flagR c0301 72 72 := tagJoin part72to108 part108to144
theorem part0to144 : RegionTag forest book 3 flagR c0301 0 144 := tagJoin part0to72 part72to144
theorem part144to162 : RegionTag forest book 3 flagR c0301 144 18 := ⟨by decide +kernel⟩
theorem part162to180 : RegionTag forest book 3 flagR c0301 162 18 := ⟨by decide +kernel⟩
theorem part144to180 : RegionTag forest book 3 flagR c0301 144 36 := tagJoin part144to162 part162to180
theorem part180to198 : RegionTag forest book 3 flagR c0301 180 18 := ⟨by decide +kernel⟩
theorem part198to216 : RegionTag forest book 3 flagR c0301 198 18 := ⟨by decide +kernel⟩
theorem part180to216 : RegionTag forest book 3 flagR c0301 180 36 := tagJoin part180to198 part198to216
theorem part144to216 : RegionTag forest book 3 flagR c0301 144 72 := tagJoin part144to180 part180to216
theorem part216to234 : RegionTag forest book 3 flagR c0301 216 18 := ⟨by decide +kernel⟩
theorem part234to252 : RegionTag forest book 3 flagR c0301 234 18 := ⟨by decide +kernel⟩
theorem part216to252 : RegionTag forest book 3 flagR c0301 216 36 := tagJoin part216to234 part234to252
theorem part252to270 : RegionTag forest book 3 flagR c0301 252 18 := ⟨by decide +kernel⟩
theorem part270to288 : RegionTag forest book 3 flagR c0301 270 18 := ⟨by decide +kernel⟩
theorem part252to288 : RegionTag forest book 3 flagR c0301 252 36 := tagJoin part252to270 part270to288
theorem part216to288 : RegionTag forest book 3 flagR c0301 216 72 := tagJoin part216to252 part252to288
theorem part144to288 : RegionTag forest book 3 flagR c0301 144 144 := tagJoin part144to216 part216to288
theorem part0to288 : RegionTag forest book 3 flagR c0301 0 288 := tagJoin part0to144 part144to288

theorem complete : Complete forest book 3 paymentL paymentR flagL flagR c0301 :=
  tagFinish colsCount clean funds okforest part0to288

end EdenSix.Rk03010
#print axioms EdenSix.Rk03010.complete
