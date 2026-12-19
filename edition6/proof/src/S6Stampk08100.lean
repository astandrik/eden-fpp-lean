import S6Tag
import S6Forestk08100
import S6Raw0810

namespace EdenSix.Rk08100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0810.length = 308 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest759 : LeftTag (leftPass book paymentL 8 flagL) branchforest759 := ⟨by decide +kernel⟩
theorem okbranchforest878 : LeftTag (leftPass book paymentL 8 flagL) branchforest878 := ⟨by decide +kernel⟩
theorem okbranchforest879 : LeftTag (leftPass book paymentL 8 flagL) branchforest879 := tagTree (k:=7436) okbranchforest759 okbranchforest878
theorem okbranchforest923 : LeftTag (leftPass book paymentL 8 flagL) branchforest923 := ⟨by decide +kernel⟩
theorem okbranchforest1052 : LeftTag (leftPass book paymentL 8 flagL) branchforest1052 := ⟨by decide +kernel⟩
theorem okbranchforest1053 : LeftTag (leftPass book paymentL 8 flagL) branchforest1053 := tagTree (k:=13551) okbranchforest923 okbranchforest1052
theorem okbranchforest1054 : LeftTag (leftPass book paymentL 8 flagL) branchforest1054 := tagTree (k:=8667) okbranchforest879 okbranchforest1053
theorem okbranchforest1094 : LeftTag (leftPass book paymentL 8 flagL) branchforest1094 := ⟨by decide +kernel⟩
theorem okbranchforest1106 : LeftTag (leftPass book paymentL 8 flagL) branchforest1106 := ⟨by decide +kernel⟩
theorem okbranchforest1107 : LeftTag (leftPass book paymentL 8 flagL) branchforest1107 := tagTree (k:=2005) okbranchforest1094 okbranchforest1106
theorem okbranchforest1108 : LeftTag (leftPass book paymentL 8 flagL) branchforest1108 := ⟨by decide +kernel⟩
theorem okbranchforest1109 : LeftTag (leftPass book paymentL 8 flagL) branchforest1109 := ⟨by decide +kernel⟩
theorem okbranchforest1110 : LeftTag (leftPass book paymentL 8 flagL) branchforest1110 := tagTree (k:=1388) okbranchforest1108 okbranchforest1109
theorem okbranchforest1111 : LeftTag (leftPass book paymentL 8 flagL) branchforest1111 := tagTree (k:=14785) okbranchforest1107 okbranchforest1110
theorem okbranchforest1112 : LeftTag (leftPass book paymentL 8 flagL) branchforest1112 := tagTree (k:=24064) okbranchforest1054 okbranchforest1111
theorem okforest : LeftTag (leftPass book paymentL 8 flagL) forest := tagShift (k:=39) okbranchforest1112
theorem part0to12 : RegionTag forest book 8 flagR c0810 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 8 flagR c0810 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 8 flagR c0810 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 8 flagR c0810 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 8 flagR c0810 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 8 flagR c0810 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 8 flagR c0810 48 12 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 8 flagR c0810 60 12 := ⟨by decide +kernel⟩
theorem part48to72 : RegionTag forest book 8 flagR c0810 48 24 := tagJoin part48to60 part60to72
theorem part36to72 : RegionTag forest book 8 flagR c0810 36 36 := tagJoin part36to48 part48to72
theorem part0to72 : RegionTag forest book 8 flagR c0810 0 72 := tagJoin part0to36 part36to72
theorem part72to84 : RegionTag forest book 8 flagR c0810 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 8 flagR c0810 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 8 flagR c0810 96 12 := ⟨by decide +kernel⟩
theorem part84to108 : RegionTag forest book 8 flagR c0810 84 24 := tagJoin part84to96 part96to108
theorem part72to108 : RegionTag forest book 8 flagR c0810 72 36 := tagJoin part72to84 part84to108
theorem part108to120 : RegionTag forest book 8 flagR c0810 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 8 flagR c0810 120 12 := ⟨by decide +kernel⟩
theorem part108to132 : RegionTag forest book 8 flagR c0810 108 24 := tagJoin part108to120 part120to132
theorem part132to144 : RegionTag forest book 8 flagR c0810 132 12 := ⟨by decide +kernel⟩
theorem part144to156 : RegionTag forest book 8 flagR c0810 144 12 := ⟨by decide +kernel⟩
theorem part132to156 : RegionTag forest book 8 flagR c0810 132 24 := tagJoin part132to144 part144to156
theorem part108to156 : RegionTag forest book 8 flagR c0810 108 48 := tagJoin part108to132 part132to156
theorem part72to156 : RegionTag forest book 8 flagR c0810 72 84 := tagJoin part72to108 part108to156
theorem part0to156 : RegionTag forest book 8 flagR c0810 0 156 := tagJoin part0to72 part72to156
theorem part156to168 : RegionTag forest book 8 flagR c0810 156 12 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 8 flagR c0810 168 12 := ⟨by decide +kernel⟩
theorem part180to192 : RegionTag forest book 8 flagR c0810 180 12 := ⟨by decide +kernel⟩
theorem part168to192 : RegionTag forest book 8 flagR c0810 168 24 := tagJoin part168to180 part180to192
theorem part156to192 : RegionTag forest book 8 flagR c0810 156 36 := tagJoin part156to168 part168to192
theorem part192to204 : RegionTag forest book 8 flagR c0810 192 12 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 8 flagR c0810 204 12 := ⟨by decide +kernel⟩
theorem part216to228 : RegionTag forest book 8 flagR c0810 216 12 := ⟨by decide +kernel⟩
theorem part204to228 : RegionTag forest book 8 flagR c0810 204 24 := tagJoin part204to216 part216to228
theorem part192to228 : RegionTag forest book 8 flagR c0810 192 36 := tagJoin part192to204 part204to228
theorem part156to228 : RegionTag forest book 8 flagR c0810 156 72 := tagJoin part156to192 part192to228
theorem part228to240 : RegionTag forest book 8 flagR c0810 228 12 := ⟨by decide +kernel⟩
theorem part240to252 : RegionTag forest book 8 flagR c0810 240 12 := ⟨by decide +kernel⟩
theorem part252to264 : RegionTag forest book 8 flagR c0810 252 12 := ⟨by decide +kernel⟩
theorem part240to264 : RegionTag forest book 8 flagR c0810 240 24 := tagJoin part240to252 part252to264
theorem part228to264 : RegionTag forest book 8 flagR c0810 228 36 := tagJoin part228to240 part240to264
theorem part264to276 : RegionTag forest book 8 flagR c0810 264 12 := ⟨by decide +kernel⟩
theorem part276to288 : RegionTag forest book 8 flagR c0810 276 12 := ⟨by decide +kernel⟩
theorem part264to288 : RegionTag forest book 8 flagR c0810 264 24 := tagJoin part264to276 part276to288
theorem part288to300 : RegionTag forest book 8 flagR c0810 288 12 := ⟨by decide +kernel⟩
theorem part300to308 : RegionTag forest book 8 flagR c0810 300 8 := ⟨by decide +kernel⟩
theorem part288to308 : RegionTag forest book 8 flagR c0810 288 20 := tagJoin part288to300 part300to308
theorem part264to308 : RegionTag forest book 8 flagR c0810 264 44 := tagJoin part264to288 part288to308
theorem part228to308 : RegionTag forest book 8 flagR c0810 228 80 := tagJoin part228to264 part264to308
theorem part156to308 : RegionTag forest book 8 flagR c0810 156 152 := tagJoin part156to228 part228to308
theorem part0to308 : RegionTag forest book 8 flagR c0810 0 308 := tagJoin part0to156 part156to308

theorem complete : Complete forest book 8 paymentL paymentR flagL flagR c0810 :=
  tagFinish colsCount clean funds okforest part0to308

end EdenSix.Rk08100
#print axioms EdenSix.Rk08100.complete
