import S6Tag
import S6Forestk05200
import S6Raw0520

namespace EdenSix.Rk05200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0520.length = 296 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest725 : LeftTag (leftPass book paymentL 5 flagL) branchforest725 := ⟨by decide +kernel⟩
theorem okbranchforest839 : LeftTag (leftPass book paymentL 5 flagL) branchforest839 := ⟨by decide +kernel⟩
theorem okbranchforest840 : LeftTag (leftPass book paymentL 5 flagL) branchforest840 := tagTree (k:=7436) okbranchforest725 okbranchforest839
theorem okbranchforest884 : LeftTag (leftPass book paymentL 5 flagL) branchforest884 := ⟨by decide +kernel⟩
theorem okbranchforest1012 : LeftTag (leftPass book paymentL 5 flagL) branchforest1012 := ⟨by decide +kernel⟩
theorem okbranchforest1013 : LeftTag (leftPass book paymentL 5 flagL) branchforest1013 := tagTree (k:=13551) okbranchforest884 okbranchforest1012
theorem okbranchforest1014 : LeftTag (leftPass book paymentL 5 flagL) branchforest1014 := tagTree (k:=8666) okbranchforest840 okbranchforest1013
theorem okbranchforest1044 : LeftTag (leftPass book paymentL 5 flagL) branchforest1044 := ⟨by decide +kernel⟩
theorem okbranchforest1063 : LeftTag (leftPass book paymentL 5 flagL) branchforest1063 := ⟨by decide +kernel⟩
theorem okbranchforest1064 : LeftTag (leftPass book paymentL 5 flagL) branchforest1064 := tagTree (k:=1861) okbranchforest1044 okbranchforest1063
theorem okbranchforest1065 : LeftTag (leftPass book paymentL 5 flagL) branchforest1065 := ⟨by decide +kernel⟩
theorem okbranchforest1066 : LeftTag (leftPass book paymentL 5 flagL) branchforest1066 := ⟨by decide +kernel⟩
theorem okbranchforest1067 : LeftTag (leftPass book paymentL 5 flagL) branchforest1067 := tagTree (k:=1383) okbranchforest1065 okbranchforest1066
theorem okbranchforest1068 : LeftTag (leftPass book paymentL 5 flagL) branchforest1068 := tagTree (k:=14785) okbranchforest1064 okbranchforest1067
theorem okbranchforest1069 : LeftTag (leftPass book paymentL 5 flagL) branchforest1069 := tagTree (k:=24063) okbranchforest1014 okbranchforest1068
theorem okforest : LeftTag (leftPass book paymentL 5 flagL) forest := tagShift (k:=39) okbranchforest1069
theorem part0to12 : RegionTag forest book 5 flagR c0520 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 5 flagR c0520 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 5 flagR c0520 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 5 flagR c0520 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 5 flagR c0520 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 5 flagR c0520 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 5 flagR c0520 48 12 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 5 flagR c0520 60 12 := ⟨by decide +kernel⟩
theorem part48to72 : RegionTag forest book 5 flagR c0520 48 24 := tagJoin part48to60 part60to72
theorem part36to72 : RegionTag forest book 5 flagR c0520 36 36 := tagJoin part36to48 part48to72
theorem part0to72 : RegionTag forest book 5 flagR c0520 0 72 := tagJoin part0to36 part36to72
theorem part72to84 : RegionTag forest book 5 flagR c0520 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 5 flagR c0520 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 5 flagR c0520 96 12 := ⟨by decide +kernel⟩
theorem part84to108 : RegionTag forest book 5 flagR c0520 84 24 := tagJoin part84to96 part96to108
theorem part72to108 : RegionTag forest book 5 flagR c0520 72 36 := tagJoin part72to84 part84to108
theorem part108to120 : RegionTag forest book 5 flagR c0520 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 5 flagR c0520 120 12 := ⟨by decide +kernel⟩
theorem part132to144 : RegionTag forest book 5 flagR c0520 132 12 := ⟨by decide +kernel⟩
theorem part120to144 : RegionTag forest book 5 flagR c0520 120 24 := tagJoin part120to132 part132to144
theorem part108to144 : RegionTag forest book 5 flagR c0520 108 36 := tagJoin part108to120 part120to144
theorem part72to144 : RegionTag forest book 5 flagR c0520 72 72 := tagJoin part72to108 part108to144
theorem part0to144 : RegionTag forest book 5 flagR c0520 0 144 := tagJoin part0to72 part72to144
theorem part144to156 : RegionTag forest book 5 flagR c0520 144 12 := ⟨by decide +kernel⟩
theorem part156to168 : RegionTag forest book 5 flagR c0520 156 12 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 5 flagR c0520 168 12 := ⟨by decide +kernel⟩
theorem part156to180 : RegionTag forest book 5 flagR c0520 156 24 := tagJoin part156to168 part168to180
theorem part144to180 : RegionTag forest book 5 flagR c0520 144 36 := tagJoin part144to156 part156to180
theorem part180to192 : RegionTag forest book 5 flagR c0520 180 12 := ⟨by decide +kernel⟩
theorem part192to204 : RegionTag forest book 5 flagR c0520 192 12 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 5 flagR c0520 204 12 := ⟨by decide +kernel⟩
theorem part192to216 : RegionTag forest book 5 flagR c0520 192 24 := tagJoin part192to204 part204to216
theorem part180to216 : RegionTag forest book 5 flagR c0520 180 36 := tagJoin part180to192 part192to216
theorem part144to216 : RegionTag forest book 5 flagR c0520 144 72 := tagJoin part144to180 part180to216
theorem part216to228 : RegionTag forest book 5 flagR c0520 216 12 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 5 flagR c0520 228 12 := ⟨by decide +kernel⟩
theorem part240to252 : RegionTag forest book 5 flagR c0520 240 12 := ⟨by decide +kernel⟩
theorem part228to252 : RegionTag forest book 5 flagR c0520 228 24 := tagJoin part228to240 part240to252
theorem part216to252 : RegionTag forest book 5 flagR c0520 216 36 := tagJoin part216to228 part228to252
theorem part252to264 : RegionTag forest book 5 flagR c0520 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 5 flagR c0520 264 12 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 5 flagR c0520 252 24 := tagJoin part252to264 part264to276
theorem part276to288 : RegionTag forest book 5 flagR c0520 276 12 := ⟨by decide +kernel⟩
theorem part288to296 : RegionTag forest book 5 flagR c0520 288 8 := ⟨by decide +kernel⟩
theorem part276to296 : RegionTag forest book 5 flagR c0520 276 20 := tagJoin part276to288 part288to296
theorem part252to296 : RegionTag forest book 5 flagR c0520 252 44 := tagJoin part252to276 part276to296
theorem part216to296 : RegionTag forest book 5 flagR c0520 216 80 := tagJoin part216to252 part252to296
theorem part144to296 : RegionTag forest book 5 flagR c0520 144 152 := tagJoin part144to216 part216to296
theorem part0to296 : RegionTag forest book 5 flagR c0520 0 296 := tagJoin part0to144 part144to296

theorem complete : Complete forest book 5 paymentL paymentR flagL flagR c0520 :=
  tagFinish colsCount clean funds okforest part0to296

end EdenSix.Rk05200
#print axioms EdenSix.Rk05200.complete
