import S6Tag
import S6Forestk00010
import S6Raw0001

namespace EdenSix.Rk00010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0001.length = 276 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest677 : LeftTag (leftPass book paymentL 0 flagL) branchforest677 := ⟨by decide +kernel⟩
theorem okbranchforest801 : LeftTag (leftPass book paymentL 0 flagL) branchforest801 := ⟨by decide +kernel⟩
theorem okbranchforest802 : LeftTag (leftPass book paymentL 0 flagL) branchforest802 := tagTree (k:=7589) okbranchforest677 okbranchforest801
theorem okbranchforest899 : LeftTag (leftPass book paymentL 0 flagL) branchforest899 := ⟨by decide +kernel⟩
theorem okbranchforest984 : LeftTag (leftPass book paymentL 0 flagL) branchforest984 := ⟨by decide +kernel⟩
theorem okbranchforest985 : LeftTag (leftPass book paymentL 0 flagL) branchforest985 := tagTree (k:=12632) okbranchforest899 okbranchforest984
theorem okbranchforest986 : LeftTag (leftPass book paymentL 0 flagL) branchforest986 := tagTree (k:=9586) okbranchforest802 okbranchforest985
theorem okbranchforest1094 : LeftTag (leftPass book paymentL 0 flagL) branchforest1094 := ⟨by decide +kernel⟩
theorem okbranchforest1106 : LeftTag (leftPass book paymentL 0 flagL) branchforest1106 := ⟨by decide +kernel⟩
theorem okbranchforest1107 : LeftTag (leftPass book paymentL 0 flagL) branchforest1107 := tagTree (k:=2467) okbranchforest1094 okbranchforest1106
theorem okbranchforest1132 : LeftTag (leftPass book paymentL 0 flagL) branchforest1132 := ⟨by decide +kernel⟩
theorem okbranchforest1164 : LeftTag (leftPass book paymentL 0 flagL) branchforest1164 := ⟨by decide +kernel⟩
theorem okbranchforest1165 : LeftTag (leftPass book paymentL 0 flagL) branchforest1165 := tagTree (k:=1850) okbranchforest1132 okbranchforest1164
theorem okbranchforest1166 : LeftTag (leftPass book paymentL 0 flagL) branchforest1166 := tagTree (k:=14639) okbranchforest1107 okbranchforest1165
theorem okbranchforest1167 : LeftTag (leftPass book paymentL 0 flagL) branchforest1167 := tagTree (k:=24218) okbranchforest986 okbranchforest1166
theorem okforest : LeftTag (leftPass book paymentL 0 flagL) forest := tagShift (k:=39) okbranchforest1167
theorem part0to8 : RegionTag forest book 0 flagR c0001 0 8 := ⟨by decide +kernel⟩
theorem part8to16 : RegionTag forest book 0 flagR c0001 8 8 := ⟨by decide +kernel⟩
theorem part0to16 : RegionTag forest book 0 flagR c0001 0 16 := tagJoin part0to8 part8to16
theorem part16to24 : RegionTag forest book 0 flagR c0001 16 8 := ⟨by decide +kernel⟩
theorem part24to32 : RegionTag forest book 0 flagR c0001 24 8 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 0 flagR c0001 16 16 := tagJoin part16to24 part24to32
theorem part0to32 : RegionTag forest book 0 flagR c0001 0 32 := tagJoin part0to16 part16to32
theorem part32to40 : RegionTag forest book 0 flagR c0001 32 8 := ⟨by decide +kernel⟩
theorem part40to48 : RegionTag forest book 0 flagR c0001 40 8 := ⟨by decide +kernel⟩
theorem part32to48 : RegionTag forest book 0 flagR c0001 32 16 := tagJoin part32to40 part40to48
theorem part48to56 : RegionTag forest book 0 flagR c0001 48 8 := ⟨by decide +kernel⟩
theorem part56to64 : RegionTag forest book 0 flagR c0001 56 8 := ⟨by decide +kernel⟩
theorem part48to64 : RegionTag forest book 0 flagR c0001 48 16 := tagJoin part48to56 part56to64
theorem part32to64 : RegionTag forest book 0 flagR c0001 32 32 := tagJoin part32to48 part48to64
theorem part0to64 : RegionTag forest book 0 flagR c0001 0 64 := tagJoin part0to32 part32to64
theorem part64to72 : RegionTag forest book 0 flagR c0001 64 8 := ⟨by decide +kernel⟩
theorem part72to80 : RegionTag forest book 0 flagR c0001 72 8 := ⟨by decide +kernel⟩
theorem part64to80 : RegionTag forest book 0 flagR c0001 64 16 := tagJoin part64to72 part72to80
theorem part80to88 : RegionTag forest book 0 flagR c0001 80 8 := ⟨by decide +kernel⟩
theorem part88to96 : RegionTag forest book 0 flagR c0001 88 8 := ⟨by decide +kernel⟩
theorem part80to96 : RegionTag forest book 0 flagR c0001 80 16 := tagJoin part80to88 part88to96
theorem part64to96 : RegionTag forest book 0 flagR c0001 64 32 := tagJoin part64to80 part80to96
theorem part96to104 : RegionTag forest book 0 flagR c0001 96 8 := ⟨by decide +kernel⟩
theorem part104to112 : RegionTag forest book 0 flagR c0001 104 8 := ⟨by decide +kernel⟩
theorem part96to112 : RegionTag forest book 0 flagR c0001 96 16 := tagJoin part96to104 part104to112
theorem part112to120 : RegionTag forest book 0 flagR c0001 112 8 := ⟨by decide +kernel⟩
theorem part120to128 : RegionTag forest book 0 flagR c0001 120 8 := ⟨by decide +kernel⟩
theorem part128to136 : RegionTag forest book 0 flagR c0001 128 8 := ⟨by decide +kernel⟩
theorem part120to136 : RegionTag forest book 0 flagR c0001 120 16 := tagJoin part120to128 part128to136
theorem part112to136 : RegionTag forest book 0 flagR c0001 112 24 := tagJoin part112to120 part120to136
theorem part96to136 : RegionTag forest book 0 flagR c0001 96 40 := tagJoin part96to112 part112to136
theorem part64to136 : RegionTag forest book 0 flagR c0001 64 72 := tagJoin part64to96 part96to136
theorem part0to136 : RegionTag forest book 0 flagR c0001 0 136 := tagJoin part0to64 part64to136
theorem part136to144 : RegionTag forest book 0 flagR c0001 136 8 := ⟨by decide +kernel⟩
theorem part144to152 : RegionTag forest book 0 flagR c0001 144 8 := ⟨by decide +kernel⟩
theorem part136to152 : RegionTag forest book 0 flagR c0001 136 16 := tagJoin part136to144 part144to152
theorem part152to160 : RegionTag forest book 0 flagR c0001 152 8 := ⟨by decide +kernel⟩
theorem part160to168 : RegionTag forest book 0 flagR c0001 160 8 := ⟨by decide +kernel⟩
theorem part152to168 : RegionTag forest book 0 flagR c0001 152 16 := tagJoin part152to160 part160to168
theorem part136to168 : RegionTag forest book 0 flagR c0001 136 32 := tagJoin part136to152 part152to168
theorem part168to176 : RegionTag forest book 0 flagR c0001 168 8 := ⟨by decide +kernel⟩
theorem part176to184 : RegionTag forest book 0 flagR c0001 176 8 := ⟨by decide +kernel⟩
theorem part168to184 : RegionTag forest book 0 flagR c0001 168 16 := tagJoin part168to176 part176to184
theorem part184to192 : RegionTag forest book 0 flagR c0001 184 8 := ⟨by decide +kernel⟩
theorem part192to200 : RegionTag forest book 0 flagR c0001 192 8 := ⟨by decide +kernel⟩
theorem part200to208 : RegionTag forest book 0 flagR c0001 200 8 := ⟨by decide +kernel⟩
theorem part192to208 : RegionTag forest book 0 flagR c0001 192 16 := tagJoin part192to200 part200to208
theorem part184to208 : RegionTag forest book 0 flagR c0001 184 24 := tagJoin part184to192 part192to208
theorem part168to208 : RegionTag forest book 0 flagR c0001 168 40 := tagJoin part168to184 part184to208
theorem part136to208 : RegionTag forest book 0 flagR c0001 136 72 := tagJoin part136to168 part168to208
theorem part208to216 : RegionTag forest book 0 flagR c0001 208 8 := ⟨by decide +kernel⟩
theorem part216to224 : RegionTag forest book 0 flagR c0001 216 8 := ⟨by decide +kernel⟩
theorem part208to224 : RegionTag forest book 0 flagR c0001 208 16 := tagJoin part208to216 part216to224
theorem part224to232 : RegionTag forest book 0 flagR c0001 224 8 := ⟨by decide +kernel⟩
theorem part232to240 : RegionTag forest book 0 flagR c0001 232 8 := ⟨by decide +kernel⟩
theorem part224to240 : RegionTag forest book 0 flagR c0001 224 16 := tagJoin part224to232 part232to240
theorem part208to240 : RegionTag forest book 0 flagR c0001 208 32 := tagJoin part208to224 part224to240
theorem part240to248 : RegionTag forest book 0 flagR c0001 240 8 := ⟨by decide +kernel⟩
theorem part248to256 : RegionTag forest book 0 flagR c0001 248 8 := ⟨by decide +kernel⟩
theorem part240to256 : RegionTag forest book 0 flagR c0001 240 16 := tagJoin part240to248 part248to256
theorem part256to264 : RegionTag forest book 0 flagR c0001 256 8 := ⟨by decide +kernel⟩
theorem part264to272 : RegionTag forest book 0 flagR c0001 264 8 := ⟨by decide +kernel⟩
theorem part272to276 : RegionTag forest book 0 flagR c0001 272 4 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 0 flagR c0001 264 12 := tagJoin part264to272 part272to276
theorem part256to276 : RegionTag forest book 0 flagR c0001 256 20 := tagJoin part256to264 part264to276
theorem part240to276 : RegionTag forest book 0 flagR c0001 240 36 := tagJoin part240to256 part256to276
theorem part208to276 : RegionTag forest book 0 flagR c0001 208 68 := tagJoin part208to240 part240to276
theorem part136to276 : RegionTag forest book 0 flagR c0001 136 140 := tagJoin part136to208 part208to276
theorem part0to276 : RegionTag forest book 0 flagR c0001 0 276 := tagJoin part0to136 part136to276

theorem complete : Complete forest book 0 paymentL paymentR flagL flagR c0001 :=
  tagFinish colsCount clean funds okforest part0to276

end EdenSix.Rk00010
#print axioms EdenSix.Rk00010.complete
