import S6Tag
import S6Forestk00110
import S6Raw0011

namespace EdenSix.Rk00110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0011.length = 276 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest421 : LeftTag (leftPass book paymentL 0 flagL) branchforest421 := ⟨by decide +kernel⟩
theorem okbranchforest507 : LeftTag (leftPass book paymentL 0 flagL) branchforest507 := ⟨by decide +kernel⟩
theorem okbranchforest508 : LeftTag (leftPass book paymentL 0 flagL) branchforest508 := tagTree (k:=7430) okbranchforest421 okbranchforest507
theorem okbranchforest585 : LeftTag (leftPass book paymentL 0 flagL) branchforest585 := ⟨by decide +kernel⟩
theorem okbranchforest710 : LeftTag (leftPass book paymentL 0 flagL) branchforest710 := ⟨by decide +kernel⟩
theorem okbranchforest711 : LeftTag (leftPass book paymentL 0 flagL) branchforest711 := tagTree (k:=6757) okbranchforest585 okbranchforest710
theorem okbranchforest712 : LeftTag (leftPass book paymentL 0 flagL) branchforest712 := tagTree (k:=9294) okbranchforest508 okbranchforest711
theorem okbranchforest768 : LeftTag (leftPass book paymentL 0 flagL) branchforest768 := ⟨by decide +kernel⟩
theorem okbranchforest834 : LeftTag (leftPass book paymentL 0 flagL) branchforest834 := ⟨by decide +kernel⟩
theorem okbranchforest835 : LeftTag (leftPass book paymentL 0 flagL) branchforest835 := tagTree (k:=2463) okbranchforest768 okbranchforest834
theorem okbranchforest836 : LeftTag (leftPass book paymentL 0 flagL) branchforest836 := ⟨by decide +kernel⟩
theorem okbranchforest837 : LeftTag (leftPass book paymentL 0 flagL) branchforest837 := ⟨by decide +kernel⟩
theorem okbranchforest838 : LeftTag (leftPass book paymentL 0 flagL) branchforest838 := tagTree (k:=2161) okbranchforest836 okbranchforest837
theorem okbranchforest839 : LeftTag (leftPass book paymentL 0 flagL) branchforest839 := tagTree (k:=14776) okbranchforest835 okbranchforest838
theorem okbranchforest840 : LeftTag (leftPass book paymentL 0 flagL) branchforest840 := tagTree (k:=24072) okbranchforest712 okbranchforest839
theorem okforest : LeftTag (leftPass book paymentL 0 flagL) forest := tagShift (k:=39) okbranchforest840
theorem part0to12 : RegionTag forest book 0 flagR c0011 0 12 := ⟨by decide +kernel⟩
theorem part12to24 : RegionTag forest book 0 flagR c0011 12 12 := ⟨by decide +kernel⟩
theorem part0to24 : RegionTag forest book 0 flagR c0011 0 24 := tagJoin part0to12 part12to24
theorem part24to36 : RegionTag forest book 0 flagR c0011 24 12 := ⟨by decide +kernel⟩
theorem part36to48 : RegionTag forest book 0 flagR c0011 36 12 := ⟨by decide +kernel⟩
theorem part48to60 : RegionTag forest book 0 flagR c0011 48 12 := ⟨by decide +kernel⟩
theorem part36to60 : RegionTag forest book 0 flagR c0011 36 24 := tagJoin part36to48 part48to60
theorem part24to60 : RegionTag forest book 0 flagR c0011 24 36 := tagJoin part24to36 part36to60
theorem part0to60 : RegionTag forest book 0 flagR c0011 0 60 := tagJoin part0to24 part24to60
theorem part60to72 : RegionTag forest book 0 flagR c0011 60 12 := ⟨by decide +kernel⟩
theorem part72to84 : RegionTag forest book 0 flagR c0011 72 12 := ⟨by decide +kernel⟩
theorem part84to96 : RegionTag forest book 0 flagR c0011 84 12 := ⟨by decide +kernel⟩
theorem part72to96 : RegionTag forest book 0 flagR c0011 72 24 := tagJoin part72to84 part84to96
theorem part60to96 : RegionTag forest book 0 flagR c0011 60 36 := tagJoin part60to72 part72to96
theorem part96to108 : RegionTag forest book 0 flagR c0011 96 12 := ⟨by decide +kernel⟩
theorem part108to120 : RegionTag forest book 0 flagR c0011 108 12 := ⟨by decide +kernel⟩
theorem part120to132 : RegionTag forest book 0 flagR c0011 120 12 := ⟨by decide +kernel⟩
theorem part108to132 : RegionTag forest book 0 flagR c0011 108 24 := tagJoin part108to120 part120to132
theorem part96to132 : RegionTag forest book 0 flagR c0011 96 36 := tagJoin part96to108 part108to132
theorem part60to132 : RegionTag forest book 0 flagR c0011 60 72 := tagJoin part60to96 part96to132
theorem part0to132 : RegionTag forest book 0 flagR c0011 0 132 := tagJoin part0to60 part60to132
theorem part132to144 : RegionTag forest book 0 flagR c0011 132 12 := ⟨by decide +kernel⟩
theorem part144to156 : RegionTag forest book 0 flagR c0011 144 12 := ⟨by decide +kernel⟩
theorem part156to168 : RegionTag forest book 0 flagR c0011 156 12 := ⟨by decide +kernel⟩
theorem part144to168 : RegionTag forest book 0 flagR c0011 144 24 := tagJoin part144to156 part156to168
theorem part132to168 : RegionTag forest book 0 flagR c0011 132 36 := tagJoin part132to144 part144to168
theorem part168to180 : RegionTag forest book 0 flagR c0011 168 12 := ⟨by decide +kernel⟩
theorem part180to192 : RegionTag forest book 0 flagR c0011 180 12 := ⟨by decide +kernel⟩
theorem part192to204 : RegionTag forest book 0 flagR c0011 192 12 := ⟨by decide +kernel⟩
theorem part180to204 : RegionTag forest book 0 flagR c0011 180 24 := tagJoin part180to192 part192to204
theorem part168to204 : RegionTag forest book 0 flagR c0011 168 36 := tagJoin part168to180 part180to204
theorem part132to204 : RegionTag forest book 0 flagR c0011 132 72 := tagJoin part132to168 part168to204
theorem part204to216 : RegionTag forest book 0 flagR c0011 204 12 := ⟨by decide +kernel⟩
theorem part216to228 : RegionTag forest book 0 flagR c0011 216 12 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 0 flagR c0011 228 12 := ⟨by decide +kernel⟩
theorem part216to240 : RegionTag forest book 0 flagR c0011 216 24 := tagJoin part216to228 part228to240
theorem part204to240 : RegionTag forest book 0 flagR c0011 204 36 := tagJoin part204to216 part216to240
theorem part240to252 : RegionTag forest book 0 flagR c0011 240 12 := ⟨by decide +kernel⟩
theorem part252to264 : RegionTag forest book 0 flagR c0011 252 12 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 0 flagR c0011 264 12 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 0 flagR c0011 252 24 := tagJoin part252to264 part264to276
theorem part240to276 : RegionTag forest book 0 flagR c0011 240 36 := tagJoin part240to252 part252to276
theorem part204to276 : RegionTag forest book 0 flagR c0011 204 72 := tagJoin part204to240 part240to276
theorem part132to276 : RegionTag forest book 0 flagR c0011 132 144 := tagJoin part132to204 part204to276
theorem part0to276 : RegionTag forest book 0 flagR c0011 0 276 := tagJoin part0to132 part132to276

theorem complete : Complete forest book 0 paymentL paymentR flagL flagR c0011 :=
  tagFinish colsCount clean funds okforest part0to276

end EdenSix.Rk00110
#print axioms EdenSix.Rk00110.complete
