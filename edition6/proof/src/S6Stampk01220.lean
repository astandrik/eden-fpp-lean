import S6Tag
import S6Forestk01220
import S6Raw0122

namespace EdenSix.Rk01220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0122.length = 280 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest331 : LeftTag (leftPass book paymentL 1 flagL) branchforest331 := ⟨by decide +kernel⟩
theorem okbranchforest490 : LeftTag (leftPass book paymentL 1 flagL) branchforest490 := ⟨by decide +kernel⟩
theorem okbranchforest491 : LeftTag (leftPass book paymentL 1 flagL) branchforest491 := tagTree (k:=9863) okbranchforest331 okbranchforest490
theorem okbranchforest542 : LeftTag (leftPass book paymentL 1 flagL) branchforest542 := ⟨by decide +kernel⟩
theorem okbranchforest548 : LeftTag (leftPass book paymentL 1 flagL) branchforest548 := ⟨by decide +kernel⟩
theorem okbranchforest549 : LeftTag (leftPass book paymentL 1 flagL) branchforest549 := tagTree (k:=14774) okbranchforest542 okbranchforest548
theorem okbranchforest550 : LeftTag (leftPass book paymentL 1 flagL) branchforest550 := tagTree (k:=24653) okbranchforest491 okbranchforest549
theorem okforest : LeftTag (leftPass book paymentL 1 flagL) forest := tagShift (k:=77) okbranchforest550
theorem part0to20 : RegionTag forest book 1 flagR c0122 0 20 := ⟨by decide +kernel⟩
theorem part20to40 : RegionTag forest book 1 flagR c0122 20 20 := ⟨by decide +kernel⟩
theorem part40to60 : RegionTag forest book 1 flagR c0122 40 20 := ⟨by decide +kernel⟩
theorem part20to60 : RegionTag forest book 1 flagR c0122 20 40 := tagJoin part20to40 part40to60
theorem part0to60 : RegionTag forest book 1 flagR c0122 0 60 := tagJoin part0to20 part20to60
theorem part60to80 : RegionTag forest book 1 flagR c0122 60 20 := ⟨by decide +kernel⟩
theorem part80to100 : RegionTag forest book 1 flagR c0122 80 20 := ⟨by decide +kernel⟩
theorem part60to100 : RegionTag forest book 1 flagR c0122 60 40 := tagJoin part60to80 part80to100
theorem part100to120 : RegionTag forest book 1 flagR c0122 100 20 := ⟨by decide +kernel⟩
theorem part120to140 : RegionTag forest book 1 flagR c0122 120 20 := ⟨by decide +kernel⟩
theorem part100to140 : RegionTag forest book 1 flagR c0122 100 40 := tagJoin part100to120 part120to140
theorem part60to140 : RegionTag forest book 1 flagR c0122 60 80 := tagJoin part60to100 part100to140
theorem part0to140 : RegionTag forest book 1 flagR c0122 0 140 := tagJoin part0to60 part60to140
theorem part140to160 : RegionTag forest book 1 flagR c0122 140 20 := ⟨by decide +kernel⟩
theorem part160to180 : RegionTag forest book 1 flagR c0122 160 20 := ⟨by decide +kernel⟩
theorem part180to200 : RegionTag forest book 1 flagR c0122 180 20 := ⟨by decide +kernel⟩
theorem part160to200 : RegionTag forest book 1 flagR c0122 160 40 := tagJoin part160to180 part180to200
theorem part140to200 : RegionTag forest book 1 flagR c0122 140 60 := tagJoin part140to160 part160to200
theorem part200to220 : RegionTag forest book 1 flagR c0122 200 20 := ⟨by decide +kernel⟩
theorem part220to240 : RegionTag forest book 1 flagR c0122 220 20 := ⟨by decide +kernel⟩
theorem part200to240 : RegionTag forest book 1 flagR c0122 200 40 := tagJoin part200to220 part220to240
theorem part240to260 : RegionTag forest book 1 flagR c0122 240 20 := ⟨by decide +kernel⟩
theorem part260to280 : RegionTag forest book 1 flagR c0122 260 20 := ⟨by decide +kernel⟩
theorem part240to280 : RegionTag forest book 1 flagR c0122 240 40 := tagJoin part240to260 part260to280
theorem part200to280 : RegionTag forest book 1 flagR c0122 200 80 := tagJoin part200to240 part240to280
theorem part140to280 : RegionTag forest book 1 flagR c0122 140 140 := tagJoin part140to200 part200to280
theorem part0to280 : RegionTag forest book 1 flagR c0122 0 280 := tagJoin part0to140 part140to280

theorem complete : Complete forest book 1 paymentL paymentR flagL flagR c0122 :=
  tagFinish colsCount clean funds okforest part0to280

end EdenSix.Rk01220
#print axioms EdenSix.Rk01220.complete
