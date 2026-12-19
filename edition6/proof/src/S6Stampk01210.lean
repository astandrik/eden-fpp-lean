import S6Tag
import S6Forestk01210
import S6Raw0121

namespace EdenSix.Rk01210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0121.length = 280 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest283 : LeftTag (leftPass book paymentL 1 flagL) branchforest283 := ⟨by decide +kernel⟩
theorem okbranchforest477 : LeftTag (leftPass book paymentL 1 flagL) branchforest477 := ⟨by decide +kernel⟩
theorem okbranchforest478 : LeftTag (leftPass book paymentL 1 flagL) branchforest478 := tagTree (k:=9860) okbranchforest283 okbranchforest477
theorem okbranchforest525 : LeftTag (leftPass book paymentL 1 flagL) branchforest525 := ⟨by decide +kernel⟩
theorem okbranchforest537 : LeftTag (leftPass book paymentL 1 flagL) branchforest537 := ⟨by decide +kernel⟩
theorem okbranchforest538 : LeftTag (leftPass book paymentL 1 flagL) branchforest538 := tagTree (k:=14768) okbranchforest525 okbranchforest537
theorem okbranchforest539 : LeftTag (leftPass book paymentL 1 flagL) branchforest539 := tagTree (k:=24656) okbranchforest478 okbranchforest538
theorem okforest : LeftTag (leftPass book paymentL 1 flagL) forest := tagShift (k:=77) okbranchforest539
theorem part0to20 : RegionTag forest book 1 flagR c0121 0 20 := ⟨by decide +kernel⟩
theorem part20to40 : RegionTag forest book 1 flagR c0121 20 20 := ⟨by decide +kernel⟩
theorem part40to60 : RegionTag forest book 1 flagR c0121 40 20 := ⟨by decide +kernel⟩
theorem part20to60 : RegionTag forest book 1 flagR c0121 20 40 := tagJoin part20to40 part40to60
theorem part0to60 : RegionTag forest book 1 flagR c0121 0 60 := tagJoin part0to20 part20to60
theorem part60to80 : RegionTag forest book 1 flagR c0121 60 20 := ⟨by decide +kernel⟩
theorem part80to100 : RegionTag forest book 1 flagR c0121 80 20 := ⟨by decide +kernel⟩
theorem part60to100 : RegionTag forest book 1 flagR c0121 60 40 := tagJoin part60to80 part80to100
theorem part100to120 : RegionTag forest book 1 flagR c0121 100 20 := ⟨by decide +kernel⟩
theorem part120to140 : RegionTag forest book 1 flagR c0121 120 20 := ⟨by decide +kernel⟩
theorem part100to140 : RegionTag forest book 1 flagR c0121 100 40 := tagJoin part100to120 part120to140
theorem part60to140 : RegionTag forest book 1 flagR c0121 60 80 := tagJoin part60to100 part100to140
theorem part0to140 : RegionTag forest book 1 flagR c0121 0 140 := tagJoin part0to60 part60to140
theorem part140to160 : RegionTag forest book 1 flagR c0121 140 20 := ⟨by decide +kernel⟩
theorem part160to180 : RegionTag forest book 1 flagR c0121 160 20 := ⟨by decide +kernel⟩
theorem part180to200 : RegionTag forest book 1 flagR c0121 180 20 := ⟨by decide +kernel⟩
theorem part160to200 : RegionTag forest book 1 flagR c0121 160 40 := tagJoin part160to180 part180to200
theorem part140to200 : RegionTag forest book 1 flagR c0121 140 60 := tagJoin part140to160 part160to200
theorem part200to220 : RegionTag forest book 1 flagR c0121 200 20 := ⟨by decide +kernel⟩
theorem part220to240 : RegionTag forest book 1 flagR c0121 220 20 := ⟨by decide +kernel⟩
theorem part200to240 : RegionTag forest book 1 flagR c0121 200 40 := tagJoin part200to220 part220to240
theorem part240to260 : RegionTag forest book 1 flagR c0121 240 20 := ⟨by decide +kernel⟩
theorem part260to280 : RegionTag forest book 1 flagR c0121 260 20 := ⟨by decide +kernel⟩
theorem part240to280 : RegionTag forest book 1 flagR c0121 240 40 := tagJoin part240to260 part260to280
theorem part200to280 : RegionTag forest book 1 flagR c0121 200 80 := tagJoin part200to240 part240to280
theorem part140to280 : RegionTag forest book 1 flagR c0121 140 140 := tagJoin part140to200 part200to280
theorem part0to280 : RegionTag forest book 1 flagR c0121 0 280 := tagJoin part0to140 part140to280

theorem complete : Complete forest book 1 paymentL paymentR flagL flagR c0121 :=
  tagFinish colsCount clean funds okforest part0to280

end EdenSix.Rk01210
#print axioms EdenSix.Rk01210.complete
