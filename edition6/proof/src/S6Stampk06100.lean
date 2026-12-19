import S6Tag
import S6Forestk06100
import S6Raw0610

namespace EdenSix.Rk06100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0610.length = 300 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest759 : LeftTag (leftPass book paymentL 6 flagL) branchforest759 := ⟨by decide +kernel⟩
theorem okbranchforest878 : LeftTag (leftPass book paymentL 6 flagL) branchforest878 := ⟨by decide +kernel⟩
theorem okbranchforest879 : LeftTag (leftPass book paymentL 6 flagL) branchforest879 := tagTree (k:=7436) okbranchforest759 okbranchforest878
theorem okbranchforest923 : LeftTag (leftPass book paymentL 6 flagL) branchforest923 := ⟨by decide +kernel⟩
theorem okbranchforest1052 : LeftTag (leftPass book paymentL 6 flagL) branchforest1052 := ⟨by decide +kernel⟩
theorem okbranchforest1053 : LeftTag (leftPass book paymentL 6 flagL) branchforest1053 := tagTree (k:=13551) okbranchforest923 okbranchforest1052
theorem okbranchforest1054 : LeftTag (leftPass book paymentL 6 flagL) branchforest1054 := tagTree (k:=8667) okbranchforest879 okbranchforest1053
theorem okbranchforest1094 : LeftTag (leftPass book paymentL 6 flagL) branchforest1094 := ⟨by decide +kernel⟩
theorem okbranchforest1106 : LeftTag (leftPass book paymentL 6 flagL) branchforest1106 := ⟨by decide +kernel⟩
theorem okbranchforest1107 : LeftTag (leftPass book paymentL 6 flagL) branchforest1107 := tagTree (k:=2005) okbranchforest1094 okbranchforest1106
theorem okbranchforest1108 : LeftTag (leftPass book paymentL 6 flagL) branchforest1108 := ⟨by decide +kernel⟩
theorem okbranchforest1109 : LeftTag (leftPass book paymentL 6 flagL) branchforest1109 := ⟨by decide +kernel⟩
theorem okbranchforest1110 : LeftTag (leftPass book paymentL 6 flagL) branchforest1110 := tagTree (k:=1388) okbranchforest1108 okbranchforest1109
theorem okbranchforest1111 : LeftTag (leftPass book paymentL 6 flagL) branchforest1111 := tagTree (k:=14785) okbranchforest1107 okbranchforest1110
theorem okbranchforest1112 : LeftTag (leftPass book paymentL 6 flagL) branchforest1112 := tagTree (k:=24064) okbranchforest1054 okbranchforest1111
theorem okforest : LeftTag (leftPass book paymentL 6 flagL) forest := tagShift (k:=39) okbranchforest1112
theorem part0to12 : RegionTag forest book 6 flagR c0610 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 6 flagR c0610 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 6 flagR c0610 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 6 flagR c0610 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 6 flagR c0610 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 6 flagR c0610 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 6 flagR c0610 48 12 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 6 flagR c0610 60 12 := ⟨by decide +kernel⟩
theorem part48to72 : RegionTag forest book 6 flagR c0610 48 24 := tagJoin part48to60 part60to72
theorem part36to72 : RegionTag forest book 6 flagR c0610 36 36 := tagJoin part36to48 part48to72
theorem part0to72 : RegionTag forest book 6 flagR c0610 0 72 := tagJoin part0to36 part36to72
theorem part72to84 : RegionTag forest book 6 flagR c0610 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 6 flagR c0610 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 6 flagR c0610 96 12 := ⟨by decide +kernel⟩
theorem part84to108 : RegionTag forest book 6 flagR c0610 84 24 := tagJoin part84to96 part96to108
theorem part72to108 : RegionTag forest book 6 flagR c0610 72 36 := tagJoin part72to84 part84to108
theorem part108to120 : RegionTag forest book 6 flagR c0610 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 6 flagR c0610 120 12 := ⟨by decide +kernel⟩
theorem part132to144 : RegionTag forest book 6 flagR c0610 132 12 := ⟨by decide +kernel⟩
theorem part120to144 : RegionTag forest book 6 flagR c0610 120 24 := tagJoin part120to132 part132to144
theorem part108to144 : RegionTag forest book 6 flagR c0610 108 36 := tagJoin part108to120 part120to144
theorem part72to144 : RegionTag forest book 6 flagR c0610 72 72 := tagJoin part72to108 part108to144
theorem part0to144 : RegionTag forest book 6 flagR c0610 0 144 := tagJoin part0to72 part72to144
theorem part144to156 : RegionTag forest book 6 flagR c0610 144 12 := ⟨by decide +kernel⟩
theorem part156to168 : RegionTag forest book 6 flagR c0610 156 12 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 6 flagR c0610 168 12 := ⟨by decide +kernel⟩
theorem part156to180 : RegionTag forest book 6 flagR c0610 156 24 := tagJoin part156to168 part168to180
theorem part144to180 : RegionTag forest book 6 flagR c0610 144 36 := tagJoin part144to156 part156to180
theorem part180to192 : RegionTag forest book 6 flagR c0610 180 12 := ⟨by decide +kernel⟩
theorem part192to204 : RegionTag forest book 6 flagR c0610 192 12 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 6 flagR c0610 204 12 := ⟨by decide +kernel⟩
theorem part192to216 : RegionTag forest book 6 flagR c0610 192 24 := tagJoin part192to204 part204to216
theorem part180to216 : RegionTag forest book 6 flagR c0610 180 36 := tagJoin part180to192 part192to216
theorem part144to216 : RegionTag forest book 6 flagR c0610 144 72 := tagJoin part144to180 part180to216
theorem part216to228 : RegionTag forest book 6 flagR c0610 216 12 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 6 flagR c0610 228 12 := ⟨by decide +kernel⟩
theorem part240to252 : RegionTag forest book 6 flagR c0610 240 12 := ⟨by decide +kernel⟩
theorem part228to252 : RegionTag forest book 6 flagR c0610 228 24 := tagJoin part228to240 part240to252
theorem part216to252 : RegionTag forest book 6 flagR c0610 216 36 := tagJoin part216to228 part228to252
theorem part252to264 : RegionTag forest book 6 flagR c0610 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 6 flagR c0610 264 12 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 6 flagR c0610 252 24 := tagJoin part252to264 part264to276
theorem part276to288 : RegionTag forest book 6 flagR c0610 276 12 := ⟨by decide +kernel⟩
theorem part288to300 : RegionTag forest book 6 flagR c0610 288 12 := ⟨by decide +kernel⟩
theorem part276to300 : RegionTag forest book 6 flagR c0610 276 24 := tagJoin part276to288 part288to300
theorem part252to300 : RegionTag forest book 6 flagR c0610 252 48 := tagJoin part252to276 part276to300
theorem part216to300 : RegionTag forest book 6 flagR c0610 216 84 := tagJoin part216to252 part252to300
theorem part144to300 : RegionTag forest book 6 flagR c0610 144 156 := tagJoin part144to216 part216to300
theorem part0to300 : RegionTag forest book 6 flagR c0610 0 300 := tagJoin part0to144 part144to300

theorem complete : Complete forest book 6 paymentL paymentR flagL flagR c0610 :=
  tagFinish colsCount clean funds okforest part0to300

end EdenSix.Rk06100
#print axioms EdenSix.Rk06100.complete
