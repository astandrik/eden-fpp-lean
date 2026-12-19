import S6Tag
import S6Forestk03100
import S6Raw0310

namespace EdenSix.Rk03100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0310.length = 288 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest629 : LeftTag (leftPass book paymentL 3 flagL) branchforest629 := ⟨by decide +kernel⟩
theorem okbranchforest723 : LeftTag (leftPass book paymentL 3 flagL) branchforest723 := ⟨by decide +kernel⟩
theorem okbranchforest724 : LeftTag (leftPass book paymentL 3 flagL) branchforest724 := tagTree (k:=7612) okbranchforest629 okbranchforest723
theorem okbranchforest805 : LeftTag (leftPass book paymentL 3 flagL) branchforest805 := ⟨by decide +kernel⟩
theorem okbranchforest910 : LeftTag (leftPass book paymentL 3 flagL) branchforest910 := ⟨by decide +kernel⟩
theorem okbranchforest911 : LeftTag (leftPass book paymentL 3 flagL) branchforest911 := tagTree (k:=12936) okbranchforest805 okbranchforest910
theorem okbranchforest912 : LeftTag (leftPass book paymentL 3 flagL) branchforest912 := tagTree (k:=9283) okbranchforest724 okbranchforest911
theorem okbranchforest962 : LeftTag (leftPass book paymentL 3 flagL) branchforest962 := ⟨by decide +kernel⟩
theorem okbranchforest977 : LeftTag (leftPass book paymentL 3 flagL) branchforest977 := ⟨by decide +kernel⟩
theorem okbranchforest978 : LeftTag (leftPass book paymentL 3 flagL) branchforest978 := tagTree (k:=1842) okbranchforest962 okbranchforest977
theorem okbranchforest979 : LeftTag (leftPass book paymentL 3 flagL) branchforest979 := ⟨by decide +kernel⟩
theorem okbranchforest980 : LeftTag (leftPass book paymentL 3 flagL) branchforest980 := ⟨by decide +kernel⟩
theorem okbranchforest981 : LeftTag (leftPass book paymentL 3 flagL) branchforest981 := tagTree (k:=1388) okbranchforest979 okbranchforest980
theorem okbranchforest982 : LeftTag (leftPass book paymentL 3 flagL) branchforest982 := tagTree (k:=15388) okbranchforest978 okbranchforest981
theorem okbranchforest983 : LeftTag (leftPass book paymentL 3 flagL) branchforest983 := tagTree (k:=24073) okbranchforest912 okbranchforest982
theorem okforest : LeftTag (leftPass book paymentL 3 flagL) forest := tagShift (k:=39) okbranchforest983
theorem part0to10 : RegionTag forest book 3 flagR c0310 0 10 := ⟨by decide +kernel⟩
theorem part10to20 : RegionTag forest book 3 flagR c0310 10 10 := ⟨by decide +kernel⟩
theorem part20to30 : RegionTag forest book 3 flagR c0310 20 10 := ⟨by decide +kernel⟩
theorem part10to30 : RegionTag forest book 3 flagR c0310 10 20 := tagJoin part10to20 part20to30
theorem part0to30 : RegionTag forest book 3 flagR c0310 0 30 := tagJoin part0to10 part10to30
theorem part30to40 : RegionTag forest book 3 flagR c0310 30 10 := ⟨by decide +kernel⟩
theorem part40to50 : RegionTag forest book 3 flagR c0310 40 10 := ⟨by decide +kernel⟩
theorem part30to50 : RegionTag forest book 3 flagR c0310 30 20 := tagJoin part30to40 part40to50
theorem part50to60 : RegionTag forest book 3 flagR c0310 50 10 := ⟨by decide +kernel⟩
theorem part60to70 : RegionTag forest book 3 flagR c0310 60 10 := ⟨by decide +kernel⟩
theorem part50to70 : RegionTag forest book 3 flagR c0310 50 20 := tagJoin part50to60 part60to70
theorem part30to70 : RegionTag forest book 3 flagR c0310 30 40 := tagJoin part30to50 part50to70
theorem part0to70 : RegionTag forest book 3 flagR c0310 0 70 := tagJoin part0to30 part30to70
theorem part70to80 : RegionTag forest book 3 flagR c0310 70 10 := ⟨by decide +kernel⟩
theorem part80to90 : RegionTag forest book 3 flagR c0310 80 10 := ⟨by decide +kernel⟩
theorem part90to100 : RegionTag forest book 3 flagR c0310 90 10 := ⟨by decide +kernel⟩
theorem part80to100 : RegionTag forest book 3 flagR c0310 80 20 := tagJoin part80to90 part90to100
theorem part70to100 : RegionTag forest book 3 flagR c0310 70 30 := tagJoin part70to80 part80to100
theorem part100to110 : RegionTag forest book 3 flagR c0310 100 10 := ⟨by decide +kernel⟩
theorem part110to120 : RegionTag forest book 3 flagR c0310 110 10 := ⟨by decide +kernel⟩
theorem part100to120 : RegionTag forest book 3 flagR c0310 100 20 := tagJoin part100to110 part110to120
theorem part120to130 : RegionTag forest book 3 flagR c0310 120 10 := ⟨by decide +kernel⟩
theorem part130to140 : RegionTag forest book 3 flagR c0310 130 10 := ⟨by decide +kernel⟩
theorem part120to140 : RegionTag forest book 3 flagR c0310 120 20 := tagJoin part120to130 part130to140
theorem part100to140 : RegionTag forest book 3 flagR c0310 100 40 := tagJoin part100to120 part120to140
theorem part70to140 : RegionTag forest book 3 flagR c0310 70 70 := tagJoin part70to100 part100to140
theorem part0to140 : RegionTag forest book 3 flagR c0310 0 140 := tagJoin part0to70 part70to140
theorem part140to150 : RegionTag forest book 3 flagR c0310 140 10 := ⟨by decide +kernel⟩
theorem part150to160 : RegionTag forest book 3 flagR c0310 150 10 := ⟨by decide +kernel⟩
theorem part160to170 : RegionTag forest book 3 flagR c0310 160 10 := ⟨by decide +kernel⟩
theorem part150to170 : RegionTag forest book 3 flagR c0310 150 20 := tagJoin part150to160 part160to170
theorem part140to170 : RegionTag forest book 3 flagR c0310 140 30 := tagJoin part140to150 part150to170
theorem part170to180 : RegionTag forest book 3 flagR c0310 170 10 := ⟨by decide +kernel⟩
theorem part180to190 : RegionTag forest book 3 flagR c0310 180 10 := ⟨by decide +kernel⟩
theorem part170to190 : RegionTag forest book 3 flagR c0310 170 20 := tagJoin part170to180 part180to190
theorem part190to200 : RegionTag forest book 3 flagR c0310 190 10 := ⟨by decide +kernel⟩
theorem part200to210 : RegionTag forest book 3 flagR c0310 200 10 := ⟨by decide +kernel⟩
theorem part190to210 : RegionTag forest book 3 flagR c0310 190 20 := tagJoin part190to200 part200to210
theorem part170to210 : RegionTag forest book 3 flagR c0310 170 40 := tagJoin part170to190 part190to210
theorem part140to210 : RegionTag forest book 3 flagR c0310 140 70 := tagJoin part140to170 part170to210
theorem part210to220 : RegionTag forest book 3 flagR c0310 210 10 := ⟨by decide +kernel⟩
theorem part220to230 : RegionTag forest book 3 flagR c0310 220 10 := ⟨by decide +kernel⟩
theorem part210to230 : RegionTag forest book 3 flagR c0310 210 20 := tagJoin part210to220 part220to230
theorem part230to240 : RegionTag forest book 3 flagR c0310 230 10 := ⟨by decide +kernel⟩
theorem part240to250 : RegionTag forest book 3 flagR c0310 240 10 := ⟨by decide +kernel⟩
theorem part230to250 : RegionTag forest book 3 flagR c0310 230 20 := tagJoin part230to240 part240to250
theorem part210to250 : RegionTag forest book 3 flagR c0310 210 40 := tagJoin part210to230 part230to250
theorem part250to260 : RegionTag forest book 3 flagR c0310 250 10 := ⟨by decide +kernel⟩
theorem part260to270 : RegionTag forest book 3 flagR c0310 260 10 := ⟨by decide +kernel⟩
theorem part250to270 : RegionTag forest book 3 flagR c0310 250 20 := tagJoin part250to260 part260to270
theorem part270to280 : RegionTag forest book 3 flagR c0310 270 10 := ⟨by decide +kernel⟩
theorem part280to288 : RegionTag forest book 3 flagR c0310 280 8 := ⟨by decide +kernel⟩
theorem part270to288 : RegionTag forest book 3 flagR c0310 270 18 := tagJoin part270to280 part280to288
theorem part250to288 : RegionTag forest book 3 flagR c0310 250 38 := tagJoin part250to270 part270to288
theorem part210to288 : RegionTag forest book 3 flagR c0310 210 78 := tagJoin part210to250 part250to288
theorem part140to288 : RegionTag forest book 3 flagR c0310 140 148 := tagJoin part140to210 part210to288
theorem part0to288 : RegionTag forest book 3 flagR c0310 0 288 := tagJoin part0to140 part140to288

theorem complete : Complete forest book 3 paymentL paymentR flagL flagR c0310 :=
  tagFinish colsCount clean funds okforest part0to288

end EdenSix.Rk03100
#print axioms EdenSix.Rk03100.complete
