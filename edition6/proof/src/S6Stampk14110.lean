import S6Tag
import S6Forestk14110
import S6Raw1411

namespace EdenSix.Rk14110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c1411.length = 332 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest352 : LeftTag (leftPass book paymentL 14 flagL) branchforest352 := ⟨by decide +kernel⟩
theorem okbranchforest573 : LeftTag (leftPass book paymentL 14 flagL) branchforest573 := ⟨by decide +kernel⟩
theorem okbranchforest574 : LeftTag (leftPass book paymentL 14 flagL) branchforest574 := tagTree (k:=9252) okbranchforest352 okbranchforest573
theorem okbranchforest627 : LeftTag (leftPass book paymentL 14 flagL) branchforest627 := ⟨by decide +kernel⟩
theorem okbranchforest654 : LeftTag (leftPass book paymentL 14 flagL) branchforest654 := ⟨by decide +kernel⟩
theorem okbranchforest655 : LeftTag (leftPass book paymentL 14 flagL) branchforest655 := tagTree (k:=14789) okbranchforest627 okbranchforest654
theorem okbranchforest656 : LeftTag (leftPass book paymentL 14 flagL) branchforest656 := tagTree (k:=24025) okbranchforest574 okbranchforest655
theorem okforest : LeftTag (leftPass book paymentL 14 flagL) forest := tagShift (k:=77) okbranchforest656
theorem part0to16 : RegionTag forest book 14 flagR c1411 0 16 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 14 flagR c1411 16 16 := ⟨by decide +kernel⟩
theorem part0to32 : RegionTag forest book 14 flagR c1411 0 32 := tagJoin part0to16 part16to32
theorem part32to48 : RegionTag forest book 14 flagR c1411 32 16 := ⟨by decide +kernel⟩
theorem part48to64 : RegionTag forest book 14 flagR c1411 48 16 := ⟨by decide +kernel⟩
theorem part64to80 : RegionTag forest book 14 flagR c1411 64 16 := ⟨by decide +kernel⟩
theorem part48to80 : RegionTag forest book 14 flagR c1411 48 32 := tagJoin part48to64 part64to80
theorem part32to80 : RegionTag forest book 14 flagR c1411 32 48 := tagJoin part32to48 part48to80
theorem part0to80 : RegionTag forest book 14 flagR c1411 0 80 := tagJoin part0to32 part32to80
theorem part80to96 : RegionTag forest book 14 flagR c1411 80 16 := ⟨by decide +kernel⟩
theorem part96to112 : RegionTag forest book 14 flagR c1411 96 16 := ⟨by decide +kernel⟩
theorem part80to112 : RegionTag forest book 14 flagR c1411 80 32 := tagJoin part80to96 part96to112
theorem part112to128 : RegionTag forest book 14 flagR c1411 112 16 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 14 flagR c1411 128 16 := ⟨by decide +kernel⟩
theorem part144to160 : RegionTag forest book 14 flagR c1411 144 16 := ⟨by decide +kernel⟩
theorem part128to160 : RegionTag forest book 14 flagR c1411 128 32 := tagJoin part128to144 part144to160
theorem part112to160 : RegionTag forest book 14 flagR c1411 112 48 := tagJoin part112to128 part128to160
theorem part80to160 : RegionTag forest book 14 flagR c1411 80 80 := tagJoin part80to112 part112to160
theorem part0to160 : RegionTag forest book 14 flagR c1411 0 160 := tagJoin part0to80 part80to160
theorem part160to176 : RegionTag forest book 14 flagR c1411 160 16 := ⟨by decide +kernel⟩
theorem part176to192 : RegionTag forest book 14 flagR c1411 176 16 := ⟨by decide +kernel⟩
theorem part160to192 : RegionTag forest book 14 flagR c1411 160 32 := tagJoin part160to176 part176to192
theorem part192to208 : RegionTag forest book 14 flagR c1411 192 16 := ⟨by decide +kernel⟩
theorem part208to224 : RegionTag forest book 14 flagR c1411 208 16 := ⟨by decide +kernel⟩
theorem part224to240 : RegionTag forest book 14 flagR c1411 224 16 := ⟨by decide +kernel⟩
theorem part208to240 : RegionTag forest book 14 flagR c1411 208 32 := tagJoin part208to224 part224to240
theorem part192to240 : RegionTag forest book 14 flagR c1411 192 48 := tagJoin part192to208 part208to240
theorem part160to240 : RegionTag forest book 14 flagR c1411 160 80 := tagJoin part160to192 part192to240
theorem part240to256 : RegionTag forest book 14 flagR c1411 240 16 := ⟨by decide +kernel⟩
theorem part256to272 : RegionTag forest book 14 flagR c1411 256 16 := ⟨by decide +kernel⟩
theorem part272to288 : RegionTag forest book 14 flagR c1411 272 16 := ⟨by decide +kernel⟩
theorem part256to288 : RegionTag forest book 14 flagR c1411 256 32 := tagJoin part256to272 part272to288
theorem part240to288 : RegionTag forest book 14 flagR c1411 240 48 := tagJoin part240to256 part256to288
theorem part288to304 : RegionTag forest book 14 flagR c1411 288 16 := ⟨by decide +kernel⟩
theorem part304to320 : RegionTag forest book 14 flagR c1411 304 16 := ⟨by decide +kernel⟩
theorem part320to332 : RegionTag forest book 14 flagR c1411 320 12 := ⟨by decide +kernel⟩
theorem part304to332 : RegionTag forest book 14 flagR c1411 304 28 := tagJoin part304to320 part320to332
theorem part288to332 : RegionTag forest book 14 flagR c1411 288 44 := tagJoin part288to304 part304to332
theorem part240to332 : RegionTag forest book 14 flagR c1411 240 92 := tagJoin part240to288 part288to332
theorem part160to332 : RegionTag forest book 14 flagR c1411 160 172 := tagJoin part160to240 part240to332
theorem part0to332 : RegionTag forest book 14 flagR c1411 0 332 := tagJoin part0to160 part160to332

theorem complete : Complete forest book 14 paymentL paymentR flagL flagR c1411 :=
  tagFinish colsCount clean funds okforest part0to332

end EdenSix.Rk14110
#print axioms EdenSix.Rk14110.complete
