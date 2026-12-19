import S6Tag
import S6Forestk11110
import S6Raw1111

namespace EdenSix.Rk11110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c1111.length = 320 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest352 : LeftTag (leftPass book paymentL 11 flagL) branchforest352 := ⟨by decide +kernel⟩
theorem okbranchforest573 : LeftTag (leftPass book paymentL 11 flagL) branchforest573 := ⟨by decide +kernel⟩
theorem okbranchforest574 : LeftTag (leftPass book paymentL 11 flagL) branchforest574 := tagTree (k:=9252) okbranchforest352 okbranchforest573
theorem okbranchforest627 : LeftTag (leftPass book paymentL 11 flagL) branchforest627 := ⟨by decide +kernel⟩
theorem okbranchforest654 : LeftTag (leftPass book paymentL 11 flagL) branchforest654 := ⟨by decide +kernel⟩
theorem okbranchforest655 : LeftTag (leftPass book paymentL 11 flagL) branchforest655 := tagTree (k:=14789) okbranchforest627 okbranchforest654
theorem okbranchforest656 : LeftTag (leftPass book paymentL 11 flagL) branchforest656 := tagTree (k:=24025) okbranchforest574 okbranchforest655
theorem okforest : LeftTag (leftPass book paymentL 11 flagL) forest := tagShift (k:=77) okbranchforest656
theorem part0to16 : RegionTag forest book 11 flagR c1111 0 16 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 11 flagR c1111 16 16 := ⟨by decide +kernel⟩
theorem part0to32 : RegionTag forest book 11 flagR c1111 0 32 := tagJoin part0to16 part16to32
theorem part32to48 : RegionTag forest book 11 flagR c1111 32 16 := ⟨by decide +kernel⟩
theorem part48to64 : RegionTag forest book 11 flagR c1111 48 16 := ⟨by decide +kernel⟩
theorem part64to80 : RegionTag forest book 11 flagR c1111 64 16 := ⟨by decide +kernel⟩
theorem part48to80 : RegionTag forest book 11 flagR c1111 48 32 := tagJoin part48to64 part64to80
theorem part32to80 : RegionTag forest book 11 flagR c1111 32 48 := tagJoin part32to48 part48to80
theorem part0to80 : RegionTag forest book 11 flagR c1111 0 80 := tagJoin part0to32 part32to80
theorem part80to96 : RegionTag forest book 11 flagR c1111 80 16 := ⟨by decide +kernel⟩
theorem part96to112 : RegionTag forest book 11 flagR c1111 96 16 := ⟨by decide +kernel⟩
theorem part80to112 : RegionTag forest book 11 flagR c1111 80 32 := tagJoin part80to96 part96to112
theorem part112to128 : RegionTag forest book 11 flagR c1111 112 16 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 11 flagR c1111 128 16 := ⟨by decide +kernel⟩
theorem part144to160 : RegionTag forest book 11 flagR c1111 144 16 := ⟨by decide +kernel⟩
theorem part128to160 : RegionTag forest book 11 flagR c1111 128 32 := tagJoin part128to144 part144to160
theorem part112to160 : RegionTag forest book 11 flagR c1111 112 48 := tagJoin part112to128 part128to160
theorem part80to160 : RegionTag forest book 11 flagR c1111 80 80 := tagJoin part80to112 part112to160
theorem part0to160 : RegionTag forest book 11 flagR c1111 0 160 := tagJoin part0to80 part80to160
theorem part160to176 : RegionTag forest book 11 flagR c1111 160 16 := ⟨by decide +kernel⟩
theorem part176to192 : RegionTag forest book 11 flagR c1111 176 16 := ⟨by decide +kernel⟩
theorem part160to192 : RegionTag forest book 11 flagR c1111 160 32 := tagJoin part160to176 part176to192
theorem part192to208 : RegionTag forest book 11 flagR c1111 192 16 := ⟨by decide +kernel⟩
theorem part208to224 : RegionTag forest book 11 flagR c1111 208 16 := ⟨by decide +kernel⟩
theorem part224to240 : RegionTag forest book 11 flagR c1111 224 16 := ⟨by decide +kernel⟩
theorem part208to240 : RegionTag forest book 11 flagR c1111 208 32 := tagJoin part208to224 part224to240
theorem part192to240 : RegionTag forest book 11 flagR c1111 192 48 := tagJoin part192to208 part208to240
theorem part160to240 : RegionTag forest book 11 flagR c1111 160 80 := tagJoin part160to192 part192to240
theorem part240to256 : RegionTag forest book 11 flagR c1111 240 16 := ⟨by decide +kernel⟩
theorem part256to272 : RegionTag forest book 11 flagR c1111 256 16 := ⟨by decide +kernel⟩
theorem part240to272 : RegionTag forest book 11 flagR c1111 240 32 := tagJoin part240to256 part256to272
theorem part272to288 : RegionTag forest book 11 flagR c1111 272 16 := ⟨by decide +kernel⟩
theorem part288to304 : RegionTag forest book 11 flagR c1111 288 16 := ⟨by decide +kernel⟩
theorem part304to320 : RegionTag forest book 11 flagR c1111 304 16 := ⟨by decide +kernel⟩
theorem part288to320 : RegionTag forest book 11 flagR c1111 288 32 := tagJoin part288to304 part304to320
theorem part272to320 : RegionTag forest book 11 flagR c1111 272 48 := tagJoin part272to288 part288to320
theorem part240to320 : RegionTag forest book 11 flagR c1111 240 80 := tagJoin part240to272 part272to320
theorem part160to320 : RegionTag forest book 11 flagR c1111 160 160 := tagJoin part160to240 part240to320
theorem part0to320 : RegionTag forest book 11 flagR c1111 0 320 := tagJoin part0to160 part160to320

theorem complete : Complete forest book 11 paymentL paymentR flagL flagR c1111 :=
  tagFinish colsCount clean funds okforest part0to320

end EdenSix.Rk11110
#print axioms EdenSix.Rk11110.complete
