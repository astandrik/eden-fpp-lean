import S6Tag
import S6Forestk15000
import S6Raw1500

namespace EdenSix.Rk15000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c1500.length = 336 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest759 : LeftTag (leftPass book paymentL 15 flagL) branchforest759 := ⟨by decide +kernel⟩
theorem okbranchforest878 : LeftTag (leftPass book paymentL 15 flagL) branchforest878 := ⟨by decide +kernel⟩
theorem okbranchforest879 : LeftTag (leftPass book paymentL 15 flagL) branchforest879 := tagTree (k:=7436) okbranchforest759 okbranchforest878
theorem okbranchforest923 : LeftTag (leftPass book paymentL 15 flagL) branchforest923 := ⟨by decide +kernel⟩
theorem okbranchforest1052 : LeftTag (leftPass book paymentL 15 flagL) branchforest1052 := ⟨by decide +kernel⟩
theorem okbranchforest1053 : LeftTag (leftPass book paymentL 15 flagL) branchforest1053 := tagTree (k:=13551) okbranchforest923 okbranchforest1052
theorem okbranchforest1054 : LeftTag (leftPass book paymentL 15 flagL) branchforest1054 := tagTree (k:=8667) okbranchforest879 okbranchforest1053
theorem okbranchforest1094 : LeftTag (leftPass book paymentL 15 flagL) branchforest1094 := ⟨by decide +kernel⟩
theorem okbranchforest1106 : LeftTag (leftPass book paymentL 15 flagL) branchforest1106 := ⟨by decide +kernel⟩
theorem okbranchforest1107 : LeftTag (leftPass book paymentL 15 flagL) branchforest1107 := tagTree (k:=2005) okbranchforest1094 okbranchforest1106
theorem okbranchforest1108 : LeftTag (leftPass book paymentL 15 flagL) branchforest1108 := ⟨by decide +kernel⟩
theorem okbranchforest1109 : LeftTag (leftPass book paymentL 15 flagL) branchforest1109 := ⟨by decide +kernel⟩
theorem okbranchforest1110 : LeftTag (leftPass book paymentL 15 flagL) branchforest1110 := tagTree (k:=1388) okbranchforest1108 okbranchforest1109
theorem okbranchforest1111 : LeftTag (leftPass book paymentL 15 flagL) branchforest1111 := tagTree (k:=14785) okbranchforest1107 okbranchforest1110
theorem okbranchforest1112 : LeftTag (leftPass book paymentL 15 flagL) branchforest1112 := tagTree (k:=24064) okbranchforest1054 okbranchforest1111
theorem okforest : LeftTag (leftPass book paymentL 15 flagL) forest := tagShift (k:=39) okbranchforest1112
theorem part0to12 : RegionTag forest book 15 flagR c1500 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 15 flagR c1500 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 15 flagR c1500 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 15 flagR c1500 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 15 flagR c1500 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 15 flagR c1500 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 15 flagR c1500 48 12 := ⟨by decide +kernel⟩
theorem part36to60 : RegionTag forest book 15 flagR c1500 36 24 := tagJoin part36to48 part48to60
theorem part60to72 : RegionTag forest book 15 flagR c1500 60 12 := ⟨by decide +kernel⟩
theorem part72to84 : RegionTag forest book 15 flagR c1500 72 12 := ⟨by decide +kernel⟩
theorem part60to84 : RegionTag forest book 15 flagR c1500 60 24 := tagJoin part60to72 part72to84
theorem part36to84 : RegionTag forest book 15 flagR c1500 36 48 := tagJoin part36to60 part60to84
theorem part0to84 : RegionTag forest book 15 flagR c1500 0 84 := tagJoin part0to36 part36to84
theorem part84to96 : RegionTag forest book 15 flagR c1500 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 15 flagR c1500 96 12 := ⟨by decide +kernel⟩
theorem part108to120 : RegionTag forest book 15 flagR c1500 108 12 := ⟨by decide +kernel⟩
theorem part96to120 : RegionTag forest book 15 flagR c1500 96 24 := tagJoin part96to108 part108to120
theorem part84to120 : RegionTag forest book 15 flagR c1500 84 36 := tagJoin part84to96 part96to120
theorem part120to132 : RegionTag forest book 15 flagR c1500 120 12 := ⟨by decide +kernel⟩
theorem part132to144 : RegionTag forest book 15 flagR c1500 132 12 := ⟨by decide +kernel⟩
theorem part120to144 : RegionTag forest book 15 flagR c1500 120 24 := tagJoin part120to132 part132to144
theorem part144to156 : RegionTag forest book 15 flagR c1500 144 12 := ⟨by decide +kernel⟩
theorem part156to168 : RegionTag forest book 15 flagR c1500 156 12 := ⟨by decide +kernel⟩
theorem part144to168 : RegionTag forest book 15 flagR c1500 144 24 := tagJoin part144to156 part156to168
theorem part120to168 : RegionTag forest book 15 flagR c1500 120 48 := tagJoin part120to144 part144to168
theorem part84to168 : RegionTag forest book 15 flagR c1500 84 84 := tagJoin part84to120 part120to168
theorem part0to168 : RegionTag forest book 15 flagR c1500 0 168 := tagJoin part0to84 part84to168
theorem part168to180 : RegionTag forest book 15 flagR c1500 168 12 := ⟨by decide +kernel⟩
theorem part180to192 : RegionTag forest book 15 flagR c1500 180 12 := ⟨by decide +kernel⟩
theorem part192to204 : RegionTag forest book 15 flagR c1500 192 12 := ⟨by decide +kernel⟩
theorem part180to204 : RegionTag forest book 15 flagR c1500 180 24 := tagJoin part180to192 part192to204
theorem part168to204 : RegionTag forest book 15 flagR c1500 168 36 := tagJoin part168to180 part180to204
theorem part204to216 : RegionTag forest book 15 flagR c1500 204 12 := ⟨by decide +kernel⟩
theorem part216to228 : RegionTag forest book 15 flagR c1500 216 12 := ⟨by decide +kernel⟩
theorem part204to228 : RegionTag forest book 15 flagR c1500 204 24 := tagJoin part204to216 part216to228
theorem part228to240 : RegionTag forest book 15 flagR c1500 228 12 := ⟨by decide +kernel⟩
theorem part240to252 : RegionTag forest book 15 flagR c1500 240 12 := ⟨by decide +kernel⟩
theorem part228to252 : RegionTag forest book 15 flagR c1500 228 24 := tagJoin part228to240 part240to252
theorem part204to252 : RegionTag forest book 15 flagR c1500 204 48 := tagJoin part204to228 part228to252
theorem part168to252 : RegionTag forest book 15 flagR c1500 168 84 := tagJoin part168to204 part204to252
theorem part252to264 : RegionTag forest book 15 flagR c1500 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 15 flagR c1500 264 12 := ⟨by decide +kernel⟩
theorem part276to288 : RegionTag forest book 15 flagR c1500 276 12 := ⟨by decide +kernel⟩
theorem part264to288 : RegionTag forest book 15 flagR c1500 264 24 := tagJoin part264to276 part276to288
theorem part252to288 : RegionTag forest book 15 flagR c1500 252 36 := tagJoin part252to264 part264to288
theorem part288to300 : RegionTag forest book 15 flagR c1500 288 12 := ⟨by decide +kernel⟩
theorem part300to312 : RegionTag forest book 15 flagR c1500 300 12 := ⟨by decide +kernel⟩
theorem part288to312 : RegionTag forest book 15 flagR c1500 288 24 := tagJoin part288to300 part300to312
theorem part312to324 : RegionTag forest book 15 flagR c1500 312 12 := ⟨by decide +kernel⟩
theorem part324to336 : RegionTag forest book 15 flagR c1500 324 12 := ⟨by decide +kernel⟩
theorem part312to336 : RegionTag forest book 15 flagR c1500 312 24 := tagJoin part312to324 part324to336
theorem part288to336 : RegionTag forest book 15 flagR c1500 288 48 := tagJoin part288to312 part312to336
theorem part252to336 : RegionTag forest book 15 flagR c1500 252 84 := tagJoin part252to288 part288to336
theorem part168to336 : RegionTag forest book 15 flagR c1500 168 168 := tagJoin part168to252 part252to336
theorem part0to336 : RegionTag forest book 15 flagR c1500 0 336 := tagJoin part0to168 part168to336

theorem complete : Complete forest book 15 paymentL paymentR flagL flagR c1500 :=
  tagFinish colsCount clean funds okforest part0to336

end EdenSix.Rk15000
#print axioms EdenSix.Rk15000.complete
