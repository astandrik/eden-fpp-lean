import S6Tag
import S6Forestk12100
import S6Raw1210

namespace EdenSix.Rk12100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c1210.length = 324 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest759 : LeftTag (leftPass book paymentL 12 flagL) branchforest759 := ⟨by decide +kernel⟩
theorem okbranchforest878 : LeftTag (leftPass book paymentL 12 flagL) branchforest878 := ⟨by decide +kernel⟩
theorem okbranchforest879 : LeftTag (leftPass book paymentL 12 flagL) branchforest879 := tagTree (k:=7436) okbranchforest759 okbranchforest878
theorem okbranchforest923 : LeftTag (leftPass book paymentL 12 flagL) branchforest923 := ⟨by decide +kernel⟩
theorem okbranchforest1052 : LeftTag (leftPass book paymentL 12 flagL) branchforest1052 := ⟨by decide +kernel⟩
theorem okbranchforest1053 : LeftTag (leftPass book paymentL 12 flagL) branchforest1053 := tagTree (k:=13551) okbranchforest923 okbranchforest1052
theorem okbranchforest1054 : LeftTag (leftPass book paymentL 12 flagL) branchforest1054 := tagTree (k:=8667) okbranchforest879 okbranchforest1053
theorem okbranchforest1094 : LeftTag (leftPass book paymentL 12 flagL) branchforest1094 := ⟨by decide +kernel⟩
theorem okbranchforest1106 : LeftTag (leftPass book paymentL 12 flagL) branchforest1106 := ⟨by decide +kernel⟩
theorem okbranchforest1107 : LeftTag (leftPass book paymentL 12 flagL) branchforest1107 := tagTree (k:=2005) okbranchforest1094 okbranchforest1106
theorem okbranchforest1108 : LeftTag (leftPass book paymentL 12 flagL) branchforest1108 := ⟨by decide +kernel⟩
theorem okbranchforest1109 : LeftTag (leftPass book paymentL 12 flagL) branchforest1109 := ⟨by decide +kernel⟩
theorem okbranchforest1110 : LeftTag (leftPass book paymentL 12 flagL) branchforest1110 := tagTree (k:=1388) okbranchforest1108 okbranchforest1109
theorem okbranchforest1111 : LeftTag (leftPass book paymentL 12 flagL) branchforest1111 := tagTree (k:=14785) okbranchforest1107 okbranchforest1110
theorem okbranchforest1112 : LeftTag (leftPass book paymentL 12 flagL) branchforest1112 := tagTree (k:=24064) okbranchforest1054 okbranchforest1111
theorem okforest : LeftTag (leftPass book paymentL 12 flagL) forest := tagShift (k:=39) okbranchforest1112
theorem part0to12 : RegionTag forest book 12 flagR c1210 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 12 flagR c1210 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 12 flagR c1210 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 12 flagR c1210 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 12 flagR c1210 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 12 flagR c1210 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 12 flagR c1210 48 12 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 12 flagR c1210 60 12 := ⟨by decide +kernel⟩
theorem part48to72 : RegionTag forest book 12 flagR c1210 48 24 := tagJoin part48to60 part60to72
theorem part36to72 : RegionTag forest book 12 flagR c1210 36 36 := tagJoin part36to48 part48to72
theorem part0to72 : RegionTag forest book 12 flagR c1210 0 72 := tagJoin part0to36 part36to72
theorem part72to84 : RegionTag forest book 12 flagR c1210 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 12 flagR c1210 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 12 flagR c1210 96 12 := ⟨by decide +kernel⟩
theorem part84to108 : RegionTag forest book 12 flagR c1210 84 24 := tagJoin part84to96 part96to108
theorem part72to108 : RegionTag forest book 12 flagR c1210 72 36 := tagJoin part72to84 part84to108
theorem part108to120 : RegionTag forest book 12 flagR c1210 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 12 flagR c1210 120 12 := ⟨by decide +kernel⟩
theorem part108to132 : RegionTag forest book 12 flagR c1210 108 24 := tagJoin part108to120 part120to132
theorem part132to144 : RegionTag forest book 12 flagR c1210 132 12 := ⟨by decide +kernel⟩
theorem part144to156 : RegionTag forest book 12 flagR c1210 144 12 := ⟨by decide +kernel⟩
theorem part132to156 : RegionTag forest book 12 flagR c1210 132 24 := tagJoin part132to144 part144to156
theorem part108to156 : RegionTag forest book 12 flagR c1210 108 48 := tagJoin part108to132 part132to156
theorem part72to156 : RegionTag forest book 12 flagR c1210 72 84 := tagJoin part72to108 part108to156
theorem part0to156 : RegionTag forest book 12 flagR c1210 0 156 := tagJoin part0to72 part72to156
theorem part156to168 : RegionTag forest book 12 flagR c1210 156 12 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 12 flagR c1210 168 12 := ⟨by decide +kernel⟩
theorem part180to192 : RegionTag forest book 12 flagR c1210 180 12 := ⟨by decide +kernel⟩
theorem part168to192 : RegionTag forest book 12 flagR c1210 168 24 := tagJoin part168to180 part180to192
theorem part156to192 : RegionTag forest book 12 flagR c1210 156 36 := tagJoin part156to168 part168to192
theorem part192to204 : RegionTag forest book 12 flagR c1210 192 12 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 12 flagR c1210 204 12 := ⟨by decide +kernel⟩
theorem part192to216 : RegionTag forest book 12 flagR c1210 192 24 := tagJoin part192to204 part204to216
theorem part216to228 : RegionTag forest book 12 flagR c1210 216 12 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 12 flagR c1210 228 12 := ⟨by decide +kernel⟩
theorem part216to240 : RegionTag forest book 12 flagR c1210 216 24 := tagJoin part216to228 part228to240
theorem part192to240 : RegionTag forest book 12 flagR c1210 192 48 := tagJoin part192to216 part216to240
theorem part156to240 : RegionTag forest book 12 flagR c1210 156 84 := tagJoin part156to192 part192to240
theorem part240to252 : RegionTag forest book 12 flagR c1210 240 12 := ⟨by decide +kernel⟩
theorem part252to264 : RegionTag forest book 12 flagR c1210 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 12 flagR c1210 264 12 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 12 flagR c1210 252 24 := tagJoin part252to264 part264to276
theorem part240to276 : RegionTag forest book 12 flagR c1210 240 36 := tagJoin part240to252 part252to276
theorem part276to288 : RegionTag forest book 12 flagR c1210 276 12 := ⟨by decide +kernel⟩
theorem part288to300 : RegionTag forest book 12 flagR c1210 288 12 := ⟨by decide +kernel⟩
theorem part276to300 : RegionTag forest book 12 flagR c1210 276 24 := tagJoin part276to288 part288to300
theorem part300to312 : RegionTag forest book 12 flagR c1210 300 12 := ⟨by decide +kernel⟩
theorem part312to324 : RegionTag forest book 12 flagR c1210 312 12 := ⟨by decide +kernel⟩
theorem part300to324 : RegionTag forest book 12 flagR c1210 300 24 := tagJoin part300to312 part312to324
theorem part276to324 : RegionTag forest book 12 flagR c1210 276 48 := tagJoin part276to300 part300to324
theorem part240to324 : RegionTag forest book 12 flagR c1210 240 84 := tagJoin part240to276 part276to324
theorem part156to324 : RegionTag forest book 12 flagR c1210 156 168 := tagJoin part156to240 part240to324
theorem part0to324 : RegionTag forest book 12 flagR c1210 0 324 := tagJoin part0to156 part156to324

theorem complete : Complete forest book 12 paymentL paymentR flagL flagR c1210 :=
  tagFinish colsCount clean funds okforest part0to324

end EdenSix.Rk12100
#print axioms EdenSix.Rk12100.complete
