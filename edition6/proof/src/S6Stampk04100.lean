import S6Tag
import S6Forestk04100
import S6Raw0410

namespace EdenSix.Rk04100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0410.length = 292 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest738 : LeftTag (leftPass book paymentL 4 flagL) branchforest738 := ⟨by decide +kernel⟩
theorem okbranchforest857 : LeftTag (leftPass book paymentL 4 flagL) branchforest857 := ⟨by decide +kernel⟩
theorem okbranchforest858 : LeftTag (leftPass book paymentL 4 flagL) branchforest858 := tagTree (k:=7436) okbranchforest738 okbranchforest857
theorem okbranchforest912 : LeftTag (leftPass book paymentL 4 flagL) branchforest912 := ⟨by decide +kernel⟩
theorem okbranchforest1040 : LeftTag (leftPass book paymentL 4 flagL) branchforest1040 := ⟨by decide +kernel⟩
theorem okbranchforest1041 : LeftTag (leftPass book paymentL 4 flagL) branchforest1041 := tagTree (k:=12941) okbranchforest912 okbranchforest1040
theorem okbranchforest1042 : LeftTag (leftPass book paymentL 4 flagL) branchforest1042 := tagTree (k:=9277) okbranchforest858 okbranchforest1041
theorem okbranchforest1074 : LeftTag (leftPass book paymentL 4 flagL) branchforest1074 := ⟨by decide +kernel⟩
theorem okbranchforest1083 : LeftTag (leftPass book paymentL 4 flagL) branchforest1083 := ⟨by decide +kernel⟩
theorem okbranchforest1084 : LeftTag (leftPass book paymentL 4 flagL) branchforest1084 := tagTree (k:=2313) okbranchforest1074 okbranchforest1083
theorem okbranchforest1085 : LeftTag (leftPass book paymentL 4 flagL) branchforest1085 := ⟨by decide +kernel⟩
theorem okbranchforest1086 : LeftTag (leftPass book paymentL 4 flagL) branchforest1086 := ⟨by decide +kernel⟩
theorem okbranchforest1087 : LeftTag (leftPass book paymentL 4 flagL) branchforest1087 := tagTree (k:=1847) okbranchforest1085 okbranchforest1086
theorem okbranchforest1088 : LeftTag (leftPass book paymentL 4 flagL) branchforest1088 := tagTree (k:=14784) okbranchforest1084 okbranchforest1087
theorem okbranchforest1089 : LeftTag (leftPass book paymentL 4 flagL) branchforest1089 := tagTree (k:=24065) okbranchforest1042 okbranchforest1088
theorem okforest : LeftTag (leftPass book paymentL 4 flagL) forest := tagShift (k:=39) okbranchforest1089
theorem part0to12 : RegionTag forest book 4 flagR c0410 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 4 flagR c0410 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 4 flagR c0410 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 4 flagR c0410 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 4 flagR c0410 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 4 flagR c0410 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 4 flagR c0410 48 12 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 4 flagR c0410 60 12 := ⟨by decide +kernel⟩
theorem part48to72 : RegionTag forest book 4 flagR c0410 48 24 := tagJoin part48to60 part60to72
theorem part36to72 : RegionTag forest book 4 flagR c0410 36 36 := tagJoin part36to48 part48to72
theorem part0to72 : RegionTag forest book 4 flagR c0410 0 72 := tagJoin part0to36 part36to72
theorem part72to84 : RegionTag forest book 4 flagR c0410 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 4 flagR c0410 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 4 flagR c0410 96 12 := ⟨by decide +kernel⟩
theorem part84to108 : RegionTag forest book 4 flagR c0410 84 24 := tagJoin part84to96 part96to108
theorem part72to108 : RegionTag forest book 4 flagR c0410 72 36 := tagJoin part72to84 part84to108
theorem part108to120 : RegionTag forest book 4 flagR c0410 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 4 flagR c0410 120 12 := ⟨by decide +kernel⟩
theorem part132to144 : RegionTag forest book 4 flagR c0410 132 12 := ⟨by decide +kernel⟩
theorem part120to144 : RegionTag forest book 4 flagR c0410 120 24 := tagJoin part120to132 part132to144
theorem part108to144 : RegionTag forest book 4 flagR c0410 108 36 := tagJoin part108to120 part120to144
theorem part72to144 : RegionTag forest book 4 flagR c0410 72 72 := tagJoin part72to108 part108to144
theorem part0to144 : RegionTag forest book 4 flagR c0410 0 144 := tagJoin part0to72 part72to144
theorem part144to156 : RegionTag forest book 4 flagR c0410 144 12 := ⟨by decide +kernel⟩
theorem part156to168 : RegionTag forest book 4 flagR c0410 156 12 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 4 flagR c0410 168 12 := ⟨by decide +kernel⟩
theorem part156to180 : RegionTag forest book 4 flagR c0410 156 24 := tagJoin part156to168 part168to180
theorem part144to180 : RegionTag forest book 4 flagR c0410 144 36 := tagJoin part144to156 part156to180
theorem part180to192 : RegionTag forest book 4 flagR c0410 180 12 := ⟨by decide +kernel⟩
theorem part192to204 : RegionTag forest book 4 flagR c0410 192 12 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 4 flagR c0410 204 12 := ⟨by decide +kernel⟩
theorem part192to216 : RegionTag forest book 4 flagR c0410 192 24 := tagJoin part192to204 part204to216
theorem part180to216 : RegionTag forest book 4 flagR c0410 180 36 := tagJoin part180to192 part192to216
theorem part144to216 : RegionTag forest book 4 flagR c0410 144 72 := tagJoin part144to180 part180to216
theorem part216to228 : RegionTag forest book 4 flagR c0410 216 12 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 4 flagR c0410 228 12 := ⟨by decide +kernel⟩
theorem part240to252 : RegionTag forest book 4 flagR c0410 240 12 := ⟨by decide +kernel⟩
theorem part228to252 : RegionTag forest book 4 flagR c0410 228 24 := tagJoin part228to240 part240to252
theorem part216to252 : RegionTag forest book 4 flagR c0410 216 36 := tagJoin part216to228 part228to252
theorem part252to264 : RegionTag forest book 4 flagR c0410 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 4 flagR c0410 264 12 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 4 flagR c0410 252 24 := tagJoin part252to264 part264to276
theorem part276to288 : RegionTag forest book 4 flagR c0410 276 12 := ⟨by decide +kernel⟩
theorem part288to292 : RegionTag forest book 4 flagR c0410 288 4 := ⟨by decide +kernel⟩
theorem part276to292 : RegionTag forest book 4 flagR c0410 276 16 := tagJoin part276to288 part288to292
theorem part252to292 : RegionTag forest book 4 flagR c0410 252 40 := tagJoin part252to276 part276to292
theorem part216to292 : RegionTag forest book 4 flagR c0410 216 76 := tagJoin part216to252 part252to292
theorem part144to292 : RegionTag forest book 4 flagR c0410 144 148 := tagJoin part144to216 part216to292
theorem part0to292 : RegionTag forest book 4 flagR c0410 0 292 := tagJoin part0to144 part144to292

theorem complete : Complete forest book 4 paymentL paymentR flagL flagR c0410 :=
  tagFinish colsCount clean funds okforest part0to292

end EdenSix.Rk04100
#print axioms EdenSix.Rk04100.complete
