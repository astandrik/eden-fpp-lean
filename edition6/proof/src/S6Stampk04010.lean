import S6Tag
import S6Forestk04010
import S6Raw0401

namespace EdenSix.Rk04010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0401.length = 292 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest360 : LeftTag (leftPass book paymentL 4 flagL) branchforest360 := ⟨by decide +kernel⟩
theorem okbranchforest550 : LeftTag (leftPass book paymentL 4 flagL) branchforest550 := ⟨by decide +kernel⟩
theorem okbranchforest551 : LeftTag (leftPass book paymentL 4 flagL) branchforest551 := tagTree (k:=9250) okbranchforest360 okbranchforest550
theorem okbranchforest637 : LeftTag (leftPass book paymentL 4 flagL) branchforest637 := ⟨by decide +kernel⟩
theorem okbranchforest680 : LeftTag (leftPass book paymentL 4 flagL) branchforest680 := ⟨by decide +kernel⟩
theorem okbranchforest681 : LeftTag (leftPass book paymentL 4 flagL) branchforest681 := tagTree (k:=15382) okbranchforest637 okbranchforest680
theorem okbranchforest682 : LeftTag (leftPass book paymentL 4 flagL) branchforest682 := tagTree (k:=23580) okbranchforest551 okbranchforest681
theorem okforest : LeftTag (leftPass book paymentL 4 flagL) forest := tagShift (k:=77) okbranchforest682
theorem part0to16 : RegionTag forest book 4 flagR c0401 0 16 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 4 flagR c0401 16 16 := ⟨by decide +kernel⟩
theorem part0to32 : RegionTag forest book 4 flagR c0401 0 32 := tagJoin part0to16 part16to32
theorem part32to48 : RegionTag forest book 4 flagR c0401 32 16 := ⟨by decide +kernel⟩
theorem part48to64 : RegionTag forest book 4 flagR c0401 48 16 := ⟨by decide +kernel⟩
theorem part32to64 : RegionTag forest book 4 flagR c0401 32 32 := tagJoin part32to48 part48to64
theorem part0to64 : RegionTag forest book 4 flagR c0401 0 64 := tagJoin part0to32 part32to64
theorem part64to80 : RegionTag forest book 4 flagR c0401 64 16 := ⟨by decide +kernel⟩
theorem part80to96 : RegionTag forest book 4 flagR c0401 80 16 := ⟨by decide +kernel⟩
theorem part64to96 : RegionTag forest book 4 flagR c0401 64 32 := tagJoin part64to80 part80to96
theorem part96to112 : RegionTag forest book 4 flagR c0401 96 16 := ⟨by decide +kernel⟩
theorem part112to128 : RegionTag forest book 4 flagR c0401 112 16 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 4 flagR c0401 128 16 := ⟨by decide +kernel⟩
theorem part112to144 : RegionTag forest book 4 flagR c0401 112 32 := tagJoin part112to128 part128to144
theorem part96to144 : RegionTag forest book 4 flagR c0401 96 48 := tagJoin part96to112 part112to144
theorem part64to144 : RegionTag forest book 4 flagR c0401 64 80 := tagJoin part64to96 part96to144
theorem part0to144 : RegionTag forest book 4 flagR c0401 0 144 := tagJoin part0to64 part64to144
theorem part144to160 : RegionTag forest book 4 flagR c0401 144 16 := ⟨by decide +kernel⟩
theorem part160to176 : RegionTag forest book 4 flagR c0401 160 16 := ⟨by decide +kernel⟩
theorem part144to176 : RegionTag forest book 4 flagR c0401 144 32 := tagJoin part144to160 part160to176
theorem part176to192 : RegionTag forest book 4 flagR c0401 176 16 := ⟨by decide +kernel⟩
theorem part192to208 : RegionTag forest book 4 flagR c0401 192 16 := ⟨by decide +kernel⟩
theorem part208to224 : RegionTag forest book 4 flagR c0401 208 16 := ⟨by decide +kernel⟩
theorem part192to224 : RegionTag forest book 4 flagR c0401 192 32 := tagJoin part192to208 part208to224
theorem part176to224 : RegionTag forest book 4 flagR c0401 176 48 := tagJoin part176to192 part192to224
theorem part144to224 : RegionTag forest book 4 flagR c0401 144 80 := tagJoin part144to176 part176to224
theorem part224to240 : RegionTag forest book 4 flagR c0401 224 16 := ⟨by decide +kernel⟩
theorem part240to256 : RegionTag forest book 4 flagR c0401 240 16 := ⟨by decide +kernel⟩
theorem part224to256 : RegionTag forest book 4 flagR c0401 224 32 := tagJoin part224to240 part240to256
theorem part256to272 : RegionTag forest book 4 flagR c0401 256 16 := ⟨by decide +kernel⟩
theorem part272to288 : RegionTag forest book 4 flagR c0401 272 16 := ⟨by decide +kernel⟩
theorem part288to292 : RegionTag forest book 4 flagR c0401 288 4 := ⟨by decide +kernel⟩
theorem part272to292 : RegionTag forest book 4 flagR c0401 272 20 := tagJoin part272to288 part288to292
theorem part256to292 : RegionTag forest book 4 flagR c0401 256 36 := tagJoin part256to272 part272to292
theorem part224to292 : RegionTag forest book 4 flagR c0401 224 68 := tagJoin part224to256 part256to292
theorem part144to292 : RegionTag forest book 4 flagR c0401 144 148 := tagJoin part144to224 part224to292
theorem part0to292 : RegionTag forest book 4 flagR c0401 0 292 := tagJoin part0to144 part144to292

theorem complete : Complete forest book 4 paymentL paymentR flagL flagR c0401 :=
  tagFinish colsCount clean funds okforest part0to292

end EdenSix.Rk04010
#print axioms EdenSix.Rk04010.complete
