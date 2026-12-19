import S6Tag
import S6Forestk03120
import S6Raw0312

namespace EdenSix.Rk03120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0312.length = 288 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest382 : LeftTag (leftPass book paymentL 3 flagL) branchforest382 := ⟨by decide +kernel⟩
theorem okbranchforest565 : LeftTag (leftPass book paymentL 3 flagL) branchforest565 := ⟨by decide +kernel⟩
theorem okbranchforest566 : LeftTag (leftPass book paymentL 3 flagL) branchforest566 := tagTree (k:=11095) okbranchforest382 okbranchforest565
theorem okbranchforest645 : LeftTag (leftPass book paymentL 3 flagL) branchforest645 := ⟨by decide +kernel⟩
theorem okbranchforest685 : LeftTag (leftPass book paymentL 3 flagL) branchforest685 := ⟨by decide +kernel⟩
theorem okbranchforest686 : LeftTag (leftPass book paymentL 3 flagL) branchforest686 := tagTree (k:=14174) okbranchforest645 okbranchforest685
theorem okbranchforest687 : LeftTag (leftPass book paymentL 3 flagL) branchforest687 := tagTree (k:=25880) okbranchforest566 okbranchforest686
theorem okforest : LeftTag (leftPass book paymentL 3 flagL) forest := tagShift (k:=77) okbranchforest687
theorem part0to16 : RegionTag forest book 3 flagR c0312 0 16 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 3 flagR c0312 16 16 := ⟨by decide +kernel⟩
theorem part0to32 : RegionTag forest book 3 flagR c0312 0 32 := tagJoin part0to16 part16to32
theorem part32to48 : RegionTag forest book 3 flagR c0312 32 16 := ⟨by decide +kernel⟩
theorem part48to64 : RegionTag forest book 3 flagR c0312 48 16 := ⟨by decide +kernel⟩
theorem part32to64 : RegionTag forest book 3 flagR c0312 32 32 := tagJoin part32to48 part48to64
theorem part0to64 : RegionTag forest book 3 flagR c0312 0 64 := tagJoin part0to32 part32to64
theorem part64to80 : RegionTag forest book 3 flagR c0312 64 16 := ⟨by decide +kernel⟩
theorem part80to96 : RegionTag forest book 3 flagR c0312 80 16 := ⟨by decide +kernel⟩
theorem part64to96 : RegionTag forest book 3 flagR c0312 64 32 := tagJoin part64to80 part80to96
theorem part96to112 : RegionTag forest book 3 flagR c0312 96 16 := ⟨by decide +kernel⟩
theorem part112to128 : RegionTag forest book 3 flagR c0312 112 16 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 3 flagR c0312 128 16 := ⟨by decide +kernel⟩
theorem part112to144 : RegionTag forest book 3 flagR c0312 112 32 := tagJoin part112to128 part128to144
theorem part96to144 : RegionTag forest book 3 flagR c0312 96 48 := tagJoin part96to112 part112to144
theorem part64to144 : RegionTag forest book 3 flagR c0312 64 80 := tagJoin part64to96 part96to144
theorem part0to144 : RegionTag forest book 3 flagR c0312 0 144 := tagJoin part0to64 part64to144
theorem part144to160 : RegionTag forest book 3 flagR c0312 144 16 := ⟨by decide +kernel⟩
theorem part160to176 : RegionTag forest book 3 flagR c0312 160 16 := ⟨by decide +kernel⟩
theorem part144to176 : RegionTag forest book 3 flagR c0312 144 32 := tagJoin part144to160 part160to176
theorem part176to192 : RegionTag forest book 3 flagR c0312 176 16 := ⟨by decide +kernel⟩
theorem part192to208 : RegionTag forest book 3 flagR c0312 192 16 := ⟨by decide +kernel⟩
theorem part176to208 : RegionTag forest book 3 flagR c0312 176 32 := tagJoin part176to192 part192to208
theorem part144to208 : RegionTag forest book 3 flagR c0312 144 64 := tagJoin part144to176 part176to208
theorem part208to224 : RegionTag forest book 3 flagR c0312 208 16 := ⟨by decide +kernel⟩
theorem part224to240 : RegionTag forest book 3 flagR c0312 224 16 := ⟨by decide +kernel⟩
theorem part208to240 : RegionTag forest book 3 flagR c0312 208 32 := tagJoin part208to224 part224to240
theorem part240to256 : RegionTag forest book 3 flagR c0312 240 16 := ⟨by decide +kernel⟩
theorem part256to272 : RegionTag forest book 3 flagR c0312 256 16 := ⟨by decide +kernel⟩
theorem part272to288 : RegionTag forest book 3 flagR c0312 272 16 := ⟨by decide +kernel⟩
theorem part256to288 : RegionTag forest book 3 flagR c0312 256 32 := tagJoin part256to272 part272to288
theorem part240to288 : RegionTag forest book 3 flagR c0312 240 48 := tagJoin part240to256 part256to288
theorem part208to288 : RegionTag forest book 3 flagR c0312 208 80 := tagJoin part208to240 part240to288
theorem part144to288 : RegionTag forest book 3 flagR c0312 144 144 := tagJoin part144to208 part208to288
theorem part0to288 : RegionTag forest book 3 flagR c0312 0 288 := tagJoin part0to144 part144to288

theorem complete : Complete forest book 3 paymentL paymentR flagL flagR c0312 :=
  tagFinish colsCount clean funds okforest part0to288

end EdenSix.Rk03120
#print axioms EdenSix.Rk03120.complete
