import S6Tag
import S6Forestk03000
import S6Raw0300

namespace EdenSix.Rk03000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0300.length = 288 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest851 : LeftTag (leftPass book paymentL 3 flagL) branchforest851 := ⟨by decide +kernel⟩
theorem okbranchforest954 : LeftTag (leftPass book paymentL 3 flagL) branchforest954 := ⟨by decide +kernel⟩
theorem okbranchforest955 : LeftTag (leftPass book paymentL 3 flagL) branchforest955 := tagTree (k:=7612) okbranchforest851 okbranchforest954
theorem okbranchforest1025 : LeftTag (leftPass book paymentL 3 flagL) branchforest1025 := ⟨by decide +kernel⟩
theorem okbranchforest1140 : LeftTag (leftPass book paymentL 3 flagL) branchforest1140 := ⟨by decide +kernel⟩
theorem okbranchforest1141 : LeftTag (leftPass book paymentL 3 flagL) branchforest1141 := tagTree (k:=12939) okbranchforest1025 okbranchforest1140
theorem okbranchforest1142 : LeftTag (leftPass book paymentL 3 flagL) branchforest1142 := tagTree (k:=9281) okbranchforest955 okbranchforest1141
theorem okbranchforest1168 : LeftTag (leftPass book paymentL 3 flagL) branchforest1168 := ⟨by decide +kernel⟩
theorem okbranchforest1194 : LeftTag (leftPass book paymentL 3 flagL) branchforest1194 := ⟨by decide +kernel⟩
theorem okbranchforest1195 : LeftTag (leftPass book paymentL 3 flagL) branchforest1195 := tagTree (k:=1699) okbranchforest1168 okbranchforest1194
theorem okbranchforest1202 : LeftTag (leftPass book paymentL 3 flagL) branchforest1202 := ⟨by decide +kernel⟩
theorem okbranchforest1203 : LeftTag (leftPass book paymentL 3 flagL) branchforest1203 := ⟨by decide +kernel⟩
theorem okbranchforest1204 : LeftTag (leftPass book paymentL 3 flagL) branchforest1204 := tagTree (k:=1385) okbranchforest1202 okbranchforest1203
theorem okbranchforest1205 : LeftTag (leftPass book paymentL 3 flagL) branchforest1205 := tagTree (k:=15247) okbranchforest1195 okbranchforest1204
theorem okbranchforest1206 : LeftTag (leftPass book paymentL 3 flagL) branchforest1206 := tagTree (k:=24216) okbranchforest1142 okbranchforest1205
theorem okforest : LeftTag (leftPass book paymentL 3 flagL) forest := tagShift (k:=39) okbranchforest1206
theorem part0to8 : RegionTag forest book 3 flagR c0300 0 8 := ⟨by decide +kernel⟩
theorem part8to16 : RegionTag forest book 3 flagR c0300 8 8 := ⟨by decide +kernel⟩
theorem part0to16 : RegionTag forest book 3 flagR c0300 0 16 := tagJoin part0to8 part8to16
theorem part16to24 : RegionTag forest book 3 flagR c0300 16 8 := ⟨by decide +kernel⟩
theorem part24to32 : RegionTag forest book 3 flagR c0300 24 8 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 3 flagR c0300 16 16 := tagJoin part16to24 part24to32
theorem part0to32 : RegionTag forest book 3 flagR c0300 0 32 := tagJoin part0to16 part16to32
theorem part32to40 : RegionTag forest book 3 flagR c0300 32 8 := ⟨by decide +kernel⟩
theorem part40to48 : RegionTag forest book 3 flagR c0300 40 8 := ⟨by decide +kernel⟩
theorem part32to48 : RegionTag forest book 3 flagR c0300 32 16 := tagJoin part32to40 part40to48
theorem part48to56 : RegionTag forest book 3 flagR c0300 48 8 := ⟨by decide +kernel⟩
theorem part56to64 : RegionTag forest book 3 flagR c0300 56 8 := ⟨by decide +kernel⟩
theorem part64to72 : RegionTag forest book 3 flagR c0300 64 8 := ⟨by decide +kernel⟩
theorem part56to72 : RegionTag forest book 3 flagR c0300 56 16 := tagJoin part56to64 part64to72
theorem part48to72 : RegionTag forest book 3 flagR c0300 48 24 := tagJoin part48to56 part56to72
theorem part32to72 : RegionTag forest book 3 flagR c0300 32 40 := tagJoin part32to48 part48to72
theorem part0to72 : RegionTag forest book 3 flagR c0300 0 72 := tagJoin part0to32 part32to72
theorem part72to80 : RegionTag forest book 3 flagR c0300 72 8 := ⟨by decide +kernel⟩
theorem part80to88 : RegionTag forest book 3 flagR c0300 80 8 := ⟨by decide +kernel⟩
theorem part72to88 : RegionTag forest book 3 flagR c0300 72 16 := tagJoin part72to80 part80to88
theorem part88to96 : RegionTag forest book 3 flagR c0300 88 8 := ⟨by decide +kernel⟩
theorem part96to104 : RegionTag forest book 3 flagR c0300 96 8 := ⟨by decide +kernel⟩
theorem part88to104 : RegionTag forest book 3 flagR c0300 88 16 := tagJoin part88to96 part96to104
theorem part72to104 : RegionTag forest book 3 flagR c0300 72 32 := tagJoin part72to88 part88to104
theorem part104to112 : RegionTag forest book 3 flagR c0300 104 8 := ⟨by decide +kernel⟩
theorem part112to120 : RegionTag forest book 3 flagR c0300 112 8 := ⟨by decide +kernel⟩
theorem part104to120 : RegionTag forest book 3 flagR c0300 104 16 := tagJoin part104to112 part112to120
theorem part120to128 : RegionTag forest book 3 flagR c0300 120 8 := ⟨by decide +kernel⟩
theorem part128to136 : RegionTag forest book 3 flagR c0300 128 8 := ⟨by decide +kernel⟩
theorem part136to144 : RegionTag forest book 3 flagR c0300 136 8 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 3 flagR c0300 128 16 := tagJoin part128to136 part136to144
theorem part120to144 : RegionTag forest book 3 flagR c0300 120 24 := tagJoin part120to128 part128to144
theorem part104to144 : RegionTag forest book 3 flagR c0300 104 40 := tagJoin part104to120 part120to144
theorem part72to144 : RegionTag forest book 3 flagR c0300 72 72 := tagJoin part72to104 part104to144
theorem part0to144 : RegionTag forest book 3 flagR c0300 0 144 := tagJoin part0to72 part72to144
theorem part144to152 : RegionTag forest book 3 flagR c0300 144 8 := ⟨by decide +kernel⟩
theorem part152to160 : RegionTag forest book 3 flagR c0300 152 8 := ⟨by decide +kernel⟩
theorem part144to160 : RegionTag forest book 3 flagR c0300 144 16 := tagJoin part144to152 part152to160
theorem part160to168 : RegionTag forest book 3 flagR c0300 160 8 := ⟨by decide +kernel⟩
theorem part168to176 : RegionTag forest book 3 flagR c0300 168 8 := ⟨by decide +kernel⟩
theorem part160to176 : RegionTag forest book 3 flagR c0300 160 16 := tagJoin part160to168 part168to176
theorem part144to176 : RegionTag forest book 3 flagR c0300 144 32 := tagJoin part144to160 part160to176
theorem part176to184 : RegionTag forest book 3 flagR c0300 176 8 := ⟨by decide +kernel⟩
theorem part184to192 : RegionTag forest book 3 flagR c0300 184 8 := ⟨by decide +kernel⟩
theorem part176to192 : RegionTag forest book 3 flagR c0300 176 16 := tagJoin part176to184 part184to192
theorem part192to200 : RegionTag forest book 3 flagR c0300 192 8 := ⟨by decide +kernel⟩
theorem part200to208 : RegionTag forest book 3 flagR c0300 200 8 := ⟨by decide +kernel⟩
theorem part208to216 : RegionTag forest book 3 flagR c0300 208 8 := ⟨by decide +kernel⟩
theorem part200to216 : RegionTag forest book 3 flagR c0300 200 16 := tagJoin part200to208 part208to216
theorem part192to216 : RegionTag forest book 3 flagR c0300 192 24 := tagJoin part192to200 part200to216
theorem part176to216 : RegionTag forest book 3 flagR c0300 176 40 := tagJoin part176to192 part192to216
theorem part144to216 : RegionTag forest book 3 flagR c0300 144 72 := tagJoin part144to176 part176to216
theorem part216to224 : RegionTag forest book 3 flagR c0300 216 8 := ⟨by decide +kernel⟩
theorem part224to232 : RegionTag forest book 3 flagR c0300 224 8 := ⟨by decide +kernel⟩
theorem part216to232 : RegionTag forest book 3 flagR c0300 216 16 := tagJoin part216to224 part224to232
theorem part232to240 : RegionTag forest book 3 flagR c0300 232 8 := ⟨by decide +kernel⟩
theorem part240to248 : RegionTag forest book 3 flagR c0300 240 8 := ⟨by decide +kernel⟩
theorem part232to248 : RegionTag forest book 3 flagR c0300 232 16 := tagJoin part232to240 part240to248
theorem part216to248 : RegionTag forest book 3 flagR c0300 216 32 := tagJoin part216to232 part232to248
theorem part248to256 : RegionTag forest book 3 flagR c0300 248 8 := ⟨by decide +kernel⟩
theorem part256to264 : RegionTag forest book 3 flagR c0300 256 8 := ⟨by decide +kernel⟩
theorem part248to264 : RegionTag forest book 3 flagR c0300 248 16 := tagJoin part248to256 part256to264
theorem part264to272 : RegionTag forest book 3 flagR c0300 264 8 := ⟨by decide +kernel⟩
theorem part272to280 : RegionTag forest book 3 flagR c0300 272 8 := ⟨by decide +kernel⟩
theorem part280to288 : RegionTag forest book 3 flagR c0300 280 8 := ⟨by decide +kernel⟩
theorem part272to288 : RegionTag forest book 3 flagR c0300 272 16 := tagJoin part272to280 part280to288
theorem part264to288 : RegionTag forest book 3 flagR c0300 264 24 := tagJoin part264to272 part272to288
theorem part248to288 : RegionTag forest book 3 flagR c0300 248 40 := tagJoin part248to264 part264to288
theorem part216to288 : RegionTag forest book 3 flagR c0300 216 72 := tagJoin part216to248 part248to288
theorem part144to288 : RegionTag forest book 3 flagR c0300 144 144 := tagJoin part144to216 part216to288
theorem part0to288 : RegionTag forest book 3 flagR c0300 0 288 := tagJoin part0to144 part144to288

theorem complete : Complete forest book 3 paymentL paymentR flagL flagR c0300 :=
  tagFinish colsCount clean funds okforest part0to288

end EdenSix.Rk03000
#print axioms EdenSix.Rk03000.complete
