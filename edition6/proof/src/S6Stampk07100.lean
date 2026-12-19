import S6Tag
import S6Forestk07100
import S6Raw0710

namespace EdenSix.Rk07100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0710.length = 304 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest763 : LeftTag (leftPass book paymentL 7 flagL) branchforest763 := ⟨by decide +kernel⟩
theorem okbranchforest883 : LeftTag (leftPass book paymentL 7 flagL) branchforest883 := ⟨by decide +kernel⟩
theorem okbranchforest884 : LeftTag (leftPass book paymentL 7 flagL) branchforest884 := tagTree (k:=7436) okbranchforest763 okbranchforest883
theorem okbranchforest927 : LeftTag (leftPass book paymentL 7 flagL) branchforest927 := ⟨by decide +kernel⟩
theorem okbranchforest1056 : LeftTag (leftPass book paymentL 7 flagL) branchforest1056 := ⟨by decide +kernel⟩
theorem okbranchforest1057 : LeftTag (leftPass book paymentL 7 flagL) branchforest1057 := tagTree (k:=13551) okbranchforest927 okbranchforest1056
theorem okbranchforest1058 : LeftTag (leftPass book paymentL 7 flagL) branchforest1058 := tagTree (k:=8667) okbranchforest884 okbranchforest1057
theorem okbranchforest1096 : LeftTag (leftPass book paymentL 7 flagL) branchforest1096 := ⟨by decide +kernel⟩
theorem okbranchforest1108 : LeftTag (leftPass book paymentL 7 flagL) branchforest1108 := ⟨by decide +kernel⟩
theorem okbranchforest1109 : LeftTag (leftPass book paymentL 7 flagL) branchforest1109 := tagTree (k:=2005) okbranchforest1096 okbranchforest1108
theorem okbranchforest1110 : LeftTag (leftPass book paymentL 7 flagL) branchforest1110 := ⟨by decide +kernel⟩
theorem okbranchforest1111 : LeftTag (leftPass book paymentL 7 flagL) branchforest1111 := ⟨by decide +kernel⟩
theorem okbranchforest1112 : LeftTag (leftPass book paymentL 7 flagL) branchforest1112 := tagTree (k:=1388) okbranchforest1110 okbranchforest1111
theorem okbranchforest1113 : LeftTag (leftPass book paymentL 7 flagL) branchforest1113 := tagTree (k:=14785) okbranchforest1109 okbranchforest1112
theorem okbranchforest1114 : LeftTag (leftPass book paymentL 7 flagL) branchforest1114 := tagTree (k:=24064) okbranchforest1058 okbranchforest1113
theorem okforest : LeftTag (leftPass book paymentL 7 flagL) forest := tagShift (k:=39) okbranchforest1114
theorem part0to12 : RegionTag forest book 7 flagR c0710 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 7 flagR c0710 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 7 flagR c0710 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 7 flagR c0710 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 7 flagR c0710 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 7 flagR c0710 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 7 flagR c0710 48 12 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 7 flagR c0710 60 12 := ⟨by decide +kernel⟩
theorem part48to72 : RegionTag forest book 7 flagR c0710 48 24 := tagJoin part48to60 part60to72
theorem part36to72 : RegionTag forest book 7 flagR c0710 36 36 := tagJoin part36to48 part48to72
theorem part0to72 : RegionTag forest book 7 flagR c0710 0 72 := tagJoin part0to36 part36to72
theorem part72to84 : RegionTag forest book 7 flagR c0710 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 7 flagR c0710 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 7 flagR c0710 96 12 := ⟨by decide +kernel⟩
theorem part84to108 : RegionTag forest book 7 flagR c0710 84 24 := tagJoin part84to96 part96to108
theorem part72to108 : RegionTag forest book 7 flagR c0710 72 36 := tagJoin part72to84 part84to108
theorem part108to120 : RegionTag forest book 7 flagR c0710 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 7 flagR c0710 120 12 := ⟨by decide +kernel⟩
theorem part108to132 : RegionTag forest book 7 flagR c0710 108 24 := tagJoin part108to120 part120to132
theorem part132to144 : RegionTag forest book 7 flagR c0710 132 12 := ⟨by decide +kernel⟩
theorem part144to156 : RegionTag forest book 7 flagR c0710 144 12 := ⟨by decide +kernel⟩
theorem part132to156 : RegionTag forest book 7 flagR c0710 132 24 := tagJoin part132to144 part144to156
theorem part108to156 : RegionTag forest book 7 flagR c0710 108 48 := tagJoin part108to132 part132to156
theorem part72to156 : RegionTag forest book 7 flagR c0710 72 84 := tagJoin part72to108 part108to156
theorem part0to156 : RegionTag forest book 7 flagR c0710 0 156 := tagJoin part0to72 part72to156
theorem part156to168 : RegionTag forest book 7 flagR c0710 156 12 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 7 flagR c0710 168 12 := ⟨by decide +kernel⟩
theorem part180to192 : RegionTag forest book 7 flagR c0710 180 12 := ⟨by decide +kernel⟩
theorem part168to192 : RegionTag forest book 7 flagR c0710 168 24 := tagJoin part168to180 part180to192
theorem part156to192 : RegionTag forest book 7 flagR c0710 156 36 := tagJoin part156to168 part168to192
theorem part192to204 : RegionTag forest book 7 flagR c0710 192 12 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 7 flagR c0710 204 12 := ⟨by decide +kernel⟩
theorem part216to228 : RegionTag forest book 7 flagR c0710 216 12 := ⟨by decide +kernel⟩
theorem part204to228 : RegionTag forest book 7 flagR c0710 204 24 := tagJoin part204to216 part216to228
theorem part192to228 : RegionTag forest book 7 flagR c0710 192 36 := tagJoin part192to204 part204to228
theorem part156to228 : RegionTag forest book 7 flagR c0710 156 72 := tagJoin part156to192 part192to228
theorem part228to240 : RegionTag forest book 7 flagR c0710 228 12 := ⟨by decide +kernel⟩
theorem part240to252 : RegionTag forest book 7 flagR c0710 240 12 := ⟨by decide +kernel⟩
theorem part252to264 : RegionTag forest book 7 flagR c0710 252 12 := ⟨by decide +kernel⟩
theorem part240to264 : RegionTag forest book 7 flagR c0710 240 24 := tagJoin part240to252 part252to264
theorem part228to264 : RegionTag forest book 7 flagR c0710 228 36 := tagJoin part228to240 part240to264
theorem part264to276 : RegionTag forest book 7 flagR c0710 264 12 := ⟨by decide +kernel⟩
theorem part276to288 : RegionTag forest book 7 flagR c0710 276 12 := ⟨by decide +kernel⟩
theorem part264to288 : RegionTag forest book 7 flagR c0710 264 24 := tagJoin part264to276 part276to288
theorem part288to300 : RegionTag forest book 7 flagR c0710 288 12 := ⟨by decide +kernel⟩
theorem part300to304 : RegionTag forest book 7 flagR c0710 300 4 := ⟨by decide +kernel⟩
theorem part288to304 : RegionTag forest book 7 flagR c0710 288 16 := tagJoin part288to300 part300to304
theorem part264to304 : RegionTag forest book 7 flagR c0710 264 40 := tagJoin part264to288 part288to304
theorem part228to304 : RegionTag forest book 7 flagR c0710 228 76 := tagJoin part228to264 part264to304
theorem part156to304 : RegionTag forest book 7 flagR c0710 156 148 := tagJoin part156to228 part228to304
theorem part0to304 : RegionTag forest book 7 flagR c0710 0 304 := tagJoin part0to156 part156to304

theorem complete : Complete forest book 7 paymentL paymentR flagL flagR c0710 :=
  tagFinish colsCount clean funds okforest part0to304

end EdenSix.Rk07100
#print axioms EdenSix.Rk07100.complete
