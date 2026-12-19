import S6Tag
import S6Forestk05000
import S6Raw0500

namespace EdenSix.Rk05000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0500.length = 296 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest741 : LeftTag (leftPass book paymentL 5 flagL) branchforest741 := ⟨by decide +kernel⟩
theorem okbranchforest844 : LeftTag (leftPass book paymentL 5 flagL) branchforest844 := ⟨by decide +kernel⟩
theorem okbranchforest845 : LeftTag (leftPass book paymentL 5 flagL) branchforest845 := tagTree (k:=7431) okbranchforest741 okbranchforest844
theorem okbranchforest899 : LeftTag (leftPass book paymentL 5 flagL) branchforest899 := ⟨by decide +kernel⟩
theorem okbranchforest1025 : LeftTag (leftPass book paymentL 5 flagL) branchforest1025 := ⟨by decide +kernel⟩
theorem okbranchforest1026 : LeftTag (leftPass book paymentL 5 flagL) branchforest1026 := tagTree (k:=13241) okbranchforest899 okbranchforest1025
theorem okbranchforest1027 : LeftTag (leftPass book paymentL 5 flagL) branchforest1027 := tagTree (k:=8976) okbranchforest845 okbranchforest1026
theorem okbranchforest1068 : LeftTag (leftPass book paymentL 5 flagL) branchforest1068 := ⟨by decide +kernel⟩
theorem okbranchforest1078 : LeftTag (leftPass book paymentL 5 flagL) branchforest1078 := ⟨by decide +kernel⟩
theorem okbranchforest1079 : LeftTag (leftPass book paymentL 5 flagL) branchforest1079 := tagTree (k:=2005) okbranchforest1068 okbranchforest1078
theorem okbranchforest1080 : LeftTag (leftPass book paymentL 5 flagL) branchforest1080 := ⟨by decide +kernel⟩
theorem okbranchforest1081 : LeftTag (leftPass book paymentL 5 flagL) branchforest1081 := ⟨by decide +kernel⟩
theorem okbranchforest1082 : LeftTag (leftPass book paymentL 5 flagL) branchforest1082 := tagTree (k:=1848) okbranchforest1080 okbranchforest1081
theorem okbranchforest1083 : LeftTag (leftPass book paymentL 5 flagL) branchforest1083 := tagTree (k:=14785) okbranchforest1079 okbranchforest1082
theorem okbranchforest1084 : LeftTag (leftPass book paymentL 5 flagL) branchforest1084 := tagTree (k:=24064) okbranchforest1027 okbranchforest1083
theorem okforest : LeftTag (leftPass book paymentL 5 flagL) forest := tagShift (k:=39) okbranchforest1084
theorem part0to12 : RegionTag forest book 5 flagR c0500 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 5 flagR c0500 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 5 flagR c0500 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 5 flagR c0500 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 5 flagR c0500 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 5 flagR c0500 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 5 flagR c0500 48 12 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 5 flagR c0500 60 12 := ⟨by decide +kernel⟩
theorem part48to72 : RegionTag forest book 5 flagR c0500 48 24 := tagJoin part48to60 part60to72
theorem part36to72 : RegionTag forest book 5 flagR c0500 36 36 := tagJoin part36to48 part48to72
theorem part0to72 : RegionTag forest book 5 flagR c0500 0 72 := tagJoin part0to36 part36to72
theorem part72to84 : RegionTag forest book 5 flagR c0500 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 5 flagR c0500 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 5 flagR c0500 96 12 := ⟨by decide +kernel⟩
theorem part84to108 : RegionTag forest book 5 flagR c0500 84 24 := tagJoin part84to96 part96to108
theorem part72to108 : RegionTag forest book 5 flagR c0500 72 36 := tagJoin part72to84 part84to108
theorem part108to120 : RegionTag forest book 5 flagR c0500 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 5 flagR c0500 120 12 := ⟨by decide +kernel⟩
theorem part132to144 : RegionTag forest book 5 flagR c0500 132 12 := ⟨by decide +kernel⟩
theorem part120to144 : RegionTag forest book 5 flagR c0500 120 24 := tagJoin part120to132 part132to144
theorem part108to144 : RegionTag forest book 5 flagR c0500 108 36 := tagJoin part108to120 part120to144
theorem part72to144 : RegionTag forest book 5 flagR c0500 72 72 := tagJoin part72to108 part108to144
theorem part0to144 : RegionTag forest book 5 flagR c0500 0 144 := tagJoin part0to72 part72to144
theorem part144to156 : RegionTag forest book 5 flagR c0500 144 12 := ⟨by decide +kernel⟩
theorem part156to168 : RegionTag forest book 5 flagR c0500 156 12 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 5 flagR c0500 168 12 := ⟨by decide +kernel⟩
theorem part156to180 : RegionTag forest book 5 flagR c0500 156 24 := tagJoin part156to168 part168to180
theorem part144to180 : RegionTag forest book 5 flagR c0500 144 36 := tagJoin part144to156 part156to180
theorem part180to192 : RegionTag forest book 5 flagR c0500 180 12 := ⟨by decide +kernel⟩
theorem part192to204 : RegionTag forest book 5 flagR c0500 192 12 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 5 flagR c0500 204 12 := ⟨by decide +kernel⟩
theorem part192to216 : RegionTag forest book 5 flagR c0500 192 24 := tagJoin part192to204 part204to216
theorem part180to216 : RegionTag forest book 5 flagR c0500 180 36 := tagJoin part180to192 part192to216
theorem part144to216 : RegionTag forest book 5 flagR c0500 144 72 := tagJoin part144to180 part180to216
theorem part216to228 : RegionTag forest book 5 flagR c0500 216 12 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 5 flagR c0500 228 12 := ⟨by decide +kernel⟩
theorem part240to252 : RegionTag forest book 5 flagR c0500 240 12 := ⟨by decide +kernel⟩
theorem part228to252 : RegionTag forest book 5 flagR c0500 228 24 := tagJoin part228to240 part240to252
theorem part216to252 : RegionTag forest book 5 flagR c0500 216 36 := tagJoin part216to228 part228to252
theorem part252to264 : RegionTag forest book 5 flagR c0500 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 5 flagR c0500 264 12 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 5 flagR c0500 252 24 := tagJoin part252to264 part264to276
theorem part276to288 : RegionTag forest book 5 flagR c0500 276 12 := ⟨by decide +kernel⟩
theorem part288to296 : RegionTag forest book 5 flagR c0500 288 8 := ⟨by decide +kernel⟩
theorem part276to296 : RegionTag forest book 5 flagR c0500 276 20 := tagJoin part276to288 part288to296
theorem part252to296 : RegionTag forest book 5 flagR c0500 252 44 := tagJoin part252to276 part276to296
theorem part216to296 : RegionTag forest book 5 flagR c0500 216 80 := tagJoin part216to252 part252to296
theorem part144to296 : RegionTag forest book 5 flagR c0500 144 152 := tagJoin part144to216 part216to296
theorem part0to296 : RegionTag forest book 5 flagR c0500 0 296 := tagJoin part0to144 part144to296

theorem complete : Complete forest book 5 paymentL paymentR flagL flagR c0500 :=
  tagFinish colsCount clean funds okforest part0to296

end EdenSix.Rk05000
#print axioms EdenSix.Rk05000.complete
