import S6Tag
import S6Forestk02000
import S6Raw0200

namespace EdenSix.Rk02000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0200.length = 284 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest653 : LeftTag (leftPass book paymentL 2 flagL) branchforest653 := ⟨by decide +kernel⟩
theorem okbranchforest831 : LeftTag (leftPass book paymentL 2 flagL) branchforest831 := ⟨by decide +kernel⟩
theorem okbranchforest832 : LeftTag (leftPass book paymentL 2 flagL) branchforest832 := tagTree (k:=7890) okbranchforest653 okbranchforest831
theorem okbranchforest872 : LeftTag (leftPass book paymentL 2 flagL) branchforest872 := ⟨by decide +kernel⟩
theorem okbranchforest981 : LeftTag (leftPass book paymentL 2 flagL) branchforest981 := ⟨by decide +kernel⟩
theorem okbranchforest982 : LeftTag (leftPass book paymentL 2 flagL) branchforest982 := tagTree (k:=12782) okbranchforest872 okbranchforest981
theorem okbranchforest983 : LeftTag (leftPass book paymentL 2 flagL) branchforest983 := tagTree (k:=9435) okbranchforest832 okbranchforest982
theorem okbranchforest1031 : LeftTag (leftPass book paymentL 2 flagL) branchforest1031 := ⟨by decide +kernel⟩
theorem okbranchforest1060 : LeftTag (leftPass book paymentL 2 flagL) branchforest1060 := ⟨by decide +kernel⟩
theorem okbranchforest1061 : LeftTag (leftPass book paymentL 2 flagL) branchforest1061 := tagTree (k:=1853) okbranchforest1031 okbranchforest1060
theorem okbranchforest1062 : LeftTag (leftPass book paymentL 2 flagL) branchforest1062 := ⟨by decide +kernel⟩
theorem okbranchforest1063 : LeftTag (leftPass book paymentL 2 flagL) branchforest1063 := ⟨by decide +kernel⟩
theorem okbranchforest1064 : LeftTag (leftPass book paymentL 2 flagL) branchforest1064 := tagTree (k:=1389) okbranchforest1062 okbranchforest1063
theorem okbranchforest1065 : LeftTag (leftPass book paymentL 2 flagL) branchforest1065 := tagTree (k:=15240) okbranchforest1061 okbranchforest1064
theorem okbranchforest1066 : LeftTag (leftPass book paymentL 2 flagL) branchforest1066 := tagTree (k:=24219) okbranchforest983 okbranchforest1065
theorem okforest : LeftTag (leftPass book paymentL 2 flagL) forest := tagShift (k:=39) okbranchforest1066
theorem part0to6 : RegionTag forest book 2 flagR c0200 0 6 := ⟨by decide +kernel⟩
theorem part6to12 : RegionTag forest book 2 flagR c0200 6 6 := ⟨by decide +kernel⟩
theorem part12to18 : RegionTag forest book 2 flagR c0200 12 6 := ⟨by decide +kernel⟩
theorem part6to18 : RegionTag forest book 2 flagR c0200 6 12 := tagJoin part6to12 part12to18
theorem part0to18 : RegionTag forest book 2 flagR c0200 0 18 := tagJoin part0to6 part6to18
theorem part18to24 : RegionTag forest book 2 flagR c0200 18 6 := ⟨by decide +kernel⟩
theorem part24to30 : RegionTag forest book 2 flagR c0200 24 6 := ⟨by decide +kernel⟩
theorem part30to36 : RegionTag forest book 2 flagR c0200 30 6 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 2 flagR c0200 24 12 := tagJoin part24to30 part30to36
theorem part18to36 : RegionTag forest book 2 flagR c0200 18 18 := tagJoin part18to24 part24to36
theorem part0to36 : RegionTag forest book 2 flagR c0200 0 36 := tagJoin part0to18 part18to36
theorem part36to42 : RegionTag forest book 2 flagR c0200 36 6 := ⟨by decide +kernel⟩
theorem part42to48 : RegionTag forest book 2 flagR c0200 42 6 := ⟨by decide +kernel⟩
theorem part48to54 : RegionTag forest book 2 flagR c0200 48 6 := ⟨by decide +kernel⟩
theorem part42to54 : RegionTag forest book 2 flagR c0200 42 12 := tagJoin part42to48 part48to54
theorem part36to54 : RegionTag forest book 2 flagR c0200 36 18 := tagJoin part36to42 part42to54
theorem part54to60 : RegionTag forest book 2 flagR c0200 54 6 := ⟨by decide +kernel⟩
theorem part60to66 : RegionTag forest book 2 flagR c0200 60 6 := ⟨by decide +kernel⟩
theorem part66to72 : RegionTag forest book 2 flagR c0200 66 6 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 2 flagR c0200 60 12 := tagJoin part60to66 part66to72
theorem part54to72 : RegionTag forest book 2 flagR c0200 54 18 := tagJoin part54to60 part60to72
theorem part36to72 : RegionTag forest book 2 flagR c0200 36 36 := tagJoin part36to54 part54to72
theorem part0to72 : RegionTag forest book 2 flagR c0200 0 72 := tagJoin part0to36 part36to72
theorem part72to78 : RegionTag forest book 2 flagR c0200 72 6 := ⟨by decide +kernel⟩
theorem part78to84 : RegionTag forest book 2 flagR c0200 78 6 := ⟨by decide +kernel⟩
theorem part84to90 : RegionTag forest book 2 flagR c0200 84 6 := ⟨by decide +kernel⟩
theorem part78to90 : RegionTag forest book 2 flagR c0200 78 12 := tagJoin part78to84 part84to90
theorem part72to90 : RegionTag forest book 2 flagR c0200 72 18 := tagJoin part72to78 part78to90
theorem part90to96 : RegionTag forest book 2 flagR c0200 90 6 := ⟨by decide +kernel⟩
theorem part96to102 : RegionTag forest book 2 flagR c0200 96 6 := ⟨by decide +kernel⟩
theorem part102to108 : RegionTag forest book 2 flagR c0200 102 6 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 2 flagR c0200 96 12 := tagJoin part96to102 part102to108
theorem part90to108 : RegionTag forest book 2 flagR c0200 90 18 := tagJoin part90to96 part96to108
theorem part72to108 : RegionTag forest book 2 flagR c0200 72 36 := tagJoin part72to90 part90to108
theorem part108to114 : RegionTag forest book 2 flagR c0200 108 6 := ⟨by decide +kernel⟩
theorem part114to120 : RegionTag forest book 2 flagR c0200 114 6 := ⟨by decide +kernel⟩
theorem part120to126 : RegionTag forest book 2 flagR c0200 120 6 := ⟨by decide +kernel⟩
theorem part114to126 : RegionTag forest book 2 flagR c0200 114 12 := tagJoin part114to120 part120to126
theorem part108to126 : RegionTag forest book 2 flagR c0200 108 18 := tagJoin part108to114 part114to126
theorem part126to132 : RegionTag forest book 2 flagR c0200 126 6 := ⟨by decide +kernel⟩
theorem part132to138 : RegionTag forest book 2 flagR c0200 132 6 := ⟨by decide +kernel⟩
theorem part138to144 : RegionTag forest book 2 flagR c0200 138 6 := ⟨by decide +kernel⟩
theorem part132to144 : RegionTag forest book 2 flagR c0200 132 12 := tagJoin part132to138 part138to144
theorem part126to144 : RegionTag forest book 2 flagR c0200 126 18 := tagJoin part126to132 part132to144
theorem part108to144 : RegionTag forest book 2 flagR c0200 108 36 := tagJoin part108to126 part126to144
theorem part72to144 : RegionTag forest book 2 flagR c0200 72 72 := tagJoin part72to108 part108to144
theorem part0to144 : RegionTag forest book 2 flagR c0200 0 144 := tagJoin part0to72 part72to144
theorem part144to150 : RegionTag forest book 2 flagR c0200 144 6 := ⟨by decide +kernel⟩
theorem part150to156 : RegionTag forest book 2 flagR c0200 150 6 := ⟨by decide +kernel⟩
theorem part156to162 : RegionTag forest book 2 flagR c0200 156 6 := ⟨by decide +kernel⟩
theorem part150to162 : RegionTag forest book 2 flagR c0200 150 12 := tagJoin part150to156 part156to162
theorem part144to162 : RegionTag forest book 2 flagR c0200 144 18 := tagJoin part144to150 part150to162
theorem part162to168 : RegionTag forest book 2 flagR c0200 162 6 := ⟨by decide +kernel⟩
theorem part168to174 : RegionTag forest book 2 flagR c0200 168 6 := ⟨by decide +kernel⟩
theorem part174to180 : RegionTag forest book 2 flagR c0200 174 6 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 2 flagR c0200 168 12 := tagJoin part168to174 part174to180
theorem part162to180 : RegionTag forest book 2 flagR c0200 162 18 := tagJoin part162to168 part168to180
theorem part144to180 : RegionTag forest book 2 flagR c0200 144 36 := tagJoin part144to162 part162to180
theorem part180to186 : RegionTag forest book 2 flagR c0200 180 6 := ⟨by decide +kernel⟩
theorem part186to192 : RegionTag forest book 2 flagR c0200 186 6 := ⟨by decide +kernel⟩
theorem part192to198 : RegionTag forest book 2 flagR c0200 192 6 := ⟨by decide +kernel⟩
theorem part186to198 : RegionTag forest book 2 flagR c0200 186 12 := tagJoin part186to192 part192to198
theorem part180to198 : RegionTag forest book 2 flagR c0200 180 18 := tagJoin part180to186 part186to198
theorem part198to204 : RegionTag forest book 2 flagR c0200 198 6 := ⟨by decide +kernel⟩
theorem part204to210 : RegionTag forest book 2 flagR c0200 204 6 := ⟨by decide +kernel⟩
theorem part210to216 : RegionTag forest book 2 flagR c0200 210 6 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 2 flagR c0200 204 12 := tagJoin part204to210 part210to216
theorem part198to216 : RegionTag forest book 2 flagR c0200 198 18 := tagJoin part198to204 part204to216
theorem part180to216 : RegionTag forest book 2 flagR c0200 180 36 := tagJoin part180to198 part198to216
theorem part144to216 : RegionTag forest book 2 flagR c0200 144 72 := tagJoin part144to180 part180to216
theorem part216to222 : RegionTag forest book 2 flagR c0200 216 6 := ⟨by decide +kernel⟩
theorem part222to228 : RegionTag forest book 2 flagR c0200 222 6 := ⟨by decide +kernel⟩
theorem part228to234 : RegionTag forest book 2 flagR c0200 228 6 := ⟨by decide +kernel⟩
theorem part222to234 : RegionTag forest book 2 flagR c0200 222 12 := tagJoin part222to228 part228to234
theorem part216to234 : RegionTag forest book 2 flagR c0200 216 18 := tagJoin part216to222 part222to234
theorem part234to240 : RegionTag forest book 2 flagR c0200 234 6 := ⟨by decide +kernel⟩
theorem part240to246 : RegionTag forest book 2 flagR c0200 240 6 := ⟨by decide +kernel⟩
theorem part246to252 : RegionTag forest book 2 flagR c0200 246 6 := ⟨by decide +kernel⟩
theorem part240to252 : RegionTag forest book 2 flagR c0200 240 12 := tagJoin part240to246 part246to252
theorem part234to252 : RegionTag forest book 2 flagR c0200 234 18 := tagJoin part234to240 part240to252
theorem part216to252 : RegionTag forest book 2 flagR c0200 216 36 := tagJoin part216to234 part234to252
theorem part252to258 : RegionTag forest book 2 flagR c0200 252 6 := ⟨by decide +kernel⟩
theorem part258to264 : RegionTag forest book 2 flagR c0200 258 6 := ⟨by decide +kernel⟩
theorem part264to270 : RegionTag forest book 2 flagR c0200 264 6 := ⟨by decide +kernel⟩
theorem part258to270 : RegionTag forest book 2 flagR c0200 258 12 := tagJoin part258to264 part264to270
theorem part252to270 : RegionTag forest book 2 flagR c0200 252 18 := tagJoin part252to258 part258to270
theorem part270to276 : RegionTag forest book 2 flagR c0200 270 6 := ⟨by decide +kernel⟩
theorem part276to282 : RegionTag forest book 2 flagR c0200 276 6 := ⟨by decide +kernel⟩
theorem part282to284 : RegionTag forest book 2 flagR c0200 282 2 := ⟨by decide +kernel⟩
theorem part276to284 : RegionTag forest book 2 flagR c0200 276 8 := tagJoin part276to282 part282to284
theorem part270to284 : RegionTag forest book 2 flagR c0200 270 14 := tagJoin part270to276 part276to284
theorem part252to284 : RegionTag forest book 2 flagR c0200 252 32 := tagJoin part252to270 part270to284
theorem part216to284 : RegionTag forest book 2 flagR c0200 216 68 := tagJoin part216to252 part252to284
theorem part144to284 : RegionTag forest book 2 flagR c0200 144 140 := tagJoin part144to216 part216to284
theorem part0to284 : RegionTag forest book 2 flagR c0200 0 284 := tagJoin part0to144 part144to284

theorem complete : Complete forest book 2 paymentL paymentR flagL flagR c0200 :=
  tagFinish colsCount clean funds okforest part0to284

end EdenSix.Rk02000
#print axioms EdenSix.Rk02000.complete
