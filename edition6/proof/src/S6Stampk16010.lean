import S6Tag
import S6Forestk16010
import S6Raw1601

namespace EdenSix.Rk16010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c1601.length = 340 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest352 : LeftTag (leftPass book paymentL 16 flagL) branchforest352 := ⟨by decide +kernel⟩
theorem okbranchforest573 : LeftTag (leftPass book paymentL 16 flagL) branchforest573 := ⟨by decide +kernel⟩
theorem okbranchforest574 : LeftTag (leftPass book paymentL 16 flagL) branchforest574 := tagTree (k:=9252) okbranchforest352 okbranchforest573
theorem okbranchforest627 : LeftTag (leftPass book paymentL 16 flagL) branchforest627 := ⟨by decide +kernel⟩
theorem okbranchforest654 : LeftTag (leftPass book paymentL 16 flagL) branchforest654 := ⟨by decide +kernel⟩
theorem okbranchforest655 : LeftTag (leftPass book paymentL 16 flagL) branchforest655 := tagTree (k:=14789) okbranchforest627 okbranchforest654
theorem okbranchforest656 : LeftTag (leftPass book paymentL 16 flagL) branchforest656 := tagTree (k:=24025) okbranchforest574 okbranchforest655
theorem okforest : LeftTag (leftPass book paymentL 16 flagL) forest := tagShift (k:=77) okbranchforest656
theorem part0to16 : RegionTag forest book 16 flagR c1601 0 16 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 16 flagR c1601 16 16 := ⟨by decide +kernel⟩
theorem part0to32 : RegionTag forest book 16 flagR c1601 0 32 := tagJoin part0to16 part16to32
theorem part32to48 : RegionTag forest book 16 flagR c1601 32 16 := ⟨by decide +kernel⟩
theorem part48to64 : RegionTag forest book 16 flagR c1601 48 16 := ⟨by decide +kernel⟩
theorem part64to80 : RegionTag forest book 16 flagR c1601 64 16 := ⟨by decide +kernel⟩
theorem part48to80 : RegionTag forest book 16 flagR c1601 48 32 := tagJoin part48to64 part64to80
theorem part32to80 : RegionTag forest book 16 flagR c1601 32 48 := tagJoin part32to48 part48to80
theorem part0to80 : RegionTag forest book 16 flagR c1601 0 80 := tagJoin part0to32 part32to80
theorem part80to96 : RegionTag forest book 16 flagR c1601 80 16 := ⟨by decide +kernel⟩
theorem part96to112 : RegionTag forest book 16 flagR c1601 96 16 := ⟨by decide +kernel⟩
theorem part112to128 : RegionTag forest book 16 flagR c1601 112 16 := ⟨by decide +kernel⟩
theorem part96to128 : RegionTag forest book 16 flagR c1601 96 32 := tagJoin part96to112 part112to128
theorem part80to128 : RegionTag forest book 16 flagR c1601 80 48 := tagJoin part80to96 part96to128
theorem part128to144 : RegionTag forest book 16 flagR c1601 128 16 := ⟨by decide +kernel⟩
theorem part144to160 : RegionTag forest book 16 flagR c1601 144 16 := ⟨by decide +kernel⟩
theorem part160to176 : RegionTag forest book 16 flagR c1601 160 16 := ⟨by decide +kernel⟩
theorem part144to176 : RegionTag forest book 16 flagR c1601 144 32 := tagJoin part144to160 part160to176
theorem part128to176 : RegionTag forest book 16 flagR c1601 128 48 := tagJoin part128to144 part144to176
theorem part80to176 : RegionTag forest book 16 flagR c1601 80 96 := tagJoin part80to128 part128to176
theorem part0to176 : RegionTag forest book 16 flagR c1601 0 176 := tagJoin part0to80 part80to176
theorem part176to192 : RegionTag forest book 16 flagR c1601 176 16 := ⟨by decide +kernel⟩
theorem part192to208 : RegionTag forest book 16 flagR c1601 192 16 := ⟨by decide +kernel⟩
theorem part176to208 : RegionTag forest book 16 flagR c1601 176 32 := tagJoin part176to192 part192to208
theorem part208to224 : RegionTag forest book 16 flagR c1601 208 16 := ⟨by decide +kernel⟩
theorem part224to240 : RegionTag forest book 16 flagR c1601 224 16 := ⟨by decide +kernel⟩
theorem part240to256 : RegionTag forest book 16 flagR c1601 240 16 := ⟨by decide +kernel⟩
theorem part224to256 : RegionTag forest book 16 flagR c1601 224 32 := tagJoin part224to240 part240to256
theorem part208to256 : RegionTag forest book 16 flagR c1601 208 48 := tagJoin part208to224 part224to256
theorem part176to256 : RegionTag forest book 16 flagR c1601 176 80 := tagJoin part176to208 part208to256
theorem part256to272 : RegionTag forest book 16 flagR c1601 256 16 := ⟨by decide +kernel⟩
theorem part272to288 : RegionTag forest book 16 flagR c1601 272 16 := ⟨by decide +kernel⟩
theorem part288to304 : RegionTag forest book 16 flagR c1601 288 16 := ⟨by decide +kernel⟩
theorem part272to304 : RegionTag forest book 16 flagR c1601 272 32 := tagJoin part272to288 part288to304
theorem part256to304 : RegionTag forest book 16 flagR c1601 256 48 := tagJoin part256to272 part272to304
theorem part304to320 : RegionTag forest book 16 flagR c1601 304 16 := ⟨by decide +kernel⟩
theorem part320to336 : RegionTag forest book 16 flagR c1601 320 16 := ⟨by decide +kernel⟩
theorem part336to340 : RegionTag forest book 16 flagR c1601 336 4 := ⟨by decide +kernel⟩
theorem part320to340 : RegionTag forest book 16 flagR c1601 320 20 := tagJoin part320to336 part336to340
theorem part304to340 : RegionTag forest book 16 flagR c1601 304 36 := tagJoin part304to320 part320to340
theorem part256to340 : RegionTag forest book 16 flagR c1601 256 84 := tagJoin part256to304 part304to340
theorem part176to340 : RegionTag forest book 16 flagR c1601 176 164 := tagJoin part176to256 part256to340
theorem part0to340 : RegionTag forest book 16 flagR c1601 0 340 := tagJoin part0to176 part176to340

theorem complete : Complete forest book 16 paymentL paymentR flagL flagR c1601 :=
  tagFinish colsCount clean funds okforest part0to340

end EdenSix.Rk16010
#print axioms EdenSix.Rk16010.complete
