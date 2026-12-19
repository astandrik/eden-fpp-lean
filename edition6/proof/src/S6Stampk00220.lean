import S6Tag
import S6Forestk00220
import S6Raw0022

namespace EdenSix.Rk00220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0022.length = 276 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest423 : LeftTag (leftPass book paymentL 0 flagL) branchforest423 := ⟨by decide +kernel⟩
theorem okbranchforest536 : LeftTag (leftPass book paymentL 0 flagL) branchforest536 := ⟨by decide +kernel⟩
theorem okbranchforest537 : LeftTag (leftPass book paymentL 0 flagL) branchforest537 := tagTree (k:=7432) okbranchforest423 okbranchforest536
theorem okbranchforest670 : LeftTag (leftPass book paymentL 0 flagL) branchforest670 := ⟨by decide +kernel⟩
theorem okbranchforest796 : LeftTag (leftPass book paymentL 0 flagL) branchforest796 := ⟨by decide +kernel⟩
theorem okbranchforest797 : LeftTag (leftPass book paymentL 0 flagL) branchforest797 := tagTree (k:=12316) okbranchforest670 okbranchforest796
theorem okbranchforest798 : LeftTag (leftPass book paymentL 0 flagL) branchforest798 := tagTree (k:=9898) okbranchforest537 okbranchforest797
theorem okbranchforest863 : LeftTag (leftPass book paymentL 0 flagL) branchforest863 := ⟨by decide +kernel⟩
theorem okbranchforest946 : LeftTag (leftPass book paymentL 0 flagL) branchforest946 := ⟨by decide +kernel⟩
theorem okbranchforest947 : LeftTag (leftPass book paymentL 0 flagL) branchforest947 := tagTree (k:=2477) okbranchforest863 okbranchforest946
theorem okbranchforest948 : LeftTag (leftPass book paymentL 0 flagL) branchforest948 := ⟨by decide +kernel⟩
theorem okbranchforest959 : LeftTag (leftPass book paymentL 0 flagL) branchforest959 := ⟨by decide +kernel⟩
theorem okbranchforest960 : LeftTag (leftPass book paymentL 0 flagL) branchforest960 := tagTree (k:=2158) okbranchforest948 okbranchforest959
theorem okbranchforest961 : LeftTag (leftPass book paymentL 0 flagL) branchforest961 := tagTree (k:=14627) okbranchforest947 okbranchforest960
theorem okbranchforest962 : LeftTag (leftPass book paymentL 0 flagL) branchforest962 := tagTree (k:=24220) okbranchforest798 okbranchforest961
theorem okforest : LeftTag (leftPass book paymentL 0 flagL) forest := tagShift (k:=39) okbranchforest962
theorem part0to12 : RegionTag forest book 0 flagR c0022 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 0 flagR c0022 12 12 := ⟨by decide +kernel⟩
theorem part0to24 : RegionTag forest book 0 flagR c0022 0 24 := tagJoin part0to12 part12to24
theorem part24to36 : RegionTag forest book 0 flagR c0022 24 12 := ⟨by decide +kernel⟩
theorem part36to48 : RegionTag forest book 0 flagR c0022 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 0 flagR c0022 48 12 := ⟨by decide +kernel⟩
theorem part36to60 : RegionTag forest book 0 flagR c0022 36 24 := tagJoin part36to48 part48to60
theorem part24to60 : RegionTag forest book 0 flagR c0022 24 36 := tagJoin part24to36 part36to60
theorem part0to60 : RegionTag forest book 0 flagR c0022 0 60 := tagJoin part0to24 part24to60
theorem part60to72 : RegionTag forest book 0 flagR c0022 60 12 := ⟨by decide +kernel⟩
theorem part72to84 : RegionTag forest book 0 flagR c0022 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 0 flagR c0022 84 12 := ⟨by decide +kernel⟩
theorem part72to96 : RegionTag forest book 0 flagR c0022 72 24 := tagJoin part72to84 part84to96
theorem part60to96 : RegionTag forest book 0 flagR c0022 60 36 := tagJoin part60to72 part72to96
theorem part96to108 : RegionTag forest book 0 flagR c0022 96 12 := ⟨by decide +kernel⟩
theorem part108to120 : RegionTag forest book 0 flagR c0022 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 0 flagR c0022 120 12 := ⟨by decide +kernel⟩
theorem part108to132 : RegionTag forest book 0 flagR c0022 108 24 := tagJoin part108to120 part120to132
theorem part96to132 : RegionTag forest book 0 flagR c0022 96 36 := tagJoin part96to108 part108to132
theorem part60to132 : RegionTag forest book 0 flagR c0022 60 72 := tagJoin part60to96 part96to132
theorem part0to132 : RegionTag forest book 0 flagR c0022 0 132 := tagJoin part0to60 part60to132
theorem part132to144 : RegionTag forest book 0 flagR c0022 132 12 := ⟨by decide +kernel⟩
theorem part144to156 : RegionTag forest book 0 flagR c0022 144 12 := ⟨by decide +kernel⟩
theorem part156to168 : RegionTag forest book 0 flagR c0022 156 12 := ⟨by decide +kernel⟩
theorem part144to168 : RegionTag forest book 0 flagR c0022 144 24 := tagJoin part144to156 part156to168
theorem part132to168 : RegionTag forest book 0 flagR c0022 132 36 := tagJoin part132to144 part144to168
theorem part168to180 : RegionTag forest book 0 flagR c0022 168 12 := ⟨by decide +kernel⟩
theorem part180to192 : RegionTag forest book 0 flagR c0022 180 12 := ⟨by decide +kernel⟩
theorem part192to204 : RegionTag forest book 0 flagR c0022 192 12 := ⟨by decide +kernel⟩
theorem part180to204 : RegionTag forest book 0 flagR c0022 180 24 := tagJoin part180to192 part192to204
theorem part168to204 : RegionTag forest book 0 flagR c0022 168 36 := tagJoin part168to180 part180to204
theorem part132to204 : RegionTag forest book 0 flagR c0022 132 72 := tagJoin part132to168 part168to204
theorem part204to216 : RegionTag forest book 0 flagR c0022 204 12 := ⟨by decide +kernel⟩
theorem part216to228 : RegionTag forest book 0 flagR c0022 216 12 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 0 flagR c0022 228 12 := ⟨by decide +kernel⟩
theorem part216to240 : RegionTag forest book 0 flagR c0022 216 24 := tagJoin part216to228 part228to240
theorem part204to240 : RegionTag forest book 0 flagR c0022 204 36 := tagJoin part204to216 part216to240
theorem part240to252 : RegionTag forest book 0 flagR c0022 240 12 := ⟨by decide +kernel⟩
theorem part252to264 : RegionTag forest book 0 flagR c0022 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 0 flagR c0022 264 12 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 0 flagR c0022 252 24 := tagJoin part252to264 part264to276
theorem part240to276 : RegionTag forest book 0 flagR c0022 240 36 := tagJoin part240to252 part252to276
theorem part204to276 : RegionTag forest book 0 flagR c0022 204 72 := tagJoin part204to240 part240to276
theorem part132to276 : RegionTag forest book 0 flagR c0022 132 144 := tagJoin part132to204 part204to276
theorem part0to276 : RegionTag forest book 0 flagR c0022 0 276 := tagJoin part0to132 part132to276

theorem complete : Complete forest book 0 paymentL paymentR flagL flagR c0022 :=
  tagFinish colsCount clean funds okforest part0to276

end EdenSix.Rk00220
#print axioms EdenSix.Rk00220.complete
