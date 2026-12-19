import S6Tag
import S6Forestk10200
import S6Raw1020

namespace EdenSix.Rk10200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c1020.length = 316 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest759 : LeftTag (leftPass book paymentL 10 flagL) branchforest759 := ⟨by decide +kernel⟩
theorem okbranchforest878 : LeftTag (leftPass book paymentL 10 flagL) branchforest878 := ⟨by decide +kernel⟩
theorem okbranchforest879 : LeftTag (leftPass book paymentL 10 flagL) branchforest879 := tagTree (k:=7436) okbranchforest759 okbranchforest878
theorem okbranchforest923 : LeftTag (leftPass book paymentL 10 flagL) branchforest923 := ⟨by decide +kernel⟩
theorem okbranchforest1052 : LeftTag (leftPass book paymentL 10 flagL) branchforest1052 := ⟨by decide +kernel⟩
theorem okbranchforest1053 : LeftTag (leftPass book paymentL 10 flagL) branchforest1053 := tagTree (k:=13551) okbranchforest923 okbranchforest1052
theorem okbranchforest1054 : LeftTag (leftPass book paymentL 10 flagL) branchforest1054 := tagTree (k:=8667) okbranchforest879 okbranchforest1053
theorem okbranchforest1094 : LeftTag (leftPass book paymentL 10 flagL) branchforest1094 := ⟨by decide +kernel⟩
theorem okbranchforest1106 : LeftTag (leftPass book paymentL 10 flagL) branchforest1106 := ⟨by decide +kernel⟩
theorem okbranchforest1107 : LeftTag (leftPass book paymentL 10 flagL) branchforest1107 := tagTree (k:=2005) okbranchforest1094 okbranchforest1106
theorem okbranchforest1108 : LeftTag (leftPass book paymentL 10 flagL) branchforest1108 := ⟨by decide +kernel⟩
theorem okbranchforest1109 : LeftTag (leftPass book paymentL 10 flagL) branchforest1109 := ⟨by decide +kernel⟩
theorem okbranchforest1110 : LeftTag (leftPass book paymentL 10 flagL) branchforest1110 := tagTree (k:=1388) okbranchforest1108 okbranchforest1109
theorem okbranchforest1111 : LeftTag (leftPass book paymentL 10 flagL) branchforest1111 := tagTree (k:=14785) okbranchforest1107 okbranchforest1110
theorem okbranchforest1112 : LeftTag (leftPass book paymentL 10 flagL) branchforest1112 := tagTree (k:=24064) okbranchforest1054 okbranchforest1111
theorem okforest : LeftTag (leftPass book paymentL 10 flagL) forest := tagShift (k:=39) okbranchforest1112
theorem part0to12 : RegionTag forest book 10 flagR c1020 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 10 flagR c1020 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 10 flagR c1020 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 10 flagR c1020 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 10 flagR c1020 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 10 flagR c1020 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 10 flagR c1020 48 12 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 10 flagR c1020 60 12 := ⟨by decide +kernel⟩
theorem part48to72 : RegionTag forest book 10 flagR c1020 48 24 := tagJoin part48to60 part60to72
theorem part36to72 : RegionTag forest book 10 flagR c1020 36 36 := tagJoin part36to48 part48to72
theorem part0to72 : RegionTag forest book 10 flagR c1020 0 72 := tagJoin part0to36 part36to72
theorem part72to84 : RegionTag forest book 10 flagR c1020 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 10 flagR c1020 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 10 flagR c1020 96 12 := ⟨by decide +kernel⟩
theorem part84to108 : RegionTag forest book 10 flagR c1020 84 24 := tagJoin part84to96 part96to108
theorem part72to108 : RegionTag forest book 10 flagR c1020 72 36 := tagJoin part72to84 part84to108
theorem part108to120 : RegionTag forest book 10 flagR c1020 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 10 flagR c1020 120 12 := ⟨by decide +kernel⟩
theorem part108to132 : RegionTag forest book 10 flagR c1020 108 24 := tagJoin part108to120 part120to132
theorem part132to144 : RegionTag forest book 10 flagR c1020 132 12 := ⟨by decide +kernel⟩
theorem part144to156 : RegionTag forest book 10 flagR c1020 144 12 := ⟨by decide +kernel⟩
theorem part132to156 : RegionTag forest book 10 flagR c1020 132 24 := tagJoin part132to144 part144to156
theorem part108to156 : RegionTag forest book 10 flagR c1020 108 48 := tagJoin part108to132 part132to156
theorem part72to156 : RegionTag forest book 10 flagR c1020 72 84 := tagJoin part72to108 part108to156
theorem part0to156 : RegionTag forest book 10 flagR c1020 0 156 := tagJoin part0to72 part72to156
theorem part156to168 : RegionTag forest book 10 flagR c1020 156 12 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 10 flagR c1020 168 12 := ⟨by decide +kernel⟩
theorem part180to192 : RegionTag forest book 10 flagR c1020 180 12 := ⟨by decide +kernel⟩
theorem part168to192 : RegionTag forest book 10 flagR c1020 168 24 := tagJoin part168to180 part180to192
theorem part156to192 : RegionTag forest book 10 flagR c1020 156 36 := tagJoin part156to168 part168to192
theorem part192to204 : RegionTag forest book 10 flagR c1020 192 12 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 10 flagR c1020 204 12 := ⟨by decide +kernel⟩
theorem part192to216 : RegionTag forest book 10 flagR c1020 192 24 := tagJoin part192to204 part204to216
theorem part216to228 : RegionTag forest book 10 flagR c1020 216 12 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 10 flagR c1020 228 12 := ⟨by decide +kernel⟩
theorem part216to240 : RegionTag forest book 10 flagR c1020 216 24 := tagJoin part216to228 part228to240
theorem part192to240 : RegionTag forest book 10 flagR c1020 192 48 := tagJoin part192to216 part216to240
theorem part156to240 : RegionTag forest book 10 flagR c1020 156 84 := tagJoin part156to192 part192to240
theorem part240to252 : RegionTag forest book 10 flagR c1020 240 12 := ⟨by decide +kernel⟩
theorem part252to264 : RegionTag forest book 10 flagR c1020 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 10 flagR c1020 264 12 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 10 flagR c1020 252 24 := tagJoin part252to264 part264to276
theorem part240to276 : RegionTag forest book 10 flagR c1020 240 36 := tagJoin part240to252 part252to276
theorem part276to288 : RegionTag forest book 10 flagR c1020 276 12 := ⟨by decide +kernel⟩
theorem part288to300 : RegionTag forest book 10 flagR c1020 288 12 := ⟨by decide +kernel⟩
theorem part276to300 : RegionTag forest book 10 flagR c1020 276 24 := tagJoin part276to288 part288to300
theorem part300to312 : RegionTag forest book 10 flagR c1020 300 12 := ⟨by decide +kernel⟩
theorem part312to316 : RegionTag forest book 10 flagR c1020 312 4 := ⟨by decide +kernel⟩
theorem part300to316 : RegionTag forest book 10 flagR c1020 300 16 := tagJoin part300to312 part312to316
theorem part276to316 : RegionTag forest book 10 flagR c1020 276 40 := tagJoin part276to300 part300to316
theorem part240to316 : RegionTag forest book 10 flagR c1020 240 76 := tagJoin part240to276 part276to316
theorem part156to316 : RegionTag forest book 10 flagR c1020 156 160 := tagJoin part156to240 part240to316
theorem part0to316 : RegionTag forest book 10 flagR c1020 0 316 := tagJoin part0to156 part156to316

theorem complete : Complete forest book 10 paymentL paymentR flagL flagR c1020 :=
  tagFinish colsCount clean funds okforest part0to316

end EdenSix.Rk10200
#print axioms EdenSix.Rk10200.complete
