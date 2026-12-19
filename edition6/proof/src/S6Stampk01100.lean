import S6Tag
import S6Forestk01100
import S6Raw0110

namespace EdenSix.Rk01100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0110.length = 280 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest429 : LeftTag (leftPass book paymentL 1 flagL) branchforest429 := ⟨by decide +kernel⟩
theorem okbranchforest563 : LeftTag (leftPass book paymentL 1 flagL) branchforest563 := ⟨by decide +kernel⟩
theorem okbranchforest564 : LeftTag (leftPass book paymentL 1 flagL) branchforest564 := tagTree (k:=7582) okbranchforest429 okbranchforest563
theorem okbranchforest712 : LeftTag (leftPass book paymentL 1 flagL) branchforest712 := ⟨by decide +kernel⟩
theorem okbranchforest784 : LeftTag (leftPass book paymentL 1 flagL) branchforest784 := ⟨by decide +kernel⟩
theorem okbranchforest785 : LeftTag (leftPass book paymentL 1 flagL) branchforest785 := tagTree (k:=12931) okbranchforest712 okbranchforest784
theorem okbranchforest786 : LeftTag (leftPass book paymentL 1 flagL) branchforest786 := tagTree (k:=9291) okbranchforest564 okbranchforest785
theorem okbranchforest920 : LeftTag (leftPass book paymentL 1 flagL) branchforest920 := ⟨by decide +kernel⟩
theorem okbranchforest961 : LeftTag (leftPass book paymentL 1 flagL) branchforest961 := ⟨by decide +kernel⟩
theorem okbranchforest962 : LeftTag (leftPass book paymentL 1 flagL) branchforest962 := tagTree (k:=2442) okbranchforest920 okbranchforest961
theorem okbranchforest963 : LeftTag (leftPass book paymentL 1 flagL) branchforest963 := ⟨by decide +kernel⟩
theorem okbranchforest964 : LeftTag (leftPass book paymentL 1 flagL) branchforest964 := ⟨by decide +kernel⟩
theorem okbranchforest965 : LeftTag (leftPass book paymentL 1 flagL) branchforest965 := tagTree (k:=1847) okbranchforest963 okbranchforest964
theorem okbranchforest966 : LeftTag (leftPass book paymentL 1 flagL) branchforest966 := tagTree (k:=14762) okbranchforest962 okbranchforest965
theorem okbranchforest967 : LeftTag (leftPass book paymentL 1 flagL) branchforest967 := tagTree (k:=24086) okbranchforest786 okbranchforest966
theorem okforest : LeftTag (leftPass book paymentL 1 flagL) forest := tagShift (k:=39) okbranchforest967
theorem part0to6 : RegionTag forest book 1 flagR c0110 0 6 := ⟨by decide +kernel⟩
theorem part6to12 : RegionTag forest book 1 flagR c0110 6 6 := ⟨by decide +kernel⟩
theorem part0to12 : RegionTag forest book 1 flagR c0110 0 12 := tagJoin part0to6 part6to12
theorem part12to18 : RegionTag forest book 1 flagR c0110 12 6 := ⟨by decide +kernel⟩
theorem part18to24 : RegionTag forest book 1 flagR c0110 18 6 := ⟨by decide +kernel⟩
theorem part24to30 : RegionTag forest book 1 flagR c0110 24 6 := ⟨by decide +kernel⟩
theorem part18to30 : RegionTag forest book 1 flagR c0110 18 12 := tagJoin part18to24 part24to30
theorem part12to30 : RegionTag forest book 1 flagR c0110 12 18 := tagJoin part12to18 part18to30
theorem part0to30 : RegionTag forest book 1 flagR c0110 0 30 := tagJoin part0to12 part12to30
theorem part30to36 : RegionTag forest book 1 flagR c0110 30 6 := ⟨by decide +kernel⟩
theorem part36to42 : RegionTag forest book 1 flagR c0110 36 6 := ⟨by decide +kernel⟩
theorem part42to48 : RegionTag forest book 1 flagR c0110 42 6 := ⟨by decide +kernel⟩
theorem part36to48 : RegionTag forest book 1 flagR c0110 36 12 := tagJoin part36to42 part42to48
theorem part30to48 : RegionTag forest book 1 flagR c0110 30 18 := tagJoin part30to36 part36to48
theorem part48to54 : RegionTag forest book 1 flagR c0110 48 6 := ⟨by decide +kernel⟩
theorem part54to60 : RegionTag forest book 1 flagR c0110 54 6 := ⟨by decide +kernel⟩
theorem part60to66 : RegionTag forest book 1 flagR c0110 60 6 := ⟨by decide +kernel⟩
theorem part54to66 : RegionTag forest book 1 flagR c0110 54 12 := tagJoin part54to60 part60to66
theorem part48to66 : RegionTag forest book 1 flagR c0110 48 18 := tagJoin part48to54 part54to66
theorem part30to66 : RegionTag forest book 1 flagR c0110 30 36 := tagJoin part30to48 part48to66
theorem part0to66 : RegionTag forest book 1 flagR c0110 0 66 := tagJoin part0to30 part30to66
theorem part66to72 : RegionTag forest book 1 flagR c0110 66 6 := ⟨by decide +kernel⟩
theorem part72to78 : RegionTag forest book 1 flagR c0110 72 6 := ⟨by decide +kernel⟩
theorem part78to84 : RegionTag forest book 1 flagR c0110 78 6 := ⟨by decide +kernel⟩
theorem part72to84 : RegionTag forest book 1 flagR c0110 72 12 := tagJoin part72to78 part78to84
theorem part66to84 : RegionTag forest book 1 flagR c0110 66 18 := tagJoin part66to72 part72to84
theorem part84to90 : RegionTag forest book 1 flagR c0110 84 6 := ⟨by decide +kernel⟩
theorem part90to96 : RegionTag forest book 1 flagR c0110 90 6 := ⟨by decide +kernel⟩
theorem part96to102 : RegionTag forest book 1 flagR c0110 96 6 := ⟨by decide +kernel⟩
theorem part90to102 : RegionTag forest book 1 flagR c0110 90 12 := tagJoin part90to96 part96to102
theorem part84to102 : RegionTag forest book 1 flagR c0110 84 18 := tagJoin part84to90 part90to102
theorem part66to102 : RegionTag forest book 1 flagR c0110 66 36 := tagJoin part66to84 part84to102
theorem part102to108 : RegionTag forest book 1 flagR c0110 102 6 := ⟨by decide +kernel⟩
theorem part108to114 : RegionTag forest book 1 flagR c0110 108 6 := ⟨by decide +kernel⟩
theorem part114to120 : RegionTag forest book 1 flagR c0110 114 6 := ⟨by decide +kernel⟩
theorem part108to120 : RegionTag forest book 1 flagR c0110 108 12 := tagJoin part108to114 part114to120
theorem part102to120 : RegionTag forest book 1 flagR c0110 102 18 := tagJoin part102to108 part108to120
theorem part120to126 : RegionTag forest book 1 flagR c0110 120 6 := ⟨by decide +kernel⟩
theorem part126to132 : RegionTag forest book 1 flagR c0110 126 6 := ⟨by decide +kernel⟩
theorem part132to138 : RegionTag forest book 1 flagR c0110 132 6 := ⟨by decide +kernel⟩
theorem part126to138 : RegionTag forest book 1 flagR c0110 126 12 := tagJoin part126to132 part132to138
theorem part120to138 : RegionTag forest book 1 flagR c0110 120 18 := tagJoin part120to126 part126to138
theorem part102to138 : RegionTag forest book 1 flagR c0110 102 36 := tagJoin part102to120 part120to138
theorem part66to138 : RegionTag forest book 1 flagR c0110 66 72 := tagJoin part66to102 part102to138
theorem part0to138 : RegionTag forest book 1 flagR c0110 0 138 := tagJoin part0to66 part66to138
theorem part138to144 : RegionTag forest book 1 flagR c0110 138 6 := ⟨by decide +kernel⟩
theorem part144to150 : RegionTag forest book 1 flagR c0110 144 6 := ⟨by decide +kernel⟩
theorem part150to156 : RegionTag forest book 1 flagR c0110 150 6 := ⟨by decide +kernel⟩
theorem part144to156 : RegionTag forest book 1 flagR c0110 144 12 := tagJoin part144to150 part150to156
theorem part138to156 : RegionTag forest book 1 flagR c0110 138 18 := tagJoin part138to144 part144to156
theorem part156to162 : RegionTag forest book 1 flagR c0110 156 6 := ⟨by decide +kernel⟩
theorem part162to168 : RegionTag forest book 1 flagR c0110 162 6 := ⟨by decide +kernel⟩
theorem part168to174 : RegionTag forest book 1 flagR c0110 168 6 := ⟨by decide +kernel⟩
theorem part162to174 : RegionTag forest book 1 flagR c0110 162 12 := tagJoin part162to168 part168to174
theorem part156to174 : RegionTag forest book 1 flagR c0110 156 18 := tagJoin part156to162 part162to174
theorem part138to174 : RegionTag forest book 1 flagR c0110 138 36 := tagJoin part138to156 part156to174
theorem part174to180 : RegionTag forest book 1 flagR c0110 174 6 := ⟨by decide +kernel⟩
theorem part180to186 : RegionTag forest book 1 flagR c0110 180 6 := ⟨by decide +kernel⟩
theorem part186to192 : RegionTag forest book 1 flagR c0110 186 6 := ⟨by decide +kernel⟩
theorem part180to192 : RegionTag forest book 1 flagR c0110 180 12 := tagJoin part180to186 part186to192
theorem part174to192 : RegionTag forest book 1 flagR c0110 174 18 := tagJoin part174to180 part180to192
theorem part192to198 : RegionTag forest book 1 flagR c0110 192 6 := ⟨by decide +kernel⟩
theorem part198to204 : RegionTag forest book 1 flagR c0110 198 6 := ⟨by decide +kernel⟩
theorem part204to210 : RegionTag forest book 1 flagR c0110 204 6 := ⟨by decide +kernel⟩
theorem part198to210 : RegionTag forest book 1 flagR c0110 198 12 := tagJoin part198to204 part204to210
theorem part192to210 : RegionTag forest book 1 flagR c0110 192 18 := tagJoin part192to198 part198to210
theorem part174to210 : RegionTag forest book 1 flagR c0110 174 36 := tagJoin part174to192 part192to210
theorem part138to210 : RegionTag forest book 1 flagR c0110 138 72 := tagJoin part138to174 part174to210
theorem part210to216 : RegionTag forest book 1 flagR c0110 210 6 := ⟨by decide +kernel⟩
theorem part216to222 : RegionTag forest book 1 flagR c0110 216 6 := ⟨by decide +kernel⟩
theorem part222to228 : RegionTag forest book 1 flagR c0110 222 6 := ⟨by decide +kernel⟩
theorem part216to228 : RegionTag forest book 1 flagR c0110 216 12 := tagJoin part216to222 part222to228
theorem part210to228 : RegionTag forest book 1 flagR c0110 210 18 := tagJoin part210to216 part216to228
theorem part228to234 : RegionTag forest book 1 flagR c0110 228 6 := ⟨by decide +kernel⟩
theorem part234to240 : RegionTag forest book 1 flagR c0110 234 6 := ⟨by decide +kernel⟩
theorem part240to246 : RegionTag forest book 1 flagR c0110 240 6 := ⟨by decide +kernel⟩
theorem part234to246 : RegionTag forest book 1 flagR c0110 234 12 := tagJoin part234to240 part240to246
theorem part228to246 : RegionTag forest book 1 flagR c0110 228 18 := tagJoin part228to234 part234to246
theorem part210to246 : RegionTag forest book 1 flagR c0110 210 36 := tagJoin part210to228 part228to246
theorem part246to252 : RegionTag forest book 1 flagR c0110 246 6 := ⟨by decide +kernel⟩
theorem part252to258 : RegionTag forest book 1 flagR c0110 252 6 := ⟨by decide +kernel⟩
theorem part258to264 : RegionTag forest book 1 flagR c0110 258 6 := ⟨by decide +kernel⟩
theorem part252to264 : RegionTag forest book 1 flagR c0110 252 12 := tagJoin part252to258 part258to264
theorem part246to264 : RegionTag forest book 1 flagR c0110 246 18 := tagJoin part246to252 part252to264
theorem part264to270 : RegionTag forest book 1 flagR c0110 264 6 := ⟨by decide +kernel⟩
theorem part270to276 : RegionTag forest book 1 flagR c0110 270 6 := ⟨by decide +kernel⟩
theorem part276to280 : RegionTag forest book 1 flagR c0110 276 4 := ⟨by decide +kernel⟩
theorem part270to280 : RegionTag forest book 1 flagR c0110 270 10 := tagJoin part270to276 part276to280
theorem part264to280 : RegionTag forest book 1 flagR c0110 264 16 := tagJoin part264to270 part270to280
theorem part246to280 : RegionTag forest book 1 flagR c0110 246 34 := tagJoin part246to264 part264to280
theorem part210to280 : RegionTag forest book 1 flagR c0110 210 70 := tagJoin part210to246 part246to280
theorem part138to280 : RegionTag forest book 1 flagR c0110 138 142 := tagJoin part138to210 part210to280
theorem part0to280 : RegionTag forest book 1 flagR c0110 0 280 := tagJoin part0to138 part138to280

theorem complete : Complete forest book 1 paymentL paymentR flagL flagR c0110 :=
  tagFinish colsCount clean funds okforest part0to280

end EdenSix.Rk01100
#print axioms EdenSix.Rk01100.complete
