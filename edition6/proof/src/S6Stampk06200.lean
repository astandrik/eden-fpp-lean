import S6Tag
import S6Forestk06200
import S6Raw0620

namespace EdenSix.Rk06200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0620.length = 300 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest766 : LeftTag (leftPass book paymentL 6 flagL) branchforest766 := ⟨by decide +kernel⟩
theorem okbranchforest886 : LeftTag (leftPass book paymentL 6 flagL) branchforest886 := ⟨by decide +kernel⟩
theorem okbranchforest887 : LeftTag (leftPass book paymentL 6 flagL) branchforest887 := tagTree (k:=7436) okbranchforest766 okbranchforest886
theorem okbranchforest930 : LeftTag (leftPass book paymentL 6 flagL) branchforest930 := ⟨by decide +kernel⟩
theorem okbranchforest1059 : LeftTag (leftPass book paymentL 6 flagL) branchforest1059 := ⟨by decide +kernel⟩
theorem okbranchforest1060 : LeftTag (leftPass book paymentL 6 flagL) branchforest1060 := tagTree (k:=13551) okbranchforest930 okbranchforest1059
theorem okbranchforest1061 : LeftTag (leftPass book paymentL 6 flagL) branchforest1061 := tagTree (k:=8667) okbranchforest887 okbranchforest1060
theorem okbranchforest1100 : LeftTag (leftPass book paymentL 6 flagL) branchforest1100 := ⟨by decide +kernel⟩
theorem okbranchforest1112 : LeftTag (leftPass book paymentL 6 flagL) branchforest1112 := ⟨by decide +kernel⟩
theorem okbranchforest1113 : LeftTag (leftPass book paymentL 6 flagL) branchforest1113 := tagTree (k:=2005) okbranchforest1100 okbranchforest1112
theorem okbranchforest1114 : LeftTag (leftPass book paymentL 6 flagL) branchforest1114 := ⟨by decide +kernel⟩
theorem okbranchforest1115 : LeftTag (leftPass book paymentL 6 flagL) branchforest1115 := ⟨by decide +kernel⟩
theorem okbranchforest1116 : LeftTag (leftPass book paymentL 6 flagL) branchforest1116 := tagTree (k:=1388) okbranchforest1114 okbranchforest1115
theorem okbranchforest1117 : LeftTag (leftPass book paymentL 6 flagL) branchforest1117 := tagTree (k:=14785) okbranchforest1113 okbranchforest1116
theorem okbranchforest1118 : LeftTag (leftPass book paymentL 6 flagL) branchforest1118 := tagTree (k:=24064) okbranchforest1061 okbranchforest1117
theorem okforest : LeftTag (leftPass book paymentL 6 flagL) forest := tagShift (k:=39) okbranchforest1118
theorem part0to12 : RegionTag forest book 6 flagR c0620 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 6 flagR c0620 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 6 flagR c0620 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 6 flagR c0620 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 6 flagR c0620 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 6 flagR c0620 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 6 flagR c0620 48 12 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 6 flagR c0620 60 12 := ⟨by decide +kernel⟩
theorem part48to72 : RegionTag forest book 6 flagR c0620 48 24 := tagJoin part48to60 part60to72
theorem part36to72 : RegionTag forest book 6 flagR c0620 36 36 := tagJoin part36to48 part48to72
theorem part0to72 : RegionTag forest book 6 flagR c0620 0 72 := tagJoin part0to36 part36to72
theorem part72to84 : RegionTag forest book 6 flagR c0620 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 6 flagR c0620 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 6 flagR c0620 96 12 := ⟨by decide +kernel⟩
theorem part84to108 : RegionTag forest book 6 flagR c0620 84 24 := tagJoin part84to96 part96to108
theorem part72to108 : RegionTag forest book 6 flagR c0620 72 36 := tagJoin part72to84 part84to108
theorem part108to120 : RegionTag forest book 6 flagR c0620 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 6 flagR c0620 120 12 := ⟨by decide +kernel⟩
theorem part132to144 : RegionTag forest book 6 flagR c0620 132 12 := ⟨by decide +kernel⟩
theorem part120to144 : RegionTag forest book 6 flagR c0620 120 24 := tagJoin part120to132 part132to144
theorem part108to144 : RegionTag forest book 6 flagR c0620 108 36 := tagJoin part108to120 part120to144
theorem part72to144 : RegionTag forest book 6 flagR c0620 72 72 := tagJoin part72to108 part108to144
theorem part0to144 : RegionTag forest book 6 flagR c0620 0 144 := tagJoin part0to72 part72to144
theorem part144to156 : RegionTag forest book 6 flagR c0620 144 12 := ⟨by decide +kernel⟩
theorem part156to168 : RegionTag forest book 6 flagR c0620 156 12 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 6 flagR c0620 168 12 := ⟨by decide +kernel⟩
theorem part156to180 : RegionTag forest book 6 flagR c0620 156 24 := tagJoin part156to168 part168to180
theorem part144to180 : RegionTag forest book 6 flagR c0620 144 36 := tagJoin part144to156 part156to180
theorem part180to192 : RegionTag forest book 6 flagR c0620 180 12 := ⟨by decide +kernel⟩
theorem part192to204 : RegionTag forest book 6 flagR c0620 192 12 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 6 flagR c0620 204 12 := ⟨by decide +kernel⟩
theorem part192to216 : RegionTag forest book 6 flagR c0620 192 24 := tagJoin part192to204 part204to216
theorem part180to216 : RegionTag forest book 6 flagR c0620 180 36 := tagJoin part180to192 part192to216
theorem part144to216 : RegionTag forest book 6 flagR c0620 144 72 := tagJoin part144to180 part180to216
theorem part216to228 : RegionTag forest book 6 flagR c0620 216 12 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 6 flagR c0620 228 12 := ⟨by decide +kernel⟩
theorem part240to252 : RegionTag forest book 6 flagR c0620 240 12 := ⟨by decide +kernel⟩
theorem part228to252 : RegionTag forest book 6 flagR c0620 228 24 := tagJoin part228to240 part240to252
theorem part216to252 : RegionTag forest book 6 flagR c0620 216 36 := tagJoin part216to228 part228to252
theorem part252to264 : RegionTag forest book 6 flagR c0620 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 6 flagR c0620 264 12 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 6 flagR c0620 252 24 := tagJoin part252to264 part264to276
theorem part276to288 : RegionTag forest book 6 flagR c0620 276 12 := ⟨by decide +kernel⟩
theorem part288to300 : RegionTag forest book 6 flagR c0620 288 12 := ⟨by decide +kernel⟩
theorem part276to300 : RegionTag forest book 6 flagR c0620 276 24 := tagJoin part276to288 part288to300
theorem part252to300 : RegionTag forest book 6 flagR c0620 252 48 := tagJoin part252to276 part276to300
theorem part216to300 : RegionTag forest book 6 flagR c0620 216 84 := tagJoin part216to252 part252to300
theorem part144to300 : RegionTag forest book 6 flagR c0620 144 156 := tagJoin part144to216 part216to300
theorem part0to300 : RegionTag forest book 6 flagR c0620 0 300 := tagJoin part0to144 part144to300

theorem complete : Complete forest book 6 paymentL paymentR flagL flagR c0620 :=
  tagFinish colsCount clean funds okforest part0to300

end EdenSix.Rk06200
#print axioms EdenSix.Rk06200.complete
