import S6Tag
import S6Forestk01000
import S6Raw0100

namespace EdenSix.Rk01000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0100.length = 280 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest355 : LeftTag (leftPass book paymentL 1 flagL) branchforest355 := ⟨by decide +kernel⟩
theorem okbranchforest475 : LeftTag (leftPass book paymentL 1 flagL) branchforest475 := ⟨by decide +kernel⟩
theorem okbranchforest476 : LeftTag (leftPass book paymentL 1 flagL) branchforest476 := tagTree (k:=7433) okbranchforest355 okbranchforest475
theorem okbranchforest588 : LeftTag (leftPass book paymentL 1 flagL) branchforest588 := ⟨by decide +kernel⟩
theorem okbranchforest683 : LeftTag (leftPass book paymentL 1 flagL) branchforest683 := ⟨by decide +kernel⟩
theorem okbranchforest684 : LeftTag (leftPass book paymentL 1 flagL) branchforest684 := tagTree (k:=13241) okbranchforest588 okbranchforest683
theorem okbranchforest685 : LeftTag (leftPass book paymentL 1 flagL) branchforest685 := tagTree (k:=8972) okbranchforest476 okbranchforest684
theorem okbranchforest759 : LeftTag (leftPass book paymentL 1 flagL) branchforest759 := ⟨by decide +kernel⟩
theorem okbranchforest838 : LeftTag (leftPass book paymentL 1 flagL) branchforest838 := ⟨by decide +kernel⟩
theorem okbranchforest839 : LeftTag (leftPass book paymentL 1 flagL) branchforest839 := tagTree (k:=1698) okbranchforest759 okbranchforest838
theorem okbranchforest853 : LeftTag (leftPass book paymentL 1 flagL) branchforest853 := ⟨by decide +kernel⟩
theorem okbranchforest863 : LeftTag (leftPass book paymentL 1 flagL) branchforest863 := ⟨by decide +kernel⟩
theorem okbranchforest864 : LeftTag (leftPass book paymentL 1 flagL) branchforest864 := tagTree (k:=1847) okbranchforest853 okbranchforest863
theorem okbranchforest865 : LeftTag (leftPass book paymentL 1 flagL) branchforest865 := tagTree (k:=14635) okbranchforest839 okbranchforest864
theorem okbranchforest866 : LeftTag (leftPass book paymentL 1 flagL) branchforest866 := tagTree (k:=24215) okbranchforest685 okbranchforest865
theorem okforest : LeftTag (leftPass book paymentL 1 flagL) forest := tagShift (k:=39) okbranchforest866
theorem part0to6 : RegionTag forest book 1 flagR c0100 0 6 := ⟨by decide +kernel⟩
theorem part6to12 : RegionTag forest book 1 flagR c0100 6 6 := ⟨by decide +kernel⟩
theorem part0to12 : RegionTag forest book 1 flagR c0100 0 12 := tagJoin part0to6 part6to12
theorem part12to18 : RegionTag forest book 1 flagR c0100 12 6 := ⟨by decide +kernel⟩
theorem part18to24 : RegionTag forest book 1 flagR c0100 18 6 := ⟨by decide +kernel⟩
theorem part24to30 : RegionTag forest book 1 flagR c0100 24 6 := ⟨by decide +kernel⟩
theorem part18to30 : RegionTag forest book 1 flagR c0100 18 12 := tagJoin part18to24 part24to30
theorem part12to30 : RegionTag forest book 1 flagR c0100 12 18 := tagJoin part12to18 part18to30
theorem part0to30 : RegionTag forest book 1 flagR c0100 0 30 := tagJoin part0to12 part12to30
theorem part30to36 : RegionTag forest book 1 flagR c0100 30 6 := ⟨by decide +kernel⟩
theorem part36to42 : RegionTag forest book 1 flagR c0100 36 6 := ⟨by decide +kernel⟩
theorem part42to48 : RegionTag forest book 1 flagR c0100 42 6 := ⟨by decide +kernel⟩
theorem part36to48 : RegionTag forest book 1 flagR c0100 36 12 := tagJoin part36to42 part42to48
theorem part30to48 : RegionTag forest book 1 flagR c0100 30 18 := tagJoin part30to36 part36to48
theorem part48to54 : RegionTag forest book 1 flagR c0100 48 6 := ⟨by decide +kernel⟩
theorem part54to60 : RegionTag forest book 1 flagR c0100 54 6 := ⟨by decide +kernel⟩
theorem part60to66 : RegionTag forest book 1 flagR c0100 60 6 := ⟨by decide +kernel⟩
theorem part54to66 : RegionTag forest book 1 flagR c0100 54 12 := tagJoin part54to60 part60to66
theorem part48to66 : RegionTag forest book 1 flagR c0100 48 18 := tagJoin part48to54 part54to66
theorem part30to66 : RegionTag forest book 1 flagR c0100 30 36 := tagJoin part30to48 part48to66
theorem part0to66 : RegionTag forest book 1 flagR c0100 0 66 := tagJoin part0to30 part30to66
theorem part66to72 : RegionTag forest book 1 flagR c0100 66 6 := ⟨by decide +kernel⟩
theorem part72to78 : RegionTag forest book 1 flagR c0100 72 6 := ⟨by decide +kernel⟩
theorem part78to84 : RegionTag forest book 1 flagR c0100 78 6 := ⟨by decide +kernel⟩
theorem part72to84 : RegionTag forest book 1 flagR c0100 72 12 := tagJoin part72to78 part78to84
theorem part66to84 : RegionTag forest book 1 flagR c0100 66 18 := tagJoin part66to72 part72to84
theorem part84to90 : RegionTag forest book 1 flagR c0100 84 6 := ⟨by decide +kernel⟩
theorem part90to96 : RegionTag forest book 1 flagR c0100 90 6 := ⟨by decide +kernel⟩
theorem part96to102 : RegionTag forest book 1 flagR c0100 96 6 := ⟨by decide +kernel⟩
theorem part90to102 : RegionTag forest book 1 flagR c0100 90 12 := tagJoin part90to96 part96to102
theorem part84to102 : RegionTag forest book 1 flagR c0100 84 18 := tagJoin part84to90 part90to102
theorem part66to102 : RegionTag forest book 1 flagR c0100 66 36 := tagJoin part66to84 part84to102
theorem part102to108 : RegionTag forest book 1 flagR c0100 102 6 := ⟨by decide +kernel⟩
theorem part108to114 : RegionTag forest book 1 flagR c0100 108 6 := ⟨by decide +kernel⟩
theorem part114to120 : RegionTag forest book 1 flagR c0100 114 6 := ⟨by decide +kernel⟩
theorem part108to120 : RegionTag forest book 1 flagR c0100 108 12 := tagJoin part108to114 part114to120
theorem part102to120 : RegionTag forest book 1 flagR c0100 102 18 := tagJoin part102to108 part108to120
theorem part120to126 : RegionTag forest book 1 flagR c0100 120 6 := ⟨by decide +kernel⟩
theorem part126to132 : RegionTag forest book 1 flagR c0100 126 6 := ⟨by decide +kernel⟩
theorem part132to138 : RegionTag forest book 1 flagR c0100 132 6 := ⟨by decide +kernel⟩
theorem part126to138 : RegionTag forest book 1 flagR c0100 126 12 := tagJoin part126to132 part132to138
theorem part120to138 : RegionTag forest book 1 flagR c0100 120 18 := tagJoin part120to126 part126to138
theorem part102to138 : RegionTag forest book 1 flagR c0100 102 36 := tagJoin part102to120 part120to138
theorem part66to138 : RegionTag forest book 1 flagR c0100 66 72 := tagJoin part66to102 part102to138
theorem part0to138 : RegionTag forest book 1 flagR c0100 0 138 := tagJoin part0to66 part66to138
theorem part138to144 : RegionTag forest book 1 flagR c0100 138 6 := ⟨by decide +kernel⟩
theorem part144to150 : RegionTag forest book 1 flagR c0100 144 6 := ⟨by decide +kernel⟩
theorem part150to156 : RegionTag forest book 1 flagR c0100 150 6 := ⟨by decide +kernel⟩
theorem part144to156 : RegionTag forest book 1 flagR c0100 144 12 := tagJoin part144to150 part150to156
theorem part138to156 : RegionTag forest book 1 flagR c0100 138 18 := tagJoin part138to144 part144to156
theorem part156to162 : RegionTag forest book 1 flagR c0100 156 6 := ⟨by decide +kernel⟩
theorem part162to168 : RegionTag forest book 1 flagR c0100 162 6 := ⟨by decide +kernel⟩
theorem part168to174 : RegionTag forest book 1 flagR c0100 168 6 := ⟨by decide +kernel⟩
theorem part162to174 : RegionTag forest book 1 flagR c0100 162 12 := tagJoin part162to168 part168to174
theorem part156to174 : RegionTag forest book 1 flagR c0100 156 18 := tagJoin part156to162 part162to174
theorem part138to174 : RegionTag forest book 1 flagR c0100 138 36 := tagJoin part138to156 part156to174
theorem part174to180 : RegionTag forest book 1 flagR c0100 174 6 := ⟨by decide +kernel⟩
theorem part180to186 : RegionTag forest book 1 flagR c0100 180 6 := ⟨by decide +kernel⟩
theorem part186to192 : RegionTag forest book 1 flagR c0100 186 6 := ⟨by decide +kernel⟩
theorem part180to192 : RegionTag forest book 1 flagR c0100 180 12 := tagJoin part180to186 part186to192
theorem part174to192 : RegionTag forest book 1 flagR c0100 174 18 := tagJoin part174to180 part180to192
theorem part192to198 : RegionTag forest book 1 flagR c0100 192 6 := ⟨by decide +kernel⟩
theorem part198to204 : RegionTag forest book 1 flagR c0100 198 6 := ⟨by decide +kernel⟩
theorem part204to210 : RegionTag forest book 1 flagR c0100 204 6 := ⟨by decide +kernel⟩
theorem part198to210 : RegionTag forest book 1 flagR c0100 198 12 := tagJoin part198to204 part204to210
theorem part192to210 : RegionTag forest book 1 flagR c0100 192 18 := tagJoin part192to198 part198to210
theorem part174to210 : RegionTag forest book 1 flagR c0100 174 36 := tagJoin part174to192 part192to210
theorem part138to210 : RegionTag forest book 1 flagR c0100 138 72 := tagJoin part138to174 part174to210
theorem part210to216 : RegionTag forest book 1 flagR c0100 210 6 := ⟨by decide +kernel⟩
theorem part216to222 : RegionTag forest book 1 flagR c0100 216 6 := ⟨by decide +kernel⟩
theorem part222to228 : RegionTag forest book 1 flagR c0100 222 6 := ⟨by decide +kernel⟩
theorem part216to228 : RegionTag forest book 1 flagR c0100 216 12 := tagJoin part216to222 part222to228
theorem part210to228 : RegionTag forest book 1 flagR c0100 210 18 := tagJoin part210to216 part216to228
theorem part228to234 : RegionTag forest book 1 flagR c0100 228 6 := ⟨by decide +kernel⟩
theorem part234to240 : RegionTag forest book 1 flagR c0100 234 6 := ⟨by decide +kernel⟩
theorem part240to246 : RegionTag forest book 1 flagR c0100 240 6 := ⟨by decide +kernel⟩
theorem part234to246 : RegionTag forest book 1 flagR c0100 234 12 := tagJoin part234to240 part240to246
theorem part228to246 : RegionTag forest book 1 flagR c0100 228 18 := tagJoin part228to234 part234to246
theorem part210to246 : RegionTag forest book 1 flagR c0100 210 36 := tagJoin part210to228 part228to246
theorem part246to252 : RegionTag forest book 1 flagR c0100 246 6 := ⟨by decide +kernel⟩
theorem part252to258 : RegionTag forest book 1 flagR c0100 252 6 := ⟨by decide +kernel⟩
theorem part258to264 : RegionTag forest book 1 flagR c0100 258 6 := ⟨by decide +kernel⟩
theorem part252to264 : RegionTag forest book 1 flagR c0100 252 12 := tagJoin part252to258 part258to264
theorem part246to264 : RegionTag forest book 1 flagR c0100 246 18 := tagJoin part246to252 part252to264
theorem part264to270 : RegionTag forest book 1 flagR c0100 264 6 := ⟨by decide +kernel⟩
theorem part270to276 : RegionTag forest book 1 flagR c0100 270 6 := ⟨by decide +kernel⟩
theorem part276to280 : RegionTag forest book 1 flagR c0100 276 4 := ⟨by decide +kernel⟩
theorem part270to280 : RegionTag forest book 1 flagR c0100 270 10 := tagJoin part270to276 part276to280
theorem part264to280 : RegionTag forest book 1 flagR c0100 264 16 := tagJoin part264to270 part270to280
theorem part246to280 : RegionTag forest book 1 flagR c0100 246 34 := tagJoin part246to264 part264to280
theorem part210to280 : RegionTag forest book 1 flagR c0100 210 70 := tagJoin part210to246 part246to280
theorem part138to280 : RegionTag forest book 1 flagR c0100 138 142 := tagJoin part138to210 part210to280
theorem part0to280 : RegionTag forest book 1 flagR c0100 0 280 := tagJoin part0to138 part138to280

theorem complete : Complete forest book 1 paymentL paymentR flagL flagR c0100 :=
  tagFinish colsCount clean funds okforest part0to280

end EdenSix.Rk01000
#print axioms EdenSix.Rk01000.complete
