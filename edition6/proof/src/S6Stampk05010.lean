import S6Tag
import S6Forestk05010
import S6Raw0501

namespace EdenSix.Rk05010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0501.length = 296 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest346 : LeftTag (leftPass book paymentL 5 flagL) branchforest346 := ⟨by decide +kernel⟩
theorem okbranchforest574 : LeftTag (leftPass book paymentL 5 flagL) branchforest574 := ⟨by decide +kernel⟩
theorem okbranchforest575 : LeftTag (leftPass book paymentL 5 flagL) branchforest575 := tagTree (k:=9250) okbranchforest346 okbranchforest574
theorem okbranchforest630 : LeftTag (leftPass book paymentL 5 flagL) branchforest630 := ⟨by decide +kernel⟩
theorem okbranchforest656 : LeftTag (leftPass book paymentL 5 flagL) branchforest656 := ⟨by decide +kernel⟩
theorem okbranchforest657 : LeftTag (leftPass book paymentL 5 flagL) branchforest657 := tagTree (k:=14789) okbranchforest630 okbranchforest656
theorem okbranchforest658 : LeftTag (leftPass book paymentL 5 flagL) branchforest658 := tagTree (k:=24025) okbranchforest575 okbranchforest657
theorem okforest : LeftTag (leftPass book paymentL 5 flagL) forest := tagShift (k:=77) okbranchforest658
theorem part0to16 : RegionTag forest book 5 flagR c0501 0 16 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 5 flagR c0501 16 16 := ⟨by decide +kernel⟩
theorem part0to32 : RegionTag forest book 5 flagR c0501 0 32 := tagJoin part0to16 part16to32
theorem part32to48 : RegionTag forest book 5 flagR c0501 32 16 := ⟨by decide +kernel⟩
theorem part48to64 : RegionTag forest book 5 flagR c0501 48 16 := ⟨by decide +kernel⟩
theorem part32to64 : RegionTag forest book 5 flagR c0501 32 32 := tagJoin part32to48 part48to64
theorem part0to64 : RegionTag forest book 5 flagR c0501 0 64 := tagJoin part0to32 part32to64
theorem part64to80 : RegionTag forest book 5 flagR c0501 64 16 := ⟨by decide +kernel⟩
theorem part80to96 : RegionTag forest book 5 flagR c0501 80 16 := ⟨by decide +kernel⟩
theorem part64to96 : RegionTag forest book 5 flagR c0501 64 32 := tagJoin part64to80 part80to96
theorem part96to112 : RegionTag forest book 5 flagR c0501 96 16 := ⟨by decide +kernel⟩
theorem part112to128 : RegionTag forest book 5 flagR c0501 112 16 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 5 flagR c0501 128 16 := ⟨by decide +kernel⟩
theorem part112to144 : RegionTag forest book 5 flagR c0501 112 32 := tagJoin part112to128 part128to144
theorem part96to144 : RegionTag forest book 5 flagR c0501 96 48 := tagJoin part96to112 part112to144
theorem part64to144 : RegionTag forest book 5 flagR c0501 64 80 := tagJoin part64to96 part96to144
theorem part0to144 : RegionTag forest book 5 flagR c0501 0 144 := tagJoin part0to64 part64to144
theorem part144to160 : RegionTag forest book 5 flagR c0501 144 16 := ⟨by decide +kernel⟩
theorem part160to176 : RegionTag forest book 5 flagR c0501 160 16 := ⟨by decide +kernel⟩
theorem part144to176 : RegionTag forest book 5 flagR c0501 144 32 := tagJoin part144to160 part160to176
theorem part176to192 : RegionTag forest book 5 flagR c0501 176 16 := ⟨by decide +kernel⟩
theorem part192to208 : RegionTag forest book 5 flagR c0501 192 16 := ⟨by decide +kernel⟩
theorem part208to224 : RegionTag forest book 5 flagR c0501 208 16 := ⟨by decide +kernel⟩
theorem part192to224 : RegionTag forest book 5 flagR c0501 192 32 := tagJoin part192to208 part208to224
theorem part176to224 : RegionTag forest book 5 flagR c0501 176 48 := tagJoin part176to192 part192to224
theorem part144to224 : RegionTag forest book 5 flagR c0501 144 80 := tagJoin part144to176 part176to224
theorem part224to240 : RegionTag forest book 5 flagR c0501 224 16 := ⟨by decide +kernel⟩
theorem part240to256 : RegionTag forest book 5 flagR c0501 240 16 := ⟨by decide +kernel⟩
theorem part224to256 : RegionTag forest book 5 flagR c0501 224 32 := tagJoin part224to240 part240to256
theorem part256to272 : RegionTag forest book 5 flagR c0501 256 16 := ⟨by decide +kernel⟩
theorem part272to288 : RegionTag forest book 5 flagR c0501 272 16 := ⟨by decide +kernel⟩
theorem part288to296 : RegionTag forest book 5 flagR c0501 288 8 := ⟨by decide +kernel⟩
theorem part272to296 : RegionTag forest book 5 flagR c0501 272 24 := tagJoin part272to288 part288to296
theorem part256to296 : RegionTag forest book 5 flagR c0501 256 40 := tagJoin part256to272 part272to296
theorem part224to296 : RegionTag forest book 5 flagR c0501 224 72 := tagJoin part224to256 part256to296
theorem part144to296 : RegionTag forest book 5 flagR c0501 144 152 := tagJoin part144to224 part224to296
theorem part0to296 : RegionTag forest book 5 flagR c0501 0 296 := tagJoin part0to144 part144to296

theorem complete : Complete forest book 5 paymentL paymentR flagL flagR c0501 :=
  tagFinish colsCount clean funds okforest part0to296

end EdenSix.Rk05010
#print axioms EdenSix.Rk05010.complete
