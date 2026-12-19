import S6Tag
import S6Forestk06000
import S6Raw0600

namespace EdenSix.Rk06000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0600.length = 300 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest719 : LeftTag (leftPass book paymentL 6 flagL) branchforest719 := ⟨by decide +kernel⟩
theorem okbranchforest832 : LeftTag (leftPass book paymentL 6 flagL) branchforest832 := ⟨by decide +kernel⟩
theorem okbranchforest833 : LeftTag (leftPass book paymentL 6 flagL) branchforest833 := tagTree (k:=7436) okbranchforest719 okbranchforest832
theorem okbranchforest877 : LeftTag (leftPass book paymentL 6 flagL) branchforest877 := ⟨by decide +kernel⟩
theorem okbranchforest1005 : LeftTag (leftPass book paymentL 6 flagL) branchforest1005 := ⟨by decide +kernel⟩
theorem okbranchforest1006 : LeftTag (leftPass book paymentL 6 flagL) branchforest1006 := tagTree (k:=13551) okbranchforest877 okbranchforest1005
theorem okbranchforest1007 : LeftTag (leftPass book paymentL 6 flagL) branchforest1007 := tagTree (k:=8667) okbranchforest833 okbranchforest1006
theorem okbranchforest1044 : LeftTag (leftPass book paymentL 6 flagL) branchforest1044 := ⟨by decide +kernel⟩
theorem okbranchforest1056 : LeftTag (leftPass book paymentL 6 flagL) branchforest1056 := ⟨by decide +kernel⟩
theorem okbranchforest1057 : LeftTag (leftPass book paymentL 6 flagL) branchforest1057 := tagTree (k:=2005) okbranchforest1044 okbranchforest1056
theorem okbranchforest1058 : LeftTag (leftPass book paymentL 6 flagL) branchforest1058 := ⟨by decide +kernel⟩
theorem okbranchforest1059 : LeftTag (leftPass book paymentL 6 flagL) branchforest1059 := ⟨by decide +kernel⟩
theorem okbranchforest1060 : LeftTag (leftPass book paymentL 6 flagL) branchforest1060 := tagTree (k:=1388) okbranchforest1058 okbranchforest1059
theorem okbranchforest1061 : LeftTag (leftPass book paymentL 6 flagL) branchforest1061 := tagTree (k:=14785) okbranchforest1057 okbranchforest1060
theorem okbranchforest1062 : LeftTag (leftPass book paymentL 6 flagL) branchforest1062 := tagTree (k:=24064) okbranchforest1007 okbranchforest1061
theorem okforest : LeftTag (leftPass book paymentL 6 flagL) forest := tagShift (k:=39) okbranchforest1062
theorem part0to12 : RegionTag forest book 6 flagR c0600 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 6 flagR c0600 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 6 flagR c0600 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 6 flagR c0600 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 6 flagR c0600 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 6 flagR c0600 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 6 flagR c0600 48 12 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 6 flagR c0600 60 12 := ⟨by decide +kernel⟩
theorem part48to72 : RegionTag forest book 6 flagR c0600 48 24 := tagJoin part48to60 part60to72
theorem part36to72 : RegionTag forest book 6 flagR c0600 36 36 := tagJoin part36to48 part48to72
theorem part0to72 : RegionTag forest book 6 flagR c0600 0 72 := tagJoin part0to36 part36to72
theorem part72to84 : RegionTag forest book 6 flagR c0600 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 6 flagR c0600 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 6 flagR c0600 96 12 := ⟨by decide +kernel⟩
theorem part84to108 : RegionTag forest book 6 flagR c0600 84 24 := tagJoin part84to96 part96to108
theorem part72to108 : RegionTag forest book 6 flagR c0600 72 36 := tagJoin part72to84 part84to108
theorem part108to120 : RegionTag forest book 6 flagR c0600 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 6 flagR c0600 120 12 := ⟨by decide +kernel⟩
theorem part132to144 : RegionTag forest book 6 flagR c0600 132 12 := ⟨by decide +kernel⟩
theorem part120to144 : RegionTag forest book 6 flagR c0600 120 24 := tagJoin part120to132 part132to144
theorem part108to144 : RegionTag forest book 6 flagR c0600 108 36 := tagJoin part108to120 part120to144
theorem part72to144 : RegionTag forest book 6 flagR c0600 72 72 := tagJoin part72to108 part108to144
theorem part0to144 : RegionTag forest book 6 flagR c0600 0 144 := tagJoin part0to72 part72to144
theorem part144to156 : RegionTag forest book 6 flagR c0600 144 12 := ⟨by decide +kernel⟩
theorem part156to168 : RegionTag forest book 6 flagR c0600 156 12 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 6 flagR c0600 168 12 := ⟨by decide +kernel⟩
theorem part156to180 : RegionTag forest book 6 flagR c0600 156 24 := tagJoin part156to168 part168to180
theorem part144to180 : RegionTag forest book 6 flagR c0600 144 36 := tagJoin part144to156 part156to180
theorem part180to192 : RegionTag forest book 6 flagR c0600 180 12 := ⟨by decide +kernel⟩
theorem part192to204 : RegionTag forest book 6 flagR c0600 192 12 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 6 flagR c0600 204 12 := ⟨by decide +kernel⟩
theorem part192to216 : RegionTag forest book 6 flagR c0600 192 24 := tagJoin part192to204 part204to216
theorem part180to216 : RegionTag forest book 6 flagR c0600 180 36 := tagJoin part180to192 part192to216
theorem part144to216 : RegionTag forest book 6 flagR c0600 144 72 := tagJoin part144to180 part180to216
theorem part216to228 : RegionTag forest book 6 flagR c0600 216 12 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 6 flagR c0600 228 12 := ⟨by decide +kernel⟩
theorem part240to252 : RegionTag forest book 6 flagR c0600 240 12 := ⟨by decide +kernel⟩
theorem part228to252 : RegionTag forest book 6 flagR c0600 228 24 := tagJoin part228to240 part240to252
theorem part216to252 : RegionTag forest book 6 flagR c0600 216 36 := tagJoin part216to228 part228to252
theorem part252to264 : RegionTag forest book 6 flagR c0600 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 6 flagR c0600 264 12 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 6 flagR c0600 252 24 := tagJoin part252to264 part264to276
theorem part276to288 : RegionTag forest book 6 flagR c0600 276 12 := ⟨by decide +kernel⟩
theorem part288to300 : RegionTag forest book 6 flagR c0600 288 12 := ⟨by decide +kernel⟩
theorem part276to300 : RegionTag forest book 6 flagR c0600 276 24 := tagJoin part276to288 part288to300
theorem part252to300 : RegionTag forest book 6 flagR c0600 252 48 := tagJoin part252to276 part276to300
theorem part216to300 : RegionTag forest book 6 flagR c0600 216 84 := tagJoin part216to252 part252to300
theorem part144to300 : RegionTag forest book 6 flagR c0600 144 156 := tagJoin part144to216 part216to300
theorem part0to300 : RegionTag forest book 6 flagR c0600 0 300 := tagJoin part0to144 part144to300

theorem complete : Complete forest book 6 paymentL paymentR flagL flagR c0600 :=
  tagFinish colsCount clean funds okforest part0to300

end EdenSix.Rk06000
#print axioms EdenSix.Rk06000.complete
