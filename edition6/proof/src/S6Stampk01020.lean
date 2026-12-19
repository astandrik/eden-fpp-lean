import S6Tag
import S6Forestk01020
import S6Raw0102

namespace EdenSix.Rk01020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0102.length = 280 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest320 : LeftTag (leftPass book paymentL 1 flagL) branchforest320 := ⟨by decide +kernel⟩
theorem okbranchforest456 : LeftTag (leftPass book paymentL 1 flagL) branchforest456 := ⟨by decide +kernel⟩
theorem okbranchforest457 : LeftTag (leftPass book paymentL 1 flagL) branchforest457 := tagTree (k:=8629) okbranchforest320 okbranchforest456
theorem okbranchforest556 : LeftTag (leftPass book paymentL 1 flagL) branchforest556 := ⟨by decide +kernel⟩
theorem okbranchforest593 : LeftTag (leftPass book paymentL 1 flagL) branchforest593 := ⟨by decide +kernel⟩
theorem okbranchforest594 : LeftTag (leftPass book paymentL 1 flagL) branchforest594 := tagTree (k:=15398) okbranchforest556 okbranchforest593
theorem okbranchforest595 : LeftTag (leftPass book paymentL 1 flagL) branchforest595 := tagTree (k:=23413) okbranchforest457 okbranchforest594
theorem okforest : LeftTag (leftPass book paymentL 1 flagL) forest := tagShift (k:=77) okbranchforest595
theorem part0to16 : RegionTag forest book 1 flagR c0102 0 16 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 1 flagR c0102 16 16 := ⟨by decide +kernel⟩
theorem part0to32 : RegionTag forest book 1 flagR c0102 0 32 := tagJoin part0to16 part16to32
theorem part32to48 : RegionTag forest book 1 flagR c0102 32 16 := ⟨by decide +kernel⟩
theorem part48to64 : RegionTag forest book 1 flagR c0102 48 16 := ⟨by decide +kernel⟩
theorem part32to64 : RegionTag forest book 1 flagR c0102 32 32 := tagJoin part32to48 part48to64
theorem part0to64 : RegionTag forest book 1 flagR c0102 0 64 := tagJoin part0to32 part32to64
theorem part64to80 : RegionTag forest book 1 flagR c0102 64 16 := ⟨by decide +kernel⟩
theorem part80to96 : RegionTag forest book 1 flagR c0102 80 16 := ⟨by decide +kernel⟩
theorem part64to96 : RegionTag forest book 1 flagR c0102 64 32 := tagJoin part64to80 part80to96
theorem part96to112 : RegionTag forest book 1 flagR c0102 96 16 := ⟨by decide +kernel⟩
theorem part112to128 : RegionTag forest book 1 flagR c0102 112 16 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 1 flagR c0102 128 16 := ⟨by decide +kernel⟩
theorem part112to144 : RegionTag forest book 1 flagR c0102 112 32 := tagJoin part112to128 part128to144
theorem part96to144 : RegionTag forest book 1 flagR c0102 96 48 := tagJoin part96to112 part112to144
theorem part64to144 : RegionTag forest book 1 flagR c0102 64 80 := tagJoin part64to96 part96to144
theorem part0to144 : RegionTag forest book 1 flagR c0102 0 144 := tagJoin part0to64 part64to144
theorem part144to160 : RegionTag forest book 1 flagR c0102 144 16 := ⟨by decide +kernel⟩
theorem part160to176 : RegionTag forest book 1 flagR c0102 160 16 := ⟨by decide +kernel⟩
theorem part144to176 : RegionTag forest book 1 flagR c0102 144 32 := tagJoin part144to160 part160to176
theorem part176to192 : RegionTag forest book 1 flagR c0102 176 16 := ⟨by decide +kernel⟩
theorem part192to208 : RegionTag forest book 1 flagR c0102 192 16 := ⟨by decide +kernel⟩
theorem part176to208 : RegionTag forest book 1 flagR c0102 176 32 := tagJoin part176to192 part192to208
theorem part144to208 : RegionTag forest book 1 flagR c0102 144 64 := tagJoin part144to176 part176to208
theorem part208to224 : RegionTag forest book 1 flagR c0102 208 16 := ⟨by decide +kernel⟩
theorem part224to240 : RegionTag forest book 1 flagR c0102 224 16 := ⟨by decide +kernel⟩
theorem part208to240 : RegionTag forest book 1 flagR c0102 208 32 := tagJoin part208to224 part224to240
theorem part240to256 : RegionTag forest book 1 flagR c0102 240 16 := ⟨by decide +kernel⟩
theorem part256to272 : RegionTag forest book 1 flagR c0102 256 16 := ⟨by decide +kernel⟩
theorem part272to280 : RegionTag forest book 1 flagR c0102 272 8 := ⟨by decide +kernel⟩
theorem part256to280 : RegionTag forest book 1 flagR c0102 256 24 := tagJoin part256to272 part272to280
theorem part240to280 : RegionTag forest book 1 flagR c0102 240 40 := tagJoin part240to256 part256to280
theorem part208to280 : RegionTag forest book 1 flagR c0102 208 72 := tagJoin part208to240 part240to280
theorem part144to280 : RegionTag forest book 1 flagR c0102 144 136 := tagJoin part144to208 part208to280
theorem part0to280 : RegionTag forest book 1 flagR c0102 0 280 := tagJoin part0to144 part144to280

theorem complete : Complete forest book 1 paymentL paymentR flagL flagR c0102 :=
  tagFinish colsCount clean funds okforest part0to280

end EdenSix.Rk01020
#print axioms EdenSix.Rk01020.complete
