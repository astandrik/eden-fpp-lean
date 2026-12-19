import S6Tag
import S6Forestk03210
import S6Raw0321

namespace EdenSix.Rk03210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0321.length = 288 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest370 : LeftTag (leftPass book paymentL 3 flagL) branchforest370 := ⟨by decide +kernel⟩
theorem okbranchforest482 : LeftTag (leftPass book paymentL 3 flagL) branchforest482 := ⟨by decide +kernel⟩
theorem okbranchforest483 : LeftTag (leftPass book paymentL 3 flagL) branchforest483 := tagTree (k:=8175) okbranchforest370 okbranchforest482
theorem okbranchforest560 : LeftTag (leftPass book paymentL 3 flagL) branchforest560 := ⟨by decide +kernel⟩
theorem okbranchforest587 : LeftTag (leftPass book paymentL 3 flagL) branchforest587 := ⟨by decide +kernel⟩
theorem okbranchforest588 : LeftTag (leftPass book paymentL 3 flagL) branchforest588 := tagTree (k:=15853) okbranchforest560 okbranchforest587
theorem okbranchforest589 : LeftTag (leftPass book paymentL 3 flagL) branchforest589 := tagTree (k:=23581) okbranchforest483 okbranchforest588
theorem okforest : LeftTag (leftPass book paymentL 3 flagL) forest := tagShift (k:=77) okbranchforest589
theorem part0to20 : RegionTag forest book 3 flagR c0321 0 20 := ⟨by decide +kernel⟩
theorem part20to40 : RegionTag forest book 3 flagR c0321 20 20 := ⟨by decide +kernel⟩
theorem part40to60 : RegionTag forest book 3 flagR c0321 40 20 := ⟨by decide +kernel⟩
theorem part20to60 : RegionTag forest book 3 flagR c0321 20 40 := tagJoin part20to40 part40to60
theorem part0to60 : RegionTag forest book 3 flagR c0321 0 60 := tagJoin part0to20 part20to60
theorem part60to80 : RegionTag forest book 3 flagR c0321 60 20 := ⟨by decide +kernel⟩
theorem part80to100 : RegionTag forest book 3 flagR c0321 80 20 := ⟨by decide +kernel⟩
theorem part60to100 : RegionTag forest book 3 flagR c0321 60 40 := tagJoin part60to80 part80to100
theorem part100to120 : RegionTag forest book 3 flagR c0321 100 20 := ⟨by decide +kernel⟩
theorem part120to140 : RegionTag forest book 3 flagR c0321 120 20 := ⟨by decide +kernel⟩
theorem part100to140 : RegionTag forest book 3 flagR c0321 100 40 := tagJoin part100to120 part120to140
theorem part60to140 : RegionTag forest book 3 flagR c0321 60 80 := tagJoin part60to100 part100to140
theorem part0to140 : RegionTag forest book 3 flagR c0321 0 140 := tagJoin part0to60 part60to140
theorem part140to160 : RegionTag forest book 3 flagR c0321 140 20 := ⟨by decide +kernel⟩
theorem part160to180 : RegionTag forest book 3 flagR c0321 160 20 := ⟨by decide +kernel⟩
theorem part140to180 : RegionTag forest book 3 flagR c0321 140 40 := tagJoin part140to160 part160to180
theorem part180to200 : RegionTag forest book 3 flagR c0321 180 20 := ⟨by decide +kernel⟩
theorem part200to220 : RegionTag forest book 3 flagR c0321 200 20 := ⟨by decide +kernel⟩
theorem part180to220 : RegionTag forest book 3 flagR c0321 180 40 := tagJoin part180to200 part200to220
theorem part140to220 : RegionTag forest book 3 flagR c0321 140 80 := tagJoin part140to180 part180to220
theorem part220to240 : RegionTag forest book 3 flagR c0321 220 20 := ⟨by decide +kernel⟩
theorem part240to260 : RegionTag forest book 3 flagR c0321 240 20 := ⟨by decide +kernel⟩
theorem part220to260 : RegionTag forest book 3 flagR c0321 220 40 := tagJoin part220to240 part240to260
theorem part260to280 : RegionTag forest book 3 flagR c0321 260 20 := ⟨by decide +kernel⟩
theorem part280to288 : RegionTag forest book 3 flagR c0321 280 8 := ⟨by decide +kernel⟩
theorem part260to288 : RegionTag forest book 3 flagR c0321 260 28 := tagJoin part260to280 part280to288
theorem part220to288 : RegionTag forest book 3 flagR c0321 220 68 := tagJoin part220to260 part260to288
theorem part140to288 : RegionTag forest book 3 flagR c0321 140 148 := tagJoin part140to220 part220to288
theorem part0to288 : RegionTag forest book 3 flagR c0321 0 288 := tagJoin part0to140 part140to288

theorem complete : Complete forest book 3 paymentL paymentR flagL flagR c0321 :=
  tagFinish colsCount clean funds okforest part0to288

end EdenSix.Rk03210
#print axioms EdenSix.Rk03210.complete
