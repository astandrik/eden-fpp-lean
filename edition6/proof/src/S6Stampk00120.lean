import S6Tag
import S6Forestk00120
import S6Raw0012

namespace EdenSix.Rk00120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0012.length = 276 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest407 : LeftTag (leftPass book paymentL 0 flagL) branchforest407 := ⟨by decide +kernel⟩
theorem okbranchforest492 : LeftTag (leftPass book paymentL 0 flagL) branchforest492 := ⟨by decide +kernel⟩
theorem okbranchforest493 : LeftTag (leftPass book paymentL 0 flagL) branchforest493 := tagTree (k:=7431) okbranchforest407 okbranchforest492
theorem okbranchforest579 : LeftTag (leftPass book paymentL 0 flagL) branchforest579 := ⟨by decide +kernel⟩
theorem okbranchforest717 : LeftTag (leftPass book paymentL 0 flagL) branchforest717 := ⟨by decide +kernel⟩
theorem okbranchforest718 : LeftTag (leftPass book paymentL 0 flagL) branchforest718 := tagTree (k:=6621) okbranchforest579 okbranchforest717
theorem okbranchforest719 : LeftTag (leftPass book paymentL 0 flagL) branchforest719 := tagTree (k:=9433) okbranchforest493 okbranchforest718
theorem okbranchforest783 : LeftTag (leftPass book paymentL 0 flagL) branchforest783 := ⟨by decide +kernel⟩
theorem okbranchforest820 : LeftTag (leftPass book paymentL 0 flagL) branchforest820 := ⟨by decide +kernel⟩
theorem okbranchforest821 : LeftTag (leftPass book paymentL 0 flagL) branchforest821 := tagTree (k:=2477) okbranchforest783 okbranchforest820
theorem okbranchforest825 : LeftTag (leftPass book paymentL 0 flagL) branchforest825 := ⟨by decide +kernel⟩
theorem okbranchforest826 : LeftTag (leftPass book paymentL 0 flagL) branchforest826 := ⟨by decide +kernel⟩
theorem okbranchforest827 : LeftTag (leftPass book paymentL 0 flagL) branchforest827 := tagTree (k:=2466) okbranchforest825 okbranchforest826
theorem okbranchforest828 : LeftTag (leftPass book paymentL 0 flagL) branchforest828 := tagTree (k:=14633) okbranchforest821 okbranchforest827
theorem okbranchforest829 : LeftTag (leftPass book paymentL 0 flagL) branchforest829 := tagTree (k:=24215) okbranchforest719 okbranchforest828
theorem okforest : LeftTag (leftPass book paymentL 0 flagL) forest := tagShift (k:=39) okbranchforest829
theorem part0to10 : RegionTag forest book 0 flagR c0012 0 10 := ⟨by decide +kernel⟩
theorem part10to20 : RegionTag forest book 0 flagR c0012 10 10 := ⟨by decide +kernel⟩
theorem part20to30 : RegionTag forest book 0 flagR c0012 20 10 := ⟨by decide +kernel⟩
theorem part10to30 : RegionTag forest book 0 flagR c0012 10 20 := tagJoin part10to20 part20to30
theorem part0to30 : RegionTag forest book 0 flagR c0012 0 30 := tagJoin part0to10 part10to30
theorem part30to40 : RegionTag forest book 0 flagR c0012 30 10 := ⟨by decide +kernel⟩
theorem part40to50 : RegionTag forest book 0 flagR c0012 40 10 := ⟨by decide +kernel⟩
theorem part30to50 : RegionTag forest book 0 flagR c0012 30 20 := tagJoin part30to40 part40to50
theorem part50to60 : RegionTag forest book 0 flagR c0012 50 10 := ⟨by decide +kernel⟩
theorem part60to70 : RegionTag forest book 0 flagR c0012 60 10 := ⟨by decide +kernel⟩
theorem part50to70 : RegionTag forest book 0 flagR c0012 50 20 := tagJoin part50to60 part60to70
theorem part30to70 : RegionTag forest book 0 flagR c0012 30 40 := tagJoin part30to50 part50to70
theorem part0to70 : RegionTag forest book 0 flagR c0012 0 70 := tagJoin part0to30 part30to70
theorem part70to80 : RegionTag forest book 0 flagR c0012 70 10 := ⟨by decide +kernel⟩
theorem part80to90 : RegionTag forest book 0 flagR c0012 80 10 := ⟨by decide +kernel⟩
theorem part90to100 : RegionTag forest book 0 flagR c0012 90 10 := ⟨by decide +kernel⟩
theorem part80to100 : RegionTag forest book 0 flagR c0012 80 20 := tagJoin part80to90 part90to100
theorem part70to100 : RegionTag forest book 0 flagR c0012 70 30 := tagJoin part70to80 part80to100
theorem part100to110 : RegionTag forest book 0 flagR c0012 100 10 := ⟨by decide +kernel⟩
theorem part110to120 : RegionTag forest book 0 flagR c0012 110 10 := ⟨by decide +kernel⟩
theorem part100to120 : RegionTag forest book 0 flagR c0012 100 20 := tagJoin part100to110 part110to120
theorem part120to130 : RegionTag forest book 0 flagR c0012 120 10 := ⟨by decide +kernel⟩
theorem part130to140 : RegionTag forest book 0 flagR c0012 130 10 := ⟨by decide +kernel⟩
theorem part120to140 : RegionTag forest book 0 flagR c0012 120 20 := tagJoin part120to130 part130to140
theorem part100to140 : RegionTag forest book 0 flagR c0012 100 40 := tagJoin part100to120 part120to140
theorem part70to140 : RegionTag forest book 0 flagR c0012 70 70 := tagJoin part70to100 part100to140
theorem part0to140 : RegionTag forest book 0 flagR c0012 0 140 := tagJoin part0to70 part70to140
theorem part140to150 : RegionTag forest book 0 flagR c0012 140 10 := ⟨by decide +kernel⟩
theorem part150to160 : RegionTag forest book 0 flagR c0012 150 10 := ⟨by decide +kernel⟩
theorem part160to170 : RegionTag forest book 0 flagR c0012 160 10 := ⟨by decide +kernel⟩
theorem part150to170 : RegionTag forest book 0 flagR c0012 150 20 := tagJoin part150to160 part160to170
theorem part140to170 : RegionTag forest book 0 flagR c0012 140 30 := tagJoin part140to150 part150to170
theorem part170to180 : RegionTag forest book 0 flagR c0012 170 10 := ⟨by decide +kernel⟩
theorem part180to190 : RegionTag forest book 0 flagR c0012 180 10 := ⟨by decide +kernel⟩
theorem part170to190 : RegionTag forest book 0 flagR c0012 170 20 := tagJoin part170to180 part180to190
theorem part190to200 : RegionTag forest book 0 flagR c0012 190 10 := ⟨by decide +kernel⟩
theorem part200to210 : RegionTag forest book 0 flagR c0012 200 10 := ⟨by decide +kernel⟩
theorem part190to210 : RegionTag forest book 0 flagR c0012 190 20 := tagJoin part190to200 part200to210
theorem part170to210 : RegionTag forest book 0 flagR c0012 170 40 := tagJoin part170to190 part190to210
theorem part140to210 : RegionTag forest book 0 flagR c0012 140 70 := tagJoin part140to170 part170to210
theorem part210to220 : RegionTag forest book 0 flagR c0012 210 10 := ⟨by decide +kernel⟩
theorem part220to230 : RegionTag forest book 0 flagR c0012 220 10 := ⟨by decide +kernel⟩
theorem part230to240 : RegionTag forest book 0 flagR c0012 230 10 := ⟨by decide +kernel⟩
theorem part220to240 : RegionTag forest book 0 flagR c0012 220 20 := tagJoin part220to230 part230to240
theorem part210to240 : RegionTag forest book 0 flagR c0012 210 30 := tagJoin part210to220 part220to240
theorem part240to250 : RegionTag forest book 0 flagR c0012 240 10 := ⟨by decide +kernel⟩
theorem part250to260 : RegionTag forest book 0 flagR c0012 250 10 := ⟨by decide +kernel⟩
theorem part240to260 : RegionTag forest book 0 flagR c0012 240 20 := tagJoin part240to250 part250to260
theorem part260to270 : RegionTag forest book 0 flagR c0012 260 10 := ⟨by decide +kernel⟩
theorem part270to276 : RegionTag forest book 0 flagR c0012 270 6 := ⟨by decide +kernel⟩
theorem part260to276 : RegionTag forest book 0 flagR c0012 260 16 := tagJoin part260to270 part270to276
theorem part240to276 : RegionTag forest book 0 flagR c0012 240 36 := tagJoin part240to260 part260to276
theorem part210to276 : RegionTag forest book 0 flagR c0012 210 66 := tagJoin part210to240 part240to276
theorem part140to276 : RegionTag forest book 0 flagR c0012 140 136 := tagJoin part140to210 part210to276
theorem part0to276 : RegionTag forest book 0 flagR c0012 0 276 := tagJoin part0to140 part140to276

theorem complete : Complete forest book 0 paymentL paymentR flagL flagR c0012 :=
  tagFinish colsCount clean funds okforest part0to276

end EdenSix.Rk00120
#print axioms EdenSix.Rk00120.complete
