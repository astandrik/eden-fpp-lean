import S6Tag
import S6Forestk04000
import S6Raw0400

namespace EdenSix.Rk04000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0400.length = 292 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest803 : LeftTag (leftPass book paymentL 4 flagL) branchforest803 := ⟨by decide +kernel⟩
theorem okbranchforest921 : LeftTag (leftPass book paymentL 4 flagL) branchforest921 := ⟨by decide +kernel⟩
theorem okbranchforest922 : LeftTag (leftPass book paymentL 4 flagL) branchforest922 := tagTree (k:=7438) okbranchforest803 okbranchforest921
theorem okbranchforest973 : LeftTag (leftPass book paymentL 4 flagL) branchforest973 := ⟨by decide +kernel⟩
theorem okbranchforest1122 : LeftTag (leftPass book paymentL 4 flagL) branchforest1122 := ⟨by decide +kernel⟩
theorem okbranchforest1123 : LeftTag (leftPass book paymentL 4 flagL) branchforest1123 := tagTree (k:=12936) okbranchforest973 okbranchforest1122
theorem okbranchforest1124 : LeftTag (leftPass book paymentL 4 flagL) branchforest1124 := tagTree (k:=9280) okbranchforest922 okbranchforest1123
theorem okbranchforest1151 : LeftTag (leftPass book paymentL 4 flagL) branchforest1151 := ⟨by decide +kernel⟩
theorem okbranchforest1160 : LeftTag (leftPass book paymentL 4 flagL) branchforest1160 := ⟨by decide +kernel⟩
theorem okbranchforest1161 : LeftTag (leftPass book paymentL 4 flagL) branchforest1161 := tagTree (k:=2149) okbranchforest1151 okbranchforest1160
theorem okbranchforest1162 : LeftTag (leftPass book paymentL 4 flagL) branchforest1162 := ⟨by decide +kernel⟩
theorem okbranchforest1163 : LeftTag (leftPass book paymentL 4 flagL) branchforest1163 := ⟨by decide +kernel⟩
theorem okbranchforest1164 : LeftTag (leftPass book paymentL 4 flagL) branchforest1164 := tagTree (k:=1846) okbranchforest1162 okbranchforest1163
theorem okbranchforest1165 : LeftTag (leftPass book paymentL 4 flagL) branchforest1165 := tagTree (k:=14781) okbranchforest1161 okbranchforest1164
theorem okbranchforest1166 : LeftTag (leftPass book paymentL 4 flagL) branchforest1166 := tagTree (k:=24068) okbranchforest1124 okbranchforest1165
theorem okforest : LeftTag (leftPass book paymentL 4 flagL) forest := tagShift (k:=39) okbranchforest1166
theorem part0to10 : RegionTag forest book 4 flagR c0400 0 10 := ⟨by decide +kernel⟩
theorem part10to20 : RegionTag forest book 4 flagR c0400 10 10 := ⟨by decide +kernel⟩
theorem part20to30 : RegionTag forest book 4 flagR c0400 20 10 := ⟨by decide +kernel⟩
theorem part10to30 : RegionTag forest book 4 flagR c0400 10 20 := tagJoin part10to20 part20to30
theorem part0to30 : RegionTag forest book 4 flagR c0400 0 30 := tagJoin part0to10 part10to30
theorem part30to40 : RegionTag forest book 4 flagR c0400 30 10 := ⟨by decide +kernel⟩
theorem part40to50 : RegionTag forest book 4 flagR c0400 40 10 := ⟨by decide +kernel⟩
theorem part30to50 : RegionTag forest book 4 flagR c0400 30 20 := tagJoin part30to40 part40to50
theorem part50to60 : RegionTag forest book 4 flagR c0400 50 10 := ⟨by decide +kernel⟩
theorem part60to70 : RegionTag forest book 4 flagR c0400 60 10 := ⟨by decide +kernel⟩
theorem part50to70 : RegionTag forest book 4 flagR c0400 50 20 := tagJoin part50to60 part60to70
theorem part30to70 : RegionTag forest book 4 flagR c0400 30 40 := tagJoin part30to50 part50to70
theorem part0to70 : RegionTag forest book 4 flagR c0400 0 70 := tagJoin part0to30 part30to70
theorem part70to80 : RegionTag forest book 4 flagR c0400 70 10 := ⟨by decide +kernel⟩
theorem part80to90 : RegionTag forest book 4 flagR c0400 80 10 := ⟨by decide +kernel⟩
theorem part70to90 : RegionTag forest book 4 flagR c0400 70 20 := tagJoin part70to80 part80to90
theorem part90to100 : RegionTag forest book 4 flagR c0400 90 10 := ⟨by decide +kernel⟩
theorem part100to110 : RegionTag forest book 4 flagR c0400 100 10 := ⟨by decide +kernel⟩
theorem part90to110 : RegionTag forest book 4 flagR c0400 90 20 := tagJoin part90to100 part100to110
theorem part70to110 : RegionTag forest book 4 flagR c0400 70 40 := tagJoin part70to90 part90to110
theorem part110to120 : RegionTag forest book 4 flagR c0400 110 10 := ⟨by decide +kernel⟩
theorem part120to130 : RegionTag forest book 4 flagR c0400 120 10 := ⟨by decide +kernel⟩
theorem part110to130 : RegionTag forest book 4 flagR c0400 110 20 := tagJoin part110to120 part120to130
theorem part130to140 : RegionTag forest book 4 flagR c0400 130 10 := ⟨by decide +kernel⟩
theorem part140to150 : RegionTag forest book 4 flagR c0400 140 10 := ⟨by decide +kernel⟩
theorem part130to150 : RegionTag forest book 4 flagR c0400 130 20 := tagJoin part130to140 part140to150
theorem part110to150 : RegionTag forest book 4 flagR c0400 110 40 := tagJoin part110to130 part130to150
theorem part70to150 : RegionTag forest book 4 flagR c0400 70 80 := tagJoin part70to110 part110to150
theorem part0to150 : RegionTag forest book 4 flagR c0400 0 150 := tagJoin part0to70 part70to150
theorem part150to160 : RegionTag forest book 4 flagR c0400 150 10 := ⟨by decide +kernel⟩
theorem part160to170 : RegionTag forest book 4 flagR c0400 160 10 := ⟨by decide +kernel⟩
theorem part170to180 : RegionTag forest book 4 flagR c0400 170 10 := ⟨by decide +kernel⟩
theorem part160to180 : RegionTag forest book 4 flagR c0400 160 20 := tagJoin part160to170 part170to180
theorem part150to180 : RegionTag forest book 4 flagR c0400 150 30 := tagJoin part150to160 part160to180
theorem part180to190 : RegionTag forest book 4 flagR c0400 180 10 := ⟨by decide +kernel⟩
theorem part190to200 : RegionTag forest book 4 flagR c0400 190 10 := ⟨by decide +kernel⟩
theorem part180to200 : RegionTag forest book 4 flagR c0400 180 20 := tagJoin part180to190 part190to200
theorem part200to210 : RegionTag forest book 4 flagR c0400 200 10 := ⟨by decide +kernel⟩
theorem part210to220 : RegionTag forest book 4 flagR c0400 210 10 := ⟨by decide +kernel⟩
theorem part200to220 : RegionTag forest book 4 flagR c0400 200 20 := tagJoin part200to210 part210to220
theorem part180to220 : RegionTag forest book 4 flagR c0400 180 40 := tagJoin part180to200 part200to220
theorem part150to220 : RegionTag forest book 4 flagR c0400 150 70 := tagJoin part150to180 part180to220
theorem part220to230 : RegionTag forest book 4 flagR c0400 220 10 := ⟨by decide +kernel⟩
theorem part230to240 : RegionTag forest book 4 flagR c0400 230 10 := ⟨by decide +kernel⟩
theorem part220to240 : RegionTag forest book 4 flagR c0400 220 20 := tagJoin part220to230 part230to240
theorem part240to250 : RegionTag forest book 4 flagR c0400 240 10 := ⟨by decide +kernel⟩
theorem part250to260 : RegionTag forest book 4 flagR c0400 250 10 := ⟨by decide +kernel⟩
theorem part240to260 : RegionTag forest book 4 flagR c0400 240 20 := tagJoin part240to250 part250to260
theorem part220to260 : RegionTag forest book 4 flagR c0400 220 40 := tagJoin part220to240 part240to260
theorem part260to270 : RegionTag forest book 4 flagR c0400 260 10 := ⟨by decide +kernel⟩
theorem part270to280 : RegionTag forest book 4 flagR c0400 270 10 := ⟨by decide +kernel⟩
theorem part260to280 : RegionTag forest book 4 flagR c0400 260 20 := tagJoin part260to270 part270to280
theorem part280to290 : RegionTag forest book 4 flagR c0400 280 10 := ⟨by decide +kernel⟩
theorem part290to292 : RegionTag forest book 4 flagR c0400 290 2 := ⟨by decide +kernel⟩
theorem part280to292 : RegionTag forest book 4 flagR c0400 280 12 := tagJoin part280to290 part290to292
theorem part260to292 : RegionTag forest book 4 flagR c0400 260 32 := tagJoin part260to280 part280to292
theorem part220to292 : RegionTag forest book 4 flagR c0400 220 72 := tagJoin part220to260 part260to292
theorem part150to292 : RegionTag forest book 4 flagR c0400 150 142 := tagJoin part150to220 part220to292
theorem part0to292 : RegionTag forest book 4 flagR c0400 0 292 := tagJoin part0to150 part150to292

theorem complete : Complete forest book 4 paymentL paymentR flagL flagR c0400 :=
  tagFinish colsCount clean funds okforest part0to292

end EdenSix.Rk04000
#print axioms EdenSix.Rk04000.complete
