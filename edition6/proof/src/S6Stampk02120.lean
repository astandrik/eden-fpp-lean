import S6Tag
import S6Forestk02120
import S6Raw0212

namespace EdenSix.Rk02120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0212.length = 284 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest260 : LeftTag (leftPass book paymentL 2 flagL) branchforest260 := ⟨by decide +kernel⟩
theorem okbranchforest402 : LeftTag (leftPass book paymentL 2 flagL) branchforest402 := ⟨by decide +kernel⟩
theorem okbranchforest403 : LeftTag (leftPass book paymentL 2 flagL) branchforest403 := tagTree (k:=8013) okbranchforest260 okbranchforest402
theorem okbranchforest439 : LeftTag (leftPass book paymentL 2 flagL) branchforest439 := ⟨by decide +kernel⟩
theorem okbranchforest506 : LeftTag (leftPass book paymentL 2 flagL) branchforest506 := ⟨by decide +kernel⟩
theorem okbranchforest507 : LeftTag (leftPass book paymentL 2 flagL) branchforest507 := tagTree (k:=11087) okbranchforest439 okbranchforest506
theorem okbranchforest508 : LeftTag (leftPass book paymentL 2 flagL) branchforest508 := tagTree (k:=11100) okbranchforest403 okbranchforest507
theorem okbranchforest516 : LeftTag (leftPass book paymentL 2 flagL) branchforest516 := ⟨by decide +kernel⟩
theorem okbranchforest525 : LeftTag (leftPass book paymentL 2 flagL) branchforest525 := ⟨by decide +kernel⟩
theorem okbranchforest526 : LeftTag (leftPass book paymentL 2 flagL) branchforest526 := tagTree (k:=2619) okbranchforest516 okbranchforest525
theorem okbranchforest540 : LeftTag (leftPass book paymentL 2 flagL) branchforest540 := ⟨by decide +kernel⟩
theorem okbranchforest581 : LeftTag (leftPass book paymentL 2 flagL) branchforest581 := ⟨by decide +kernel⟩
theorem okbranchforest582 : LeftTag (leftPass book paymentL 2 flagL) branchforest582 := tagTree (k:=3084) okbranchforest540 okbranchforest581
theorem okbranchforest583 : LeftTag (leftPass book paymentL 2 flagL) branchforest583 := tagTree (k:=14166) okbranchforest526 okbranchforest582
theorem okbranchforest584 : LeftTag (leftPass book paymentL 2 flagL) branchforest584 := tagTree (k:=25879) okbranchforest508 okbranchforest583
theorem okforest : LeftTag (leftPass book paymentL 2 flagL) forest := tagShift (k:=77) okbranchforest584
theorem part0to12 : RegionTag forest book 2 flagR c0212 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 2 flagR c0212 12 12 := ⟨by decide +kernel⟩
theorem part24to36 : RegionTag forest book 2 flagR c0212 24 12 := ⟨by decide +kernel⟩
theorem part12to36 : RegionTag forest book 2 flagR c0212 12 24 := tagJoin part12to24 part24to36
theorem part0to36 : RegionTag forest book 2 flagR c0212 0 36 := tagJoin part0to12 part12to36
theorem part36to48 : RegionTag forest book 2 flagR c0212 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 2 flagR c0212 48 12 := ⟨by decide +kernel⟩
theorem part60to72 : RegionTag forest book 2 flagR c0212 60 12 := ⟨by decide +kernel⟩
theorem part48to72 : RegionTag forest book 2 flagR c0212 48 24 := tagJoin part48to60 part60to72
theorem part36to72 : RegionTag forest book 2 flagR c0212 36 36 := tagJoin part36to48 part48to72
theorem part0to72 : RegionTag forest book 2 flagR c0212 0 72 := tagJoin part0to36 part36to72
theorem part72to84 : RegionTag forest book 2 flagR c0212 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 2 flagR c0212 84 12 := ⟨by decide +kernel⟩
theorem part96to108 : RegionTag forest book 2 flagR c0212 96 12 := ⟨by decide +kernel⟩
theorem part84to108 : RegionTag forest book 2 flagR c0212 84 24 := tagJoin part84to96 part96to108
theorem part72to108 : RegionTag forest book 2 flagR c0212 72 36 := tagJoin part72to84 part84to108
theorem part108to120 : RegionTag forest book 2 flagR c0212 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 2 flagR c0212 120 12 := ⟨by decide +kernel⟩
theorem part132to144 : RegionTag forest book 2 flagR c0212 132 12 := ⟨by decide +kernel⟩
theorem part120to144 : RegionTag forest book 2 flagR c0212 120 24 := tagJoin part120to132 part132to144
theorem part108to144 : RegionTag forest book 2 flagR c0212 108 36 := tagJoin part108to120 part120to144
theorem part72to144 : RegionTag forest book 2 flagR c0212 72 72 := tagJoin part72to108 part108to144
theorem part0to144 : RegionTag forest book 2 flagR c0212 0 144 := tagJoin part0to72 part72to144
theorem part144to156 : RegionTag forest book 2 flagR c0212 144 12 := ⟨by decide +kernel⟩
theorem part156to168 : RegionTag forest book 2 flagR c0212 156 12 := ⟨by decide +kernel⟩
theorem part168to180 : RegionTag forest book 2 flagR c0212 168 12 := ⟨by decide +kernel⟩
theorem part156to180 : RegionTag forest book 2 flagR c0212 156 24 := tagJoin part156to168 part168to180
theorem part144to180 : RegionTag forest book 2 flagR c0212 144 36 := tagJoin part144to156 part156to180
theorem part180to192 : RegionTag forest book 2 flagR c0212 180 12 := ⟨by decide +kernel⟩
theorem part192to204 : RegionTag forest book 2 flagR c0212 192 12 := ⟨by decide +kernel⟩
theorem part204to216 : RegionTag forest book 2 flagR c0212 204 12 := ⟨by decide +kernel⟩
theorem part192to216 : RegionTag forest book 2 flagR c0212 192 24 := tagJoin part192to204 part204to216
theorem part180to216 : RegionTag forest book 2 flagR c0212 180 36 := tagJoin part180to192 part192to216
theorem part144to216 : RegionTag forest book 2 flagR c0212 144 72 := tagJoin part144to180 part180to216
theorem part216to228 : RegionTag forest book 2 flagR c0212 216 12 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 2 flagR c0212 228 12 := ⟨by decide +kernel⟩
theorem part240to252 : RegionTag forest book 2 flagR c0212 240 12 := ⟨by decide +kernel⟩
theorem part228to252 : RegionTag forest book 2 flagR c0212 228 24 := tagJoin part228to240 part240to252
theorem part216to252 : RegionTag forest book 2 flagR c0212 216 36 := tagJoin part216to228 part228to252
theorem part252to264 : RegionTag forest book 2 flagR c0212 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 2 flagR c0212 264 12 := ⟨by decide +kernel⟩
theorem part276to284 : RegionTag forest book 2 flagR c0212 276 8 := ⟨by decide +kernel⟩
theorem part264to284 : RegionTag forest book 2 flagR c0212 264 20 := tagJoin part264to276 part276to284
theorem part252to284 : RegionTag forest book 2 flagR c0212 252 32 := tagJoin part252to264 part264to284
theorem part216to284 : RegionTag forest book 2 flagR c0212 216 68 := tagJoin part216to252 part252to284
theorem part144to284 : RegionTag forest book 2 flagR c0212 144 140 := tagJoin part144to216 part216to284
theorem part0to284 : RegionTag forest book 2 flagR c0212 0 284 := tagJoin part0to144 part144to284

theorem complete : Complete forest book 2 paymentL paymentR flagL flagR c0212 :=
  tagFinish colsCount clean funds okforest part0to284

end EdenSix.Rk02120
#print axioms EdenSix.Rk02120.complete
