import S6Tag
import S6Forestk04210
import S6Raw0421

namespace EdenSix.Rk04210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0421.length = 292 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest355 : LeftTag (leftPass book paymentL 4 flagL) branchforest355 := ⟨by decide +kernel⟩
theorem okbranchforest571 : LeftTag (leftPass book paymentL 4 flagL) branchforest571 := ⟨by decide +kernel⟩
theorem okbranchforest572 : LeftTag (leftPass book paymentL 4 flagL) branchforest572 := tagTree (k:=9250) okbranchforest355 okbranchforest571
theorem okbranchforest648 : LeftTag (leftPass book paymentL 4 flagL) branchforest648 := ⟨by decide +kernel⟩
theorem okbranchforest686 : LeftTag (leftPass book paymentL 4 flagL) branchforest686 := ⟨by decide +kernel⟩
theorem okbranchforest687 : LeftTag (leftPass book paymentL 4 flagL) branchforest687 := tagTree (k:=15399) okbranchforest648 okbranchforest686
theorem okbranchforest688 : LeftTag (leftPass book paymentL 4 flagL) branchforest688 := tagTree (k:=24025) okbranchforest572 okbranchforest687
theorem okforest : LeftTag (leftPass book paymentL 4 flagL) forest := tagShift (k:=77) okbranchforest688
theorem part0to16 : RegionTag forest book 4 flagR c0421 0 16 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 4 flagR c0421 16 16 := ⟨by decide +kernel⟩
theorem part0to32 : RegionTag forest book 4 flagR c0421 0 32 := tagJoin part0to16 part16to32
theorem part32to48 : RegionTag forest book 4 flagR c0421 32 16 := ⟨by decide +kernel⟩
theorem part48to64 : RegionTag forest book 4 flagR c0421 48 16 := ⟨by decide +kernel⟩
theorem part32to64 : RegionTag forest book 4 flagR c0421 32 32 := tagJoin part32to48 part48to64
theorem part0to64 : RegionTag forest book 4 flagR c0421 0 64 := tagJoin part0to32 part32to64
theorem part64to80 : RegionTag forest book 4 flagR c0421 64 16 := ⟨by decide +kernel⟩
theorem part80to96 : RegionTag forest book 4 flagR c0421 80 16 := ⟨by decide +kernel⟩
theorem part64to96 : RegionTag forest book 4 flagR c0421 64 32 := tagJoin part64to80 part80to96
theorem part96to112 : RegionTag forest book 4 flagR c0421 96 16 := ⟨by decide +kernel⟩
theorem part112to128 : RegionTag forest book 4 flagR c0421 112 16 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 4 flagR c0421 128 16 := ⟨by decide +kernel⟩
theorem part112to144 : RegionTag forest book 4 flagR c0421 112 32 := tagJoin part112to128 part128to144
theorem part96to144 : RegionTag forest book 4 flagR c0421 96 48 := tagJoin part96to112 part112to144
theorem part64to144 : RegionTag forest book 4 flagR c0421 64 80 := tagJoin part64to96 part96to144
theorem part0to144 : RegionTag forest book 4 flagR c0421 0 144 := tagJoin part0to64 part64to144
theorem part144to160 : RegionTag forest book 4 flagR c0421 144 16 := ⟨by decide +kernel⟩
theorem part160to176 : RegionTag forest book 4 flagR c0421 160 16 := ⟨by decide +kernel⟩
theorem part144to176 : RegionTag forest book 4 flagR c0421 144 32 := tagJoin part144to160 part160to176
theorem part176to192 : RegionTag forest book 4 flagR c0421 176 16 := ⟨by decide +kernel⟩
theorem part192to208 : RegionTag forest book 4 flagR c0421 192 16 := ⟨by decide +kernel⟩
theorem part208to224 : RegionTag forest book 4 flagR c0421 208 16 := ⟨by decide +kernel⟩
theorem part192to224 : RegionTag forest book 4 flagR c0421 192 32 := tagJoin part192to208 part208to224
theorem part176to224 : RegionTag forest book 4 flagR c0421 176 48 := tagJoin part176to192 part192to224
theorem part144to224 : RegionTag forest book 4 flagR c0421 144 80 := tagJoin part144to176 part176to224
theorem part224to240 : RegionTag forest book 4 flagR c0421 224 16 := ⟨by decide +kernel⟩
theorem part240to256 : RegionTag forest book 4 flagR c0421 240 16 := ⟨by decide +kernel⟩
theorem part224to256 : RegionTag forest book 4 flagR c0421 224 32 := tagJoin part224to240 part240to256
theorem part256to272 : RegionTag forest book 4 flagR c0421 256 16 := ⟨by decide +kernel⟩
theorem part272to288 : RegionTag forest book 4 flagR c0421 272 16 := ⟨by decide +kernel⟩
theorem part288to292 : RegionTag forest book 4 flagR c0421 288 4 := ⟨by decide +kernel⟩
theorem part272to292 : RegionTag forest book 4 flagR c0421 272 20 := tagJoin part272to288 part288to292
theorem part256to292 : RegionTag forest book 4 flagR c0421 256 36 := tagJoin part256to272 part272to292
theorem part224to292 : RegionTag forest book 4 flagR c0421 224 68 := tagJoin part224to256 part256to292
theorem part144to292 : RegionTag forest book 4 flagR c0421 144 148 := tagJoin part144to224 part224to292
theorem part0to292 : RegionTag forest book 4 flagR c0421 0 292 := tagJoin part0to144 part144to292

theorem complete : Complete forest book 4 paymentL paymentR flagL flagR c0421 :=
  tagFinish colsCount clean funds okforest part0to292

end EdenSix.Rk04210
#print axioms EdenSix.Rk04210.complete
