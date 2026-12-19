import S6Tag
import S6Forestk06010
import S6Raw0601

namespace EdenSix.Rk06010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0601.length = 300 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest344 : LeftTag (leftPass book paymentL 6 flagL) branchforest344 := ⟨by decide +kernel⟩
theorem okbranchforest573 : LeftTag (leftPass book paymentL 6 flagL) branchforest573 := ⟨by decide +kernel⟩
theorem okbranchforest574 : LeftTag (leftPass book paymentL 6 flagL) branchforest574 := tagTree (k:=9252) okbranchforest344 okbranchforest573
theorem okbranchforest627 : LeftTag (leftPass book paymentL 6 flagL) branchforest627 := ⟨by decide +kernel⟩
theorem okbranchforest654 : LeftTag (leftPass book paymentL 6 flagL) branchforest654 := ⟨by decide +kernel⟩
theorem okbranchforest655 : LeftTag (leftPass book paymentL 6 flagL) branchforest655 := tagTree (k:=14789) okbranchforest627 okbranchforest654
theorem okbranchforest656 : LeftTag (leftPass book paymentL 6 flagL) branchforest656 := tagTree (k:=24025) okbranchforest574 okbranchforest655
theorem okforest : LeftTag (leftPass book paymentL 6 flagL) forest := tagShift (k:=77) okbranchforest656
theorem part0to16 : RegionTag forest book 6 flagR c0601 0 16 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 6 flagR c0601 16 16 := ⟨by decide +kernel⟩
theorem part0to32 : RegionTag forest book 6 flagR c0601 0 32 := tagJoin part0to16 part16to32
theorem part32to48 : RegionTag forest book 6 flagR c0601 32 16 := ⟨by decide +kernel⟩
theorem part48to64 : RegionTag forest book 6 flagR c0601 48 16 := ⟨by decide +kernel⟩
theorem part32to64 : RegionTag forest book 6 flagR c0601 32 32 := tagJoin part32to48 part48to64
theorem part0to64 : RegionTag forest book 6 flagR c0601 0 64 := tagJoin part0to32 part32to64
theorem part64to80 : RegionTag forest book 6 flagR c0601 64 16 := ⟨by decide +kernel⟩
theorem part80to96 : RegionTag forest book 6 flagR c0601 80 16 := ⟨by decide +kernel⟩
theorem part64to96 : RegionTag forest book 6 flagR c0601 64 32 := tagJoin part64to80 part80to96
theorem part96to112 : RegionTag forest book 6 flagR c0601 96 16 := ⟨by decide +kernel⟩
theorem part112to128 : RegionTag forest book 6 flagR c0601 112 16 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 6 flagR c0601 128 16 := ⟨by decide +kernel⟩
theorem part112to144 : RegionTag forest book 6 flagR c0601 112 32 := tagJoin part112to128 part128to144
theorem part96to144 : RegionTag forest book 6 flagR c0601 96 48 := tagJoin part96to112 part112to144
theorem part64to144 : RegionTag forest book 6 flagR c0601 64 80 := tagJoin part64to96 part96to144
theorem part0to144 : RegionTag forest book 6 flagR c0601 0 144 := tagJoin part0to64 part64to144
theorem part144to160 : RegionTag forest book 6 flagR c0601 144 16 := ⟨by decide +kernel⟩
theorem part160to176 : RegionTag forest book 6 flagR c0601 160 16 := ⟨by decide +kernel⟩
theorem part144to176 : RegionTag forest book 6 flagR c0601 144 32 := tagJoin part144to160 part160to176
theorem part176to192 : RegionTag forest book 6 flagR c0601 176 16 := ⟨by decide +kernel⟩
theorem part192to208 : RegionTag forest book 6 flagR c0601 192 16 := ⟨by decide +kernel⟩
theorem part208to224 : RegionTag forest book 6 flagR c0601 208 16 := ⟨by decide +kernel⟩
theorem part192to224 : RegionTag forest book 6 flagR c0601 192 32 := tagJoin part192to208 part208to224
theorem part176to224 : RegionTag forest book 6 flagR c0601 176 48 := tagJoin part176to192 part192to224
theorem part144to224 : RegionTag forest book 6 flagR c0601 144 80 := tagJoin part144to176 part176to224
theorem part224to240 : RegionTag forest book 6 flagR c0601 224 16 := ⟨by decide +kernel⟩
theorem part240to256 : RegionTag forest book 6 flagR c0601 240 16 := ⟨by decide +kernel⟩
theorem part224to256 : RegionTag forest book 6 flagR c0601 224 32 := tagJoin part224to240 part240to256
theorem part256to272 : RegionTag forest book 6 flagR c0601 256 16 := ⟨by decide +kernel⟩
theorem part272to288 : RegionTag forest book 6 flagR c0601 272 16 := ⟨by decide +kernel⟩
theorem part288to300 : RegionTag forest book 6 flagR c0601 288 12 := ⟨by decide +kernel⟩
theorem part272to300 : RegionTag forest book 6 flagR c0601 272 28 := tagJoin part272to288 part288to300
theorem part256to300 : RegionTag forest book 6 flagR c0601 256 44 := tagJoin part256to272 part272to300
theorem part224to300 : RegionTag forest book 6 flagR c0601 224 76 := tagJoin part224to256 part256to300
theorem part144to300 : RegionTag forest book 6 flagR c0601 144 156 := tagJoin part144to224 part224to300
theorem part0to300 : RegionTag forest book 6 flagR c0601 0 300 := tagJoin part0to144 part144to300

theorem complete : Complete forest book 6 paymentL paymentR flagL flagR c0601 :=
  tagFinish colsCount clean funds okforest part0to300

end EdenSix.Rk06010
#print axioms EdenSix.Rk06010.complete
