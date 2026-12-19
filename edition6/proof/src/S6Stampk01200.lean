import S6Tag
import S6Forestk01200
import S6Raw0120

namespace EdenSix.Rk01200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0120.length = 280 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest387 : LeftTag (leftPass book paymentL 1 flagL) branchforest387 := ⟨by decide +kernel⟩
theorem okbranchforest524 : LeftTag (leftPass book paymentL 1 flagL) branchforest524 := ⟨by decide +kernel⟩
theorem okbranchforest525 : LeftTag (leftPass book paymentL 1 flagL) branchforest525 := tagTree (k:=7274) okbranchforest387 okbranchforest524
theorem okbranchforest635 : LeftTag (leftPass book paymentL 1 flagL) branchforest635 := ⟨by decide +kernel⟩
theorem okbranchforest697 : LeftTag (leftPass book paymentL 1 flagL) branchforest697 := ⟨by decide +kernel⟩
theorem okbranchforest698 : LeftTag (leftPass book paymentL 1 flagL) branchforest698 := tagTree (k:=12932) okbranchforest635 okbranchforest697
theorem okbranchforest699 : LeftTag (leftPass book paymentL 1 flagL) branchforest699 := tagTree (k:=9280) okbranchforest525 okbranchforest698
theorem okbranchforest821 : LeftTag (leftPass book paymentL 1 flagL) branchforest821 := ⟨by decide +kernel⟩
theorem okbranchforest858 : LeftTag (leftPass book paymentL 1 flagL) branchforest858 := ⟨by decide +kernel⟩
theorem okbranchforest859 : LeftTag (leftPass book paymentL 1 flagL) branchforest859 := tagTree (k:=2134) okbranchforest821 okbranchforest858
theorem okbranchforest860 : LeftTag (leftPass book paymentL 1 flagL) branchforest860 := ⟨by decide +kernel⟩
theorem okbranchforest879 : LeftTag (leftPass book paymentL 1 flagL) branchforest879 := ⟨by decide +kernel⟩
theorem okbranchforest880 : LeftTag (leftPass book paymentL 1 flagL) branchforest880 := tagTree (k:=1857) okbranchforest860 okbranchforest879
theorem okbranchforest881 : LeftTag (leftPass book paymentL 1 flagL) branchforest881 := tagTree (k:=14761) okbranchforest859 okbranchforest880
theorem okbranchforest882 : LeftTag (leftPass book paymentL 1 flagL) branchforest882 := tagTree (k:=24086) okbranchforest699 okbranchforest881
theorem okforest : LeftTag (leftPass book paymentL 1 flagL) forest := tagShift (k:=39) okbranchforest882
theorem part0to6 : RegionTag forest book 1 flagR c0120 0 6 := ⟨by decide +kernel⟩
theorem part6to12 : RegionTag forest book 1 flagR c0120 6 6 := ⟨by decide +kernel⟩
theorem part0to12 : RegionTag forest book 1 flagR c0120 0 12 := tagJoin part0to6 part6to12
theorem part12to18 : RegionTag forest book 1 flagR c0120 12 6 := ⟨by decide +kernel⟩
theorem part18to24 : RegionTag forest book 1 flagR c0120 18 6 := ⟨by decide +kernel⟩
theorem part24to30 : RegionTag forest book 1 flagR c0120 24 6 := ⟨by decide +kernel⟩
theorem part18to30 : RegionTag forest book 1 flagR c0120 18 12 := tagJoin part18to24 part24to30
theorem part12to30 : RegionTag forest book 1 flagR c0120 12 18 := tagJoin part12to18 part18to30
theorem part0to30 : RegionTag forest book 1 flagR c0120 0 30 := tagJoin part0to12 part12to30
theorem part30to36 : RegionTag forest book 1 flagR c0120 30 6 := ⟨by decide +kernel⟩
theorem part36to42 : RegionTag forest book 1 flagR c0120 36 6 := ⟨by decide +kernel⟩
theorem part42to48 : RegionTag forest book 1 flagR c0120 42 6 := ⟨by decide +kernel⟩
theorem part36to48 : RegionTag forest book 1 flagR c0120 36 12 := tagJoin part36to42 part42to48
theorem part30to48 : RegionTag forest book 1 flagR c0120 30 18 := tagJoin part30to36 part36to48
theorem part48to54 : RegionTag forest book 1 flagR c0120 48 6 := ⟨by decide +kernel⟩
theorem part54to60 : RegionTag forest book 1 flagR c0120 54 6 := ⟨by decide +kernel⟩
theorem part60to66 : RegionTag forest book 1 flagR c0120 60 6 := ⟨by decide +kernel⟩
theorem part54to66 : RegionTag forest book 1 flagR c0120 54 12 := tagJoin part54to60 part60to66
theorem part48to66 : RegionTag forest book 1 flagR c0120 48 18 := tagJoin part48to54 part54to66
theorem part30to66 : RegionTag forest book 1 flagR c0120 30 36 := tagJoin part30to48 part48to66
theorem part0to66 : RegionTag forest book 1 flagR c0120 0 66 := tagJoin part0to30 part30to66
theorem part66to72 : RegionTag forest book 1 flagR c0120 66 6 := ⟨by decide +kernel⟩
theorem part72to78 : RegionTag forest book 1 flagR c0120 72 6 := ⟨by decide +kernel⟩
theorem part78to84 : RegionTag forest book 1 flagR c0120 78 6 := ⟨by decide +kernel⟩
theorem part72to84 : RegionTag forest book 1 flagR c0120 72 12 := tagJoin part72to78 part78to84
theorem part66to84 : RegionTag forest book 1 flagR c0120 66 18 := tagJoin part66to72 part72to84
theorem part84to90 : RegionTag forest book 1 flagR c0120 84 6 := ⟨by decide +kernel⟩
theorem part90to96 : RegionTag forest book 1 flagR c0120 90 6 := ⟨by decide +kernel⟩
theorem part96to102 : RegionTag forest book 1 flagR c0120 96 6 := ⟨by decide +kernel⟩
theorem part90to102 : RegionTag forest book 1 flagR c0120 90 12 := tagJoin part90to96 part96to102
theorem part84to102 : RegionTag forest book 1 flagR c0120 84 18 := tagJoin part84to90 part90to102
theorem part66to102 : RegionTag forest book 1 flagR c0120 66 36 := tagJoin part66to84 part84to102
theorem part102to108 : RegionTag forest book 1 flagR c0120 102 6 := ⟨by decide +kernel⟩
theorem part108to114 : RegionTag forest book 1 flagR c0120 108 6 := ⟨by decide +kernel⟩
theorem part114to120 : RegionTag forest book 1 flagR c0120 114 6 := ⟨by decide +kernel⟩
theorem part108to120 : RegionTag forest book 1 flagR c0120 108 12 := tagJoin part108to114 part114to120
theorem part102to120 : RegionTag forest book 1 flagR c0120 102 18 := tagJoin part102to108 part108to120
theorem part120to126 : RegionTag forest book 1 flagR c0120 120 6 := ⟨by decide +kernel⟩
theorem part126to132 : RegionTag forest book 1 flagR c0120 126 6 := ⟨by decide +kernel⟩
theorem part132to138 : RegionTag forest book 1 flagR c0120 132 6 := ⟨by decide +kernel⟩
theorem part126to138 : RegionTag forest book 1 flagR c0120 126 12 := tagJoin part126to132 part132to138
theorem part120to138 : RegionTag forest book 1 flagR c0120 120 18 := tagJoin part120to126 part126to138
theorem part102to138 : RegionTag forest book 1 flagR c0120 102 36 := tagJoin part102to120 part120to138
theorem part66to138 : RegionTag forest book 1 flagR c0120 66 72 := tagJoin part66to102 part102to138
theorem part0to138 : RegionTag forest book 1 flagR c0120 0 138 := tagJoin part0to66 part66to138
theorem part138to144 : RegionTag forest book 1 flagR c0120 138 6 := ⟨by decide +kernel⟩
theorem part144to150 : RegionTag forest book 1 flagR c0120 144 6 := ⟨by decide +kernel⟩
theorem part150to156 : RegionTag forest book 1 flagR c0120 150 6 := ⟨by decide +kernel⟩
theorem part144to156 : RegionTag forest book 1 flagR c0120 144 12 := tagJoin part144to150 part150to156
theorem part138to156 : RegionTag forest book 1 flagR c0120 138 18 := tagJoin part138to144 part144to156
theorem part156to162 : RegionTag forest book 1 flagR c0120 156 6 := ⟨by decide +kernel⟩
theorem part162to168 : RegionTag forest book 1 flagR c0120 162 6 := ⟨by decide +kernel⟩
theorem part168to174 : RegionTag forest book 1 flagR c0120 168 6 := ⟨by decide +kernel⟩
theorem part162to174 : RegionTag forest book 1 flagR c0120 162 12 := tagJoin part162to168 part168to174
theorem part156to174 : RegionTag forest book 1 flagR c0120 156 18 := tagJoin part156to162 part162to174
theorem part138to174 : RegionTag forest book 1 flagR c0120 138 36 := tagJoin part138to156 part156to174
theorem part174to180 : RegionTag forest book 1 flagR c0120 174 6 := ⟨by decide +kernel⟩
theorem part180to186 : RegionTag forest book 1 flagR c0120 180 6 := ⟨by decide +kernel⟩
theorem part186to192 : RegionTag forest book 1 flagR c0120 186 6 := ⟨by decide +kernel⟩
theorem part180to192 : RegionTag forest book 1 flagR c0120 180 12 := tagJoin part180to186 part186to192
theorem part174to192 : RegionTag forest book 1 flagR c0120 174 18 := tagJoin part174to180 part180to192
theorem part192to198 : RegionTag forest book 1 flagR c0120 192 6 := ⟨by decide +kernel⟩
theorem part198to204 : RegionTag forest book 1 flagR c0120 198 6 := ⟨by decide +kernel⟩
theorem part204to210 : RegionTag forest book 1 flagR c0120 204 6 := ⟨by decide +kernel⟩
theorem part198to210 : RegionTag forest book 1 flagR c0120 198 12 := tagJoin part198to204 part204to210
theorem part192to210 : RegionTag forest book 1 flagR c0120 192 18 := tagJoin part192to198 part198to210
theorem part174to210 : RegionTag forest book 1 flagR c0120 174 36 := tagJoin part174to192 part192to210
theorem part138to210 : RegionTag forest book 1 flagR c0120 138 72 := tagJoin part138to174 part174to210
theorem part210to216 : RegionTag forest book 1 flagR c0120 210 6 := ⟨by decide +kernel⟩
theorem part216to222 : RegionTag forest book 1 flagR c0120 216 6 := ⟨by decide +kernel⟩
theorem part222to228 : RegionTag forest book 1 flagR c0120 222 6 := ⟨by decide +kernel⟩
theorem part216to228 : RegionTag forest book 1 flagR c0120 216 12 := tagJoin part216to222 part222to228
theorem part210to228 : RegionTag forest book 1 flagR c0120 210 18 := tagJoin part210to216 part216to228
theorem part228to234 : RegionTag forest book 1 flagR c0120 228 6 := ⟨by decide +kernel⟩
theorem part234to240 : RegionTag forest book 1 flagR c0120 234 6 := ⟨by decide +kernel⟩
theorem part240to246 : RegionTag forest book 1 flagR c0120 240 6 := ⟨by decide +kernel⟩
theorem part234to246 : RegionTag forest book 1 flagR c0120 234 12 := tagJoin part234to240 part240to246
theorem part228to246 : RegionTag forest book 1 flagR c0120 228 18 := tagJoin part228to234 part234to246
theorem part210to246 : RegionTag forest book 1 flagR c0120 210 36 := tagJoin part210to228 part228to246
theorem part246to252 : RegionTag forest book 1 flagR c0120 246 6 := ⟨by decide +kernel⟩
theorem part252to258 : RegionTag forest book 1 flagR c0120 252 6 := ⟨by decide +kernel⟩
theorem part258to264 : RegionTag forest book 1 flagR c0120 258 6 := ⟨by decide +kernel⟩
theorem part252to264 : RegionTag forest book 1 flagR c0120 252 12 := tagJoin part252to258 part258to264
theorem part246to264 : RegionTag forest book 1 flagR c0120 246 18 := tagJoin part246to252 part252to264
theorem part264to270 : RegionTag forest book 1 flagR c0120 264 6 := ⟨by decide +kernel⟩
theorem part270to276 : RegionTag forest book 1 flagR c0120 270 6 := ⟨by decide +kernel⟩
theorem part276to280 : RegionTag forest book 1 flagR c0120 276 4 := ⟨by decide +kernel⟩
theorem part270to280 : RegionTag forest book 1 flagR c0120 270 10 := tagJoin part270to276 part276to280
theorem part264to280 : RegionTag forest book 1 flagR c0120 264 16 := tagJoin part264to270 part270to280
theorem part246to280 : RegionTag forest book 1 flagR c0120 246 34 := tagJoin part246to264 part264to280
theorem part210to280 : RegionTag forest book 1 flagR c0120 210 70 := tagJoin part210to246 part246to280
theorem part138to280 : RegionTag forest book 1 flagR c0120 138 142 := tagJoin part138to210 part210to280
theorem part0to280 : RegionTag forest book 1 flagR c0120 0 280 := tagJoin part0to138 part138to280

theorem complete : Complete forest book 1 paymentL paymentR flagL flagR c0120 :=
  tagFinish colsCount clean funds okforest part0to280

end EdenSix.Rk01200
#print axioms EdenSix.Rk01200.complete
