import S6Tag
import S6Forestk02200
import S6Raw0220

namespace EdenSix.Rk02200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0220.length = 284 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest334 : LeftTag (leftPass book paymentL 2 flagL) branchforest334 := ⟨by decide +kernel⟩
theorem okbranchforest461 : LeftTag (leftPass book paymentL 2 flagL) branchforest461 := ⟨by decide +kernel⟩
theorem okbranchforest462 : LeftTag (leftPass book paymentL 2 flagL) branchforest462 := tagTree (k:=7432) okbranchforest334 okbranchforest461
theorem okbranchforest553 : LeftTag (leftPass book paymentL 2 flagL) branchforest553 := ⟨by decide +kernel⟩
theorem okbranchforest631 : LeftTag (leftPass book paymentL 2 flagL) branchforest631 := ⟨by decide +kernel⟩
theorem okbranchforest632 : LeftTag (leftPass book paymentL 2 flagL) branchforest632 := tagTree (k:=12933) okbranchforest553 okbranchforest631
theorem okbranchforest633 : LeftTag (leftPass book paymentL 2 flagL) branchforest633 := tagTree (k:=9280) okbranchforest462 okbranchforest632
theorem okbranchforest726 : LeftTag (leftPass book paymentL 2 flagL) branchforest726 := ⟨by decide +kernel⟩
theorem okbranchforest765 : LeftTag (leftPass book paymentL 2 flagL) branchforest765 := ⟨by decide +kernel⟩
theorem okbranchforest766 : LeftTag (leftPass book paymentL 2 flagL) branchforest766 := tagTree (k:=1828) okbranchforest726 okbranchforest765
theorem okbranchforest775 : LeftTag (leftPass book paymentL 2 flagL) branchforest775 := ⟨by decide +kernel⟩
theorem okbranchforest776 : LeftTag (leftPass book paymentL 2 flagL) branchforest776 := ⟨by decide +kernel⟩
theorem okbranchforest777 : LeftTag (leftPass book paymentL 2 flagL) branchforest777 := tagTree (k:=1851) okbranchforest775 okbranchforest776
theorem okbranchforest778 : LeftTag (leftPass book paymentL 2 flagL) branchforest778 := tagTree (k:=14761) okbranchforest766 okbranchforest777
theorem okbranchforest779 : LeftTag (leftPass book paymentL 2 flagL) branchforest779 := tagTree (k:=24086) okbranchforest633 okbranchforest778
theorem okforest : LeftTag (leftPass book paymentL 2 flagL) forest := tagShift (k:=39) okbranchforest779
theorem part0to8 : RegionTag forest book 2 flagR c0220 0 8 := ⟨by decide +kernel⟩
theorem part8to16 : RegionTag forest book 2 flagR c0220 8 8 := ⟨by decide +kernel⟩
theorem part0to16 : RegionTag forest book 2 flagR c0220 0 16 := tagJoin part0to8 part8to16
theorem part16to24 : RegionTag forest book 2 flagR c0220 16 8 := ⟨by decide +kernel⟩
theorem part24to32 : RegionTag forest book 2 flagR c0220 24 8 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 2 flagR c0220 16 16 := tagJoin part16to24 part24to32
theorem part0to32 : RegionTag forest book 2 flagR c0220 0 32 := tagJoin part0to16 part16to32
theorem part32to40 : RegionTag forest book 2 flagR c0220 32 8 := ⟨by decide +kernel⟩
theorem part40to48 : RegionTag forest book 2 flagR c0220 40 8 := ⟨by decide +kernel⟩
theorem part32to48 : RegionTag forest book 2 flagR c0220 32 16 := tagJoin part32to40 part40to48
theorem part48to56 : RegionTag forest book 2 flagR c0220 48 8 := ⟨by decide +kernel⟩
theorem part56to64 : RegionTag forest book 2 flagR c0220 56 8 := ⟨by decide +kernel⟩
theorem part64to72 : RegionTag forest book 2 flagR c0220 64 8 := ⟨by decide +kernel⟩
theorem part56to72 : RegionTag forest book 2 flagR c0220 56 16 := tagJoin part56to64 part64to72
theorem part48to72 : RegionTag forest book 2 flagR c0220 48 24 := tagJoin part48to56 part56to72
theorem part32to72 : RegionTag forest book 2 flagR c0220 32 40 := tagJoin part32to48 part48to72
theorem part0to72 : RegionTag forest book 2 flagR c0220 0 72 := tagJoin part0to32 part32to72
theorem part72to80 : RegionTag forest book 2 flagR c0220 72 8 := ⟨by decide +kernel⟩
theorem part80to88 : RegionTag forest book 2 flagR c0220 80 8 := ⟨by decide +kernel⟩
theorem part72to88 : RegionTag forest book 2 flagR c0220 72 16 := tagJoin part72to80 part80to88
theorem part88to96 : RegionTag forest book 2 flagR c0220 88 8 := ⟨by decide +kernel⟩
theorem part96to104 : RegionTag forest book 2 flagR c0220 96 8 := ⟨by decide +kernel⟩
theorem part88to104 : RegionTag forest book 2 flagR c0220 88 16 := tagJoin part88to96 part96to104
theorem part72to104 : RegionTag forest book 2 flagR c0220 72 32 := tagJoin part72to88 part88to104
theorem part104to112 : RegionTag forest book 2 flagR c0220 104 8 := ⟨by decide +kernel⟩
theorem part112to120 : RegionTag forest book 2 flagR c0220 112 8 := ⟨by decide +kernel⟩
theorem part104to120 : RegionTag forest book 2 flagR c0220 104 16 := tagJoin part104to112 part112to120
theorem part120to128 : RegionTag forest book 2 flagR c0220 120 8 := ⟨by decide +kernel⟩
theorem part128to136 : RegionTag forest book 2 flagR c0220 128 8 := ⟨by decide +kernel⟩
theorem part136to144 : RegionTag forest book 2 flagR c0220 136 8 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 2 flagR c0220 128 16 := tagJoin part128to136 part136to144
theorem part120to144 : RegionTag forest book 2 flagR c0220 120 24 := tagJoin part120to128 part128to144
theorem part104to144 : RegionTag forest book 2 flagR c0220 104 40 := tagJoin part104to120 part120to144
theorem part72to144 : RegionTag forest book 2 flagR c0220 72 72 := tagJoin part72to104 part104to144
theorem part0to144 : RegionTag forest book 2 flagR c0220 0 144 := tagJoin part0to72 part72to144
theorem part144to152 : RegionTag forest book 2 flagR c0220 144 8 := ⟨by decide +kernel⟩
theorem part152to160 : RegionTag forest book 2 flagR c0220 152 8 := ⟨by decide +kernel⟩
theorem part144to160 : RegionTag forest book 2 flagR c0220 144 16 := tagJoin part144to152 part152to160
theorem part160to168 : RegionTag forest book 2 flagR c0220 160 8 := ⟨by decide +kernel⟩
theorem part168to176 : RegionTag forest book 2 flagR c0220 168 8 := ⟨by decide +kernel⟩
theorem part160to176 : RegionTag forest book 2 flagR c0220 160 16 := tagJoin part160to168 part168to176
theorem part144to176 : RegionTag forest book 2 flagR c0220 144 32 := tagJoin part144to160 part160to176
theorem part176to184 : RegionTag forest book 2 flagR c0220 176 8 := ⟨by decide +kernel⟩
theorem part184to192 : RegionTag forest book 2 flagR c0220 184 8 := ⟨by decide +kernel⟩
theorem part176to192 : RegionTag forest book 2 flagR c0220 176 16 := tagJoin part176to184 part184to192
theorem part192to200 : RegionTag forest book 2 flagR c0220 192 8 := ⟨by decide +kernel⟩
theorem part200to208 : RegionTag forest book 2 flagR c0220 200 8 := ⟨by decide +kernel⟩
theorem part208to216 : RegionTag forest book 2 flagR c0220 208 8 := ⟨by decide +kernel⟩
theorem part200to216 : RegionTag forest book 2 flagR c0220 200 16 := tagJoin part200to208 part208to216
theorem part192to216 : RegionTag forest book 2 flagR c0220 192 24 := tagJoin part192to200 part200to216
theorem part176to216 : RegionTag forest book 2 flagR c0220 176 40 := tagJoin part176to192 part192to216
theorem part144to216 : RegionTag forest book 2 flagR c0220 144 72 := tagJoin part144to176 part176to216
theorem part216to224 : RegionTag forest book 2 flagR c0220 216 8 := ⟨by decide +kernel⟩
theorem part224to232 : RegionTag forest book 2 flagR c0220 224 8 := ⟨by decide +kernel⟩
theorem part216to232 : RegionTag forest book 2 flagR c0220 216 16 := tagJoin part216to224 part224to232
theorem part232to240 : RegionTag forest book 2 flagR c0220 232 8 := ⟨by decide +kernel⟩
theorem part240to248 : RegionTag forest book 2 flagR c0220 240 8 := ⟨by decide +kernel⟩
theorem part232to248 : RegionTag forest book 2 flagR c0220 232 16 := tagJoin part232to240 part240to248
theorem part216to248 : RegionTag forest book 2 flagR c0220 216 32 := tagJoin part216to232 part232to248
theorem part248to256 : RegionTag forest book 2 flagR c0220 248 8 := ⟨by decide +kernel⟩
theorem part256to264 : RegionTag forest book 2 flagR c0220 256 8 := ⟨by decide +kernel⟩
theorem part248to264 : RegionTag forest book 2 flagR c0220 248 16 := tagJoin part248to256 part256to264
theorem part264to272 : RegionTag forest book 2 flagR c0220 264 8 := ⟨by decide +kernel⟩
theorem part272to280 : RegionTag forest book 2 flagR c0220 272 8 := ⟨by decide +kernel⟩
theorem part280to284 : RegionTag forest book 2 flagR c0220 280 4 := ⟨by decide +kernel⟩
theorem part272to284 : RegionTag forest book 2 flagR c0220 272 12 := tagJoin part272to280 part280to284
theorem part264to284 : RegionTag forest book 2 flagR c0220 264 20 := tagJoin part264to272 part272to284
theorem part248to284 : RegionTag forest book 2 flagR c0220 248 36 := tagJoin part248to264 part264to284
theorem part216to284 : RegionTag forest book 2 flagR c0220 216 68 := tagJoin part216to248 part248to284
theorem part144to284 : RegionTag forest book 2 flagR c0220 144 140 := tagJoin part144to216 part216to284
theorem part0to284 : RegionTag forest book 2 flagR c0220 0 284 := tagJoin part0to144 part144to284

theorem complete : Complete forest book 2 paymentL paymentR flagL flagR c0220 :=
  tagFinish colsCount clean funds okforest part0to284

end EdenSix.Rk02200
#print axioms EdenSix.Rk02200.complete
