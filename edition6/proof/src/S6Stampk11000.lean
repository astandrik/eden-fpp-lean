import S6Tag
import S6Forestk11000
import S6Raw1100

namespace EdenSix.Rk11000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c1100.length = 320 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest759 : LeftTag (leftPass book paymentL 11 flagL) branchforest759 := ⟨by decide +kernel⟩
theorem okbranchforest878 : LeftTag (leftPass book paymentL 11 flagL) branchforest878 := ⟨by decide +kernel⟩
theorem okbranchforest879 : LeftTag (leftPass book paymentL 11 flagL) branchforest879 := tagTree (k:=7436) okbranchforest759 okbranchforest878
theorem okbranchforest923 : LeftTag (leftPass book paymentL 11 flagL) branchforest923 := ⟨by decide +kernel⟩
theorem okbranchforest1052 : LeftTag (leftPass book paymentL 11 flagL) branchforest1052 := ⟨by decide +kernel⟩
theorem okbranchforest1053 : LeftTag (leftPass book paymentL 11 flagL) branchforest1053 := tagTree (k:=13551) okbranchforest923 okbranchforest1052
theorem okbranchforest1054 : LeftTag (leftPass book paymentL 11 flagL) branchforest1054 := tagTree (k:=8667) okbranchforest879 okbranchforest1053
theorem okbranchforest1094 : LeftTag (leftPass book paymentL 11 flagL) branchforest1094 := ⟨by decide +kernel⟩
theorem okbranchforest1106 : LeftTag (leftPass book paymentL 11 flagL) branchforest1106 := ⟨by decide +kernel⟩
theorem okbranchforest1107 : LeftTag (leftPass book paymentL 11 flagL) branchforest1107 := tagTree (k:=2005) okbranchforest1094 okbranchforest1106
theorem okbranchforest1108 : LeftTag (leftPass book paymentL 11 flagL) branchforest1108 := ⟨by decide +kernel⟩
theorem okbranchforest1109 : LeftTag (leftPass book paymentL 11 flagL) branchforest1109 := ⟨by decide +kernel⟩
theorem okbranchforest1110 : LeftTag (leftPass book paymentL 11 flagL) branchforest1110 := tagTree (k:=1388) okbranchforest1108 okbranchforest1109
theorem okbranchforest1111 : LeftTag (leftPass book paymentL 11 flagL) branchforest1111 := tagTree (k:=14785) okbranchforest1107 okbranchforest1110
theorem okbranchforest1112 : LeftTag (leftPass book paymentL 11 flagL) branchforest1112 := tagTree (k:=24064) okbranchforest1054 okbranchforest1111
theorem okforest : LeftTag (leftPass book paymentL 11 flagL) forest := tagShift (k:=39) okbranchforest1112
theorem part0to12 : RegionTag forest book 11 flagR c1100 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 11 flagR c1100 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 11 flagR c1100 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 11 flagR c1100 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 11 flagR c1100 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 11 flagR c1100 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 11 flagR c1100 48 12 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 11 flagR c1100 60 12 := ⟨by decide +kernel⟩
theorem part48to72 : RegionTag forest book 11 flagR c1100 48 24 := tagJoin part48to60 part60to72
theorem part36to72 : RegionTag forest book 11 flagR c1100 36 36 := tagJoin part36to48 part48to72
theorem part0to72 : RegionTag forest book 11 flagR c1100 0 72 := tagJoin part0to36 part36to72
theorem part72to84 : RegionTag forest book 11 flagR c1100 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 11 flagR c1100 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 11 flagR c1100 96 12 := ⟨by decide +kernel⟩
theorem part84to108 : RegionTag forest book 11 flagR c1100 84 24 := tagJoin part84to96 part96to108
theorem part72to108 : RegionTag forest book 11 flagR c1100 72 36 := tagJoin part72to84 part84to108
theorem part108to120 : RegionTag forest book 11 flagR c1100 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 11 flagR c1100 120 12 := ⟨by decide +kernel⟩
theorem part108to132 : RegionTag forest book 11 flagR c1100 108 24 := tagJoin part108to120 part120to132
theorem part132to144 : RegionTag forest book 11 flagR c1100 132 12 := ⟨by decide +kernel⟩
theorem part144to156 : RegionTag forest book 11 flagR c1100 144 12 := ⟨by decide +kernel⟩
theorem part132to156 : RegionTag forest book 11 flagR c1100 132 24 := tagJoin part132to144 part144to156
theorem part108to156 : RegionTag forest book 11 flagR c1100 108 48 := tagJoin part108to132 part132to156
theorem part72to156 : RegionTag forest book 11 flagR c1100 72 84 := tagJoin part72to108 part108to156
theorem part0to156 : RegionTag forest book 11 flagR c1100 0 156 := tagJoin part0to72 part72to156
theorem part156to168 : RegionTag forest book 11 flagR c1100 156 12 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 11 flagR c1100 168 12 := ⟨by decide +kernel⟩
theorem part180to192 : RegionTag forest book 11 flagR c1100 180 12 := ⟨by decide +kernel⟩
theorem part168to192 : RegionTag forest book 11 flagR c1100 168 24 := tagJoin part168to180 part180to192
theorem part156to192 : RegionTag forest book 11 flagR c1100 156 36 := tagJoin part156to168 part168to192
theorem part192to204 : RegionTag forest book 11 flagR c1100 192 12 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 11 flagR c1100 204 12 := ⟨by decide +kernel⟩
theorem part192to216 : RegionTag forest book 11 flagR c1100 192 24 := tagJoin part192to204 part204to216
theorem part216to228 : RegionTag forest book 11 flagR c1100 216 12 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 11 flagR c1100 228 12 := ⟨by decide +kernel⟩
theorem part216to240 : RegionTag forest book 11 flagR c1100 216 24 := tagJoin part216to228 part228to240
theorem part192to240 : RegionTag forest book 11 flagR c1100 192 48 := tagJoin part192to216 part216to240
theorem part156to240 : RegionTag forest book 11 flagR c1100 156 84 := tagJoin part156to192 part192to240
theorem part240to252 : RegionTag forest book 11 flagR c1100 240 12 := ⟨by decide +kernel⟩
theorem part252to264 : RegionTag forest book 11 flagR c1100 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 11 flagR c1100 264 12 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 11 flagR c1100 252 24 := tagJoin part252to264 part264to276
theorem part240to276 : RegionTag forest book 11 flagR c1100 240 36 := tagJoin part240to252 part252to276
theorem part276to288 : RegionTag forest book 11 flagR c1100 276 12 := ⟨by decide +kernel⟩
theorem part288to300 : RegionTag forest book 11 flagR c1100 288 12 := ⟨by decide +kernel⟩
theorem part276to300 : RegionTag forest book 11 flagR c1100 276 24 := tagJoin part276to288 part288to300
theorem part300to312 : RegionTag forest book 11 flagR c1100 300 12 := ⟨by decide +kernel⟩
theorem part312to320 : RegionTag forest book 11 flagR c1100 312 8 := ⟨by decide +kernel⟩
theorem part300to320 : RegionTag forest book 11 flagR c1100 300 20 := tagJoin part300to312 part312to320
theorem part276to320 : RegionTag forest book 11 flagR c1100 276 44 := tagJoin part276to300 part300to320
theorem part240to320 : RegionTag forest book 11 flagR c1100 240 80 := tagJoin part240to276 part276to320
theorem part156to320 : RegionTag forest book 11 flagR c1100 156 164 := tagJoin part156to240 part240to320
theorem part0to320 : RegionTag forest book 11 flagR c1100 0 320 := tagJoin part0to156 part156to320

theorem complete : Complete forest book 11 paymentL paymentR flagL flagR c1100 :=
  tagFinish colsCount clean funds okforest part0to320

end EdenSix.Rk11000
#print axioms EdenSix.Rk11000.complete
