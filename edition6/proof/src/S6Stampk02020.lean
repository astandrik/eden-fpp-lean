import S6Tag
import S6Forestk02020
import S6Raw0202

namespace EdenSix.Rk02020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0202.length = 284 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest246 : LeftTag (leftPass book paymentL 2 flagL) branchforest246 := ⟨by decide +kernel⟩
theorem okbranchforest344 : LeftTag (leftPass book paymentL 2 flagL) branchforest344 := ⟨by decide +kernel⟩
theorem okbranchforest345 : LeftTag (leftPass book paymentL 2 flagL) branchforest345 := tagTree (k:=8018) okbranchforest246 okbranchforest344
theorem okbranchforest398 : LeftTag (leftPass book paymentL 2 flagL) branchforest398 := ⟨by decide +kernel⟩
theorem okbranchforest469 : LeftTag (leftPass book paymentL 2 flagL) branchforest469 := ⟨by decide +kernel⟩
theorem okbranchforest470 : LeftTag (leftPass book paymentL 2 flagL) branchforest470 := tagTree (k:=11709) okbranchforest398 okbranchforest469
theorem okbranchforest471 : LeftTag (leftPass book paymentL 2 flagL) branchforest471 := tagTree (k:=10481) okbranchforest345 okbranchforest470
theorem okbranchforest510 : LeftTag (leftPass book paymentL 2 flagL) branchforest510 := ⟨by decide +kernel⟩
theorem okbranchforest526 : LeftTag (leftPass book paymentL 2 flagL) branchforest526 := ⟨by decide +kernel⟩
theorem okbranchforest527 : LeftTag (leftPass book paymentL 2 flagL) branchforest527 := tagTree (k:=3085) okbranchforest510 okbranchforest526
theorem okbranchforest549 : LeftTag (leftPass book paymentL 2 flagL) branchforest549 := ⟨by decide +kernel⟩
theorem okbranchforest551 : LeftTag (leftPass book paymentL 2 flagL) branchforest551 := ⟨by decide +kernel⟩
theorem okbranchforest552 : LeftTag (leftPass book paymentL 2 flagL) branchforest552 := tagTree (k:=2472) okbranchforest549 okbranchforest551
theorem okbranchforest553 : LeftTag (leftPass book paymentL 2 flagL) branchforest553 := tagTree (k:=15091) okbranchforest527 okbranchforest552
theorem okbranchforest554 : LeftTag (leftPass book paymentL 2 flagL) branchforest554 := tagTree (k:=24950) okbranchforest471 okbranchforest553
theorem okforest : LeftTag (leftPass book paymentL 2 flagL) forest := tagShift (k:=77) okbranchforest554
theorem part0to10 : RegionTag forest book 2 flagR c0202 0 10 := ⟨by decide +kernel⟩
theorem part10to20 : RegionTag forest book 2 flagR c0202 10 10 := ⟨by decide +kernel⟩
theorem part20to30 : RegionTag forest book 2 flagR c0202 20 10 := ⟨by decide +kernel⟩
theorem part10to30 : RegionTag forest book 2 flagR c0202 10 20 := tagJoin part10to20 part20to30
theorem part0to30 : RegionTag forest book 2 flagR c0202 0 30 := tagJoin part0to10 part10to30
theorem part30to40 : RegionTag forest book 2 flagR c0202 30 10 := ⟨by decide +kernel⟩
theorem part40to50 : RegionTag forest book 2 flagR c0202 40 10 := ⟨by decide +kernel⟩
theorem part30to50 : RegionTag forest book 2 flagR c0202 30 20 := tagJoin part30to40 part40to50
theorem part50to60 : RegionTag forest book 2 flagR c0202 50 10 := ⟨by decide +kernel⟩
theorem part60to70 : RegionTag forest book 2 flagR c0202 60 10 := ⟨by decide +kernel⟩
theorem part50to70 : RegionTag forest book 2 flagR c0202 50 20 := tagJoin part50to60 part60to70
theorem part30to70 : RegionTag forest book 2 flagR c0202 30 40 := tagJoin part30to50 part50to70
theorem part0to70 : RegionTag forest book 2 flagR c0202 0 70 := tagJoin part0to30 part30to70
theorem part70to80 : RegionTag forest book 2 flagR c0202 70 10 := ⟨by decide +kernel⟩
theorem part80to90 : RegionTag forest book 2 flagR c0202 80 10 := ⟨by decide +kernel⟩
theorem part90to100 : RegionTag forest book 2 flagR c0202 90 10 := ⟨by decide +kernel⟩
theorem part80to100 : RegionTag forest book 2 flagR c0202 80 20 := tagJoin part80to90 part90to100
theorem part70to100 : RegionTag forest book 2 flagR c0202 70 30 := tagJoin part70to80 part80to100
theorem part100to110 : RegionTag forest book 2 flagR c0202 100 10 := ⟨by decide +kernel⟩
theorem part110to120 : RegionTag forest book 2 flagR c0202 110 10 := ⟨by decide +kernel⟩
theorem part100to120 : RegionTag forest book 2 flagR c0202 100 20 := tagJoin part100to110 part110to120
theorem part120to130 : RegionTag forest book 2 flagR c0202 120 10 := ⟨by decide +kernel⟩
theorem part130to140 : RegionTag forest book 2 flagR c0202 130 10 := ⟨by decide +kernel⟩
theorem part120to140 : RegionTag forest book 2 flagR c0202 120 20 := tagJoin part120to130 part130to140
theorem part100to140 : RegionTag forest book 2 flagR c0202 100 40 := tagJoin part100to120 part120to140
theorem part70to140 : RegionTag forest book 2 flagR c0202 70 70 := tagJoin part70to100 part100to140
theorem part0to140 : RegionTag forest book 2 flagR c0202 0 140 := tagJoin part0to70 part70to140
theorem part140to150 : RegionTag forest book 2 flagR c0202 140 10 := ⟨by decide +kernel⟩
theorem part150to160 : RegionTag forest book 2 flagR c0202 150 10 := ⟨by decide +kernel⟩
theorem part160to170 : RegionTag forest book 2 flagR c0202 160 10 := ⟨by decide +kernel⟩
theorem part150to170 : RegionTag forest book 2 flagR c0202 150 20 := tagJoin part150to160 part160to170
theorem part140to170 : RegionTag forest book 2 flagR c0202 140 30 := tagJoin part140to150 part150to170
theorem part170to180 : RegionTag forest book 2 flagR c0202 170 10 := ⟨by decide +kernel⟩
theorem part180to190 : RegionTag forest book 2 flagR c0202 180 10 := ⟨by decide +kernel⟩
theorem part170to190 : RegionTag forest book 2 flagR c0202 170 20 := tagJoin part170to180 part180to190
theorem part190to200 : RegionTag forest book 2 flagR c0202 190 10 := ⟨by decide +kernel⟩
theorem part200to210 : RegionTag forest book 2 flagR c0202 200 10 := ⟨by decide +kernel⟩
theorem part190to210 : RegionTag forest book 2 flagR c0202 190 20 := tagJoin part190to200 part200to210
theorem part170to210 : RegionTag forest book 2 flagR c0202 170 40 := tagJoin part170to190 part190to210
theorem part140to210 : RegionTag forest book 2 flagR c0202 140 70 := tagJoin part140to170 part170to210
theorem part210to220 : RegionTag forest book 2 flagR c0202 210 10 := ⟨by decide +kernel⟩
theorem part220to230 : RegionTag forest book 2 flagR c0202 220 10 := ⟨by decide +kernel⟩
theorem part210to230 : RegionTag forest book 2 flagR c0202 210 20 := tagJoin part210to220 part220to230
theorem part230to240 : RegionTag forest book 2 flagR c0202 230 10 := ⟨by decide +kernel⟩
theorem part240to250 : RegionTag forest book 2 flagR c0202 240 10 := ⟨by decide +kernel⟩
theorem part230to250 : RegionTag forest book 2 flagR c0202 230 20 := tagJoin part230to240 part240to250
theorem part210to250 : RegionTag forest book 2 flagR c0202 210 40 := tagJoin part210to230 part230to250
theorem part250to260 : RegionTag forest book 2 flagR c0202 250 10 := ⟨by decide +kernel⟩
theorem part260to270 : RegionTag forest book 2 flagR c0202 260 10 := ⟨by decide +kernel⟩
theorem part250to270 : RegionTag forest book 2 flagR c0202 250 20 := tagJoin part250to260 part260to270
theorem part270to280 : RegionTag forest book 2 flagR c0202 270 10 := ⟨by decide +kernel⟩
theorem part280to284 : RegionTag forest book 2 flagR c0202 280 4 := ⟨by decide +kernel⟩
theorem part270to284 : RegionTag forest book 2 flagR c0202 270 14 := tagJoin part270to280 part280to284
theorem part250to284 : RegionTag forest book 2 flagR c0202 250 34 := tagJoin part250to270 part270to284
theorem part210to284 : RegionTag forest book 2 flagR c0202 210 74 := tagJoin part210to250 part250to284
theorem part140to284 : RegionTag forest book 2 flagR c0202 140 144 := tagJoin part140to210 part210to284
theorem part0to284 : RegionTag forest book 2 flagR c0202 0 284 := tagJoin part0to140 part140to284

theorem complete : Complete forest book 2 paymentL paymentR flagL flagR c0202 :=
  tagFinish colsCount clean funds okforest part0to284

end EdenSix.Rk02020
#print axioms EdenSix.Rk02020.complete
