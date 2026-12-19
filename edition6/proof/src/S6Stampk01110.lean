import S6Tag
import S6Forestk01110
import S6Raw0111

namespace EdenSix.Rk01110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0111.length = 280 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest280 : LeftTag (leftPass book paymentL 1 flagL) branchforest280 := ⟨by decide +kernel⟩
theorem okbranchforest473 : LeftTag (leftPass book paymentL 1 flagL) branchforest473 := ⟨by decide +kernel⟩
theorem okbranchforest474 : LeftTag (leftPass book paymentL 1 flagL) branchforest474 := tagTree (k:=8781) okbranchforest280 okbranchforest473
theorem okbranchforest536 : LeftTag (leftPass book paymentL 1 flagL) branchforest536 := ⟨by decide +kernel⟩
theorem okbranchforest545 : LeftTag (leftPass book paymentL 1 flagL) branchforest545 := ⟨by decide +kernel⟩
theorem okbranchforest546 : LeftTag (leftPass book paymentL 1 flagL) branchforest546 := tagTree (k:=14181) okbranchforest536 okbranchforest545
theorem okbranchforest547 : LeftTag (leftPass book paymentL 1 flagL) branchforest547 := tagTree (k:=24025) okbranchforest474 okbranchforest546
theorem okforest : LeftTag (leftPass book paymentL 1 flagL) forest := tagShift (k:=77) okbranchforest547
theorem part0to20 : RegionTag forest book 1 flagR c0111 0 20 := ⟨by decide +kernel⟩
theorem part20to40 : RegionTag forest book 1 flagR c0111 20 20 := ⟨by decide +kernel⟩
theorem part40to60 : RegionTag forest book 1 flagR c0111 40 20 := ⟨by decide +kernel⟩
theorem part20to60 : RegionTag forest book 1 flagR c0111 20 40 := tagJoin part20to40 part40to60
theorem part0to60 : RegionTag forest book 1 flagR c0111 0 60 := tagJoin part0to20 part20to60
theorem part60to80 : RegionTag forest book 1 flagR c0111 60 20 := ⟨by decide +kernel⟩
theorem part80to100 : RegionTag forest book 1 flagR c0111 80 20 := ⟨by decide +kernel⟩
theorem part60to100 : RegionTag forest book 1 flagR c0111 60 40 := tagJoin part60to80 part80to100
theorem part100to120 : RegionTag forest book 1 flagR c0111 100 20 := ⟨by decide +kernel⟩
theorem part120to140 : RegionTag forest book 1 flagR c0111 120 20 := ⟨by decide +kernel⟩
theorem part100to140 : RegionTag forest book 1 flagR c0111 100 40 := tagJoin part100to120 part120to140
theorem part60to140 : RegionTag forest book 1 flagR c0111 60 80 := tagJoin part60to100 part100to140
theorem part0to140 : RegionTag forest book 1 flagR c0111 0 140 := tagJoin part0to60 part60to140
theorem part140to160 : RegionTag forest book 1 flagR c0111 140 20 := ⟨by decide +kernel⟩
theorem part160to180 : RegionTag forest book 1 flagR c0111 160 20 := ⟨by decide +kernel⟩
theorem part180to200 : RegionTag forest book 1 flagR c0111 180 20 := ⟨by decide +kernel⟩
theorem part160to200 : RegionTag forest book 1 flagR c0111 160 40 := tagJoin part160to180 part180to200
theorem part140to200 : RegionTag forest book 1 flagR c0111 140 60 := tagJoin part140to160 part160to200
theorem part200to220 : RegionTag forest book 1 flagR c0111 200 20 := ⟨by decide +kernel⟩
theorem part220to240 : RegionTag forest book 1 flagR c0111 220 20 := ⟨by decide +kernel⟩
theorem part200to240 : RegionTag forest book 1 flagR c0111 200 40 := tagJoin part200to220 part220to240
theorem part240to260 : RegionTag forest book 1 flagR c0111 240 20 := ⟨by decide +kernel⟩
theorem part260to280 : RegionTag forest book 1 flagR c0111 260 20 := ⟨by decide +kernel⟩
theorem part240to280 : RegionTag forest book 1 flagR c0111 240 40 := tagJoin part240to260 part260to280
theorem part200to280 : RegionTag forest book 1 flagR c0111 200 80 := tagJoin part200to240 part240to280
theorem part140to280 : RegionTag forest book 1 flagR c0111 140 140 := tagJoin part140to200 part200to280
theorem part0to280 : RegionTag forest book 1 flagR c0111 0 280 := tagJoin part0to140 part140to280

theorem complete : Complete forest book 1 paymentL paymentR flagL flagR c0111 :=
  tagFinish colsCount clean funds okforest part0to280

end EdenSix.Rk01110
#print axioms EdenSix.Rk01110.complete
