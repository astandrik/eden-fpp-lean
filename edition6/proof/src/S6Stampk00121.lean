import S6Tag
import S6Forestk00121
import S6Raw0012

namespace EdenSix.Rk00121
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0012.length = 276 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest196 : LeftTag (leftPass book paymentL 0 flagL) branchforest196 := ⟨by decide +kernel⟩
theorem okbranchforest348 : LeftTag (leftPass book paymentL 0 flagL) branchforest348 := ⟨by decide +kernel⟩
theorem okbranchforest349 : LeftTag (leftPass book paymentL 0 flagL) branchforest349 := tagTree (k:=8626) okbranchforest196 okbranchforest348
theorem okbranchforest424 : LeftTag (leftPass book paymentL 0 flagL) branchforest424 := ⟨by decide +kernel⟩
theorem okbranchforest432 : LeftTag (leftPass book paymentL 0 flagL) branchforest432 := ⟨by decide +kernel⟩
theorem okbranchforest433 : LeftTag (leftPass book paymentL 0 flagL) branchforest433 := tagTree (k:=16012) okbranchforest424 okbranchforest432
theorem okbranchforest434 : LeftTag (leftPass book paymentL 0 flagL) branchforest434 := tagTree (k:=23415) okbranchforest349 okbranchforest433
theorem okforest : LeftTag (leftPass book paymentL 0 flagL) forest := tagShift (k:=77) okbranchforest434
theorem part0to16 : RegionTag forest book 0 flagR c0012 0 16 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 0 flagR c0012 16 16 := ⟨by decide +kernel⟩
theorem part0to32 : RegionTag forest book 0 flagR c0012 0 32 := tagJoin part0to16 part16to32
theorem part32to48 : RegionTag forest book 0 flagR c0012 32 16 := ⟨by decide +kernel⟩
theorem part48to64 : RegionTag forest book 0 flagR c0012 48 16 := ⟨by decide +kernel⟩
theorem part32to64 : RegionTag forest book 0 flagR c0012 32 32 := tagJoin part32to48 part48to64
theorem part0to64 : RegionTag forest book 0 flagR c0012 0 64 := tagJoin part0to32 part32to64
theorem part64to80 : RegionTag forest book 0 flagR c0012 64 16 := ⟨by decide +kernel⟩
theorem part80to96 : RegionTag forest book 0 flagR c0012 80 16 := ⟨by decide +kernel⟩
theorem part64to96 : RegionTag forest book 0 flagR c0012 64 32 := tagJoin part64to80 part80to96
theorem part96to112 : RegionTag forest book 0 flagR c0012 96 16 := ⟨by decide +kernel⟩
theorem part112to128 : RegionTag forest book 0 flagR c0012 112 16 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 0 flagR c0012 128 16 := ⟨by decide +kernel⟩
theorem part112to144 : RegionTag forest book 0 flagR c0012 112 32 := tagJoin part112to128 part128to144
theorem part96to144 : RegionTag forest book 0 flagR c0012 96 48 := tagJoin part96to112 part112to144
theorem part64to144 : RegionTag forest book 0 flagR c0012 64 80 := tagJoin part64to96 part96to144
theorem part0to144 : RegionTag forest book 0 flagR c0012 0 144 := tagJoin part0to64 part64to144
theorem part144to160 : RegionTag forest book 0 flagR c0012 144 16 := ⟨by decide +kernel⟩
theorem part160to176 : RegionTag forest book 0 flagR c0012 160 16 := ⟨by decide +kernel⟩
theorem part144to176 : RegionTag forest book 0 flagR c0012 144 32 := tagJoin part144to160 part160to176
theorem part176to192 : RegionTag forest book 0 flagR c0012 176 16 := ⟨by decide +kernel⟩
theorem part192to208 : RegionTag forest book 0 flagR c0012 192 16 := ⟨by decide +kernel⟩
theorem part176to208 : RegionTag forest book 0 flagR c0012 176 32 := tagJoin part176to192 part192to208
theorem part144to208 : RegionTag forest book 0 flagR c0012 144 64 := tagJoin part144to176 part176to208
theorem part208to224 : RegionTag forest book 0 flagR c0012 208 16 := ⟨by decide +kernel⟩
theorem part224to240 : RegionTag forest book 0 flagR c0012 224 16 := ⟨by decide +kernel⟩
theorem part208to240 : RegionTag forest book 0 flagR c0012 208 32 := tagJoin part208to224 part224to240
theorem part240to256 : RegionTag forest book 0 flagR c0012 240 16 := ⟨by decide +kernel⟩
theorem part256to272 : RegionTag forest book 0 flagR c0012 256 16 := ⟨by decide +kernel⟩
theorem part272to276 : RegionTag forest book 0 flagR c0012 272 4 := ⟨by decide +kernel⟩
theorem part256to276 : RegionTag forest book 0 flagR c0012 256 20 := tagJoin part256to272 part272to276
theorem part240to276 : RegionTag forest book 0 flagR c0012 240 36 := tagJoin part240to256 part256to276
theorem part208to276 : RegionTag forest book 0 flagR c0012 208 68 := tagJoin part208to240 part240to276
theorem part144to276 : RegionTag forest book 0 flagR c0012 144 132 := tagJoin part144to208 part208to276
theorem part0to276 : RegionTag forest book 0 flagR c0012 0 276 := tagJoin part0to144 part144to276

theorem complete : Complete forest book 0 paymentL paymentR flagL flagR c0012 :=
  tagFinish colsCount clean funds okforest part0to276

end EdenSix.Rk00121
#print axioms EdenSix.Rk00121.complete
