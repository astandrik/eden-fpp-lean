import S6Tag
import S6Forestk03220
import S6Raw0322

namespace EdenSix.Rk03220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0322.length = 288 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest382 : LeftTag (leftPass book paymentL 3 flagL) branchforest382 := ⟨by decide +kernel⟩
theorem okbranchforest562 : LeftTag (leftPass book paymentL 3 flagL) branchforest562 := ⟨by decide +kernel⟩
theorem okbranchforest563 : LeftTag (leftPass book paymentL 3 flagL) branchforest563 := tagTree (k:=11095) okbranchforest382 okbranchforest562
theorem okbranchforest655 : LeftTag (leftPass book paymentL 3 flagL) branchforest655 := ⟨by decide +kernel⟩
theorem okbranchforest697 : LeftTag (leftPass book paymentL 3 flagL) branchforest697 := ⟨by decide +kernel⟩
theorem okbranchforest698 : LeftTag (leftPass book paymentL 3 flagL) branchforest698 := tagTree (k:=14173) okbranchforest655 okbranchforest697
theorem okbranchforest699 : LeftTag (leftPass book paymentL 3 flagL) branchforest699 := tagTree (k:=25881) okbranchforest563 okbranchforest698
theorem okforest : LeftTag (leftPass book paymentL 3 flagL) forest := tagShift (k:=77) okbranchforest699
theorem part0to16 : RegionTag forest book 3 flagR c0322 0 16 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 3 flagR c0322 16 16 := ⟨by decide +kernel⟩
theorem part0to32 : RegionTag forest book 3 flagR c0322 0 32 := tagJoin part0to16 part16to32
theorem part32to48 : RegionTag forest book 3 flagR c0322 32 16 := ⟨by decide +kernel⟩
theorem part48to64 : RegionTag forest book 3 flagR c0322 48 16 := ⟨by decide +kernel⟩
theorem part32to64 : RegionTag forest book 3 flagR c0322 32 32 := tagJoin part32to48 part48to64
theorem part0to64 : RegionTag forest book 3 flagR c0322 0 64 := tagJoin part0to32 part32to64
theorem part64to80 : RegionTag forest book 3 flagR c0322 64 16 := ⟨by decide +kernel⟩
theorem part80to96 : RegionTag forest book 3 flagR c0322 80 16 := ⟨by decide +kernel⟩
theorem part64to96 : RegionTag forest book 3 flagR c0322 64 32 := tagJoin part64to80 part80to96
theorem part96to112 : RegionTag forest book 3 flagR c0322 96 16 := ⟨by decide +kernel⟩
theorem part112to128 : RegionTag forest book 3 flagR c0322 112 16 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 3 flagR c0322 128 16 := ⟨by decide +kernel⟩
theorem part112to144 : RegionTag forest book 3 flagR c0322 112 32 := tagJoin part112to128 part128to144
theorem part96to144 : RegionTag forest book 3 flagR c0322 96 48 := tagJoin part96to112 part112to144
theorem part64to144 : RegionTag forest book 3 flagR c0322 64 80 := tagJoin part64to96 part96to144
theorem part0to144 : RegionTag forest book 3 flagR c0322 0 144 := tagJoin part0to64 part64to144
theorem part144to160 : RegionTag forest book 3 flagR c0322 144 16 := ⟨by decide +kernel⟩
theorem part160to176 : RegionTag forest book 3 flagR c0322 160 16 := ⟨by decide +kernel⟩
theorem part144to176 : RegionTag forest book 3 flagR c0322 144 32 := tagJoin part144to160 part160to176
theorem part176to192 : RegionTag forest book 3 flagR c0322 176 16 := ⟨by decide +kernel⟩
theorem part192to208 : RegionTag forest book 3 flagR c0322 192 16 := ⟨by decide +kernel⟩
theorem part176to208 : RegionTag forest book 3 flagR c0322 176 32 := tagJoin part176to192 part192to208
theorem part144to208 : RegionTag forest book 3 flagR c0322 144 64 := tagJoin part144to176 part176to208
theorem part208to224 : RegionTag forest book 3 flagR c0322 208 16 := ⟨by decide +kernel⟩
theorem part224to240 : RegionTag forest book 3 flagR c0322 224 16 := ⟨by decide +kernel⟩
theorem part208to240 : RegionTag forest book 3 flagR c0322 208 32 := tagJoin part208to224 part224to240
theorem part240to256 : RegionTag forest book 3 flagR c0322 240 16 := ⟨by decide +kernel⟩
theorem part256to272 : RegionTag forest book 3 flagR c0322 256 16 := ⟨by decide +kernel⟩
theorem part272to288 : RegionTag forest book 3 flagR c0322 272 16 := ⟨by decide +kernel⟩
theorem part256to288 : RegionTag forest book 3 flagR c0322 256 32 := tagJoin part256to272 part272to288
theorem part240to288 : RegionTag forest book 3 flagR c0322 240 48 := tagJoin part240to256 part256to288
theorem part208to288 : RegionTag forest book 3 flagR c0322 208 80 := tagJoin part208to240 part240to288
theorem part144to288 : RegionTag forest book 3 flagR c0322 144 144 := tagJoin part144to208 part208to288
theorem part0to288 : RegionTag forest book 3 flagR c0322 0 288 := tagJoin part0to144 part144to288

theorem complete : Complete forest book 3 paymentL paymentR flagL flagR c0322 :=
  tagFinish colsCount clean funds okforest part0to288

end EdenSix.Rk03220
#print axioms EdenSix.Rk03220.complete
