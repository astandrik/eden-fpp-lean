import S6Tag
import S6Forestk03200
import S6Raw0320

namespace EdenSix.Rk03200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0320.length = 288 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest594 : LeftTag (leftPass book paymentL 3 flagL) branchforest594 := ⟨by decide +kernel⟩
theorem okbranchforest731 : LeftTag (leftPass book paymentL 3 flagL) branchforest731 := ⟨by decide +kernel⟩
theorem okbranchforest732 : LeftTag (leftPass book paymentL 3 flagL) branchforest732 := tagTree (k:=7608) okbranchforest594 okbranchforest731
theorem okbranchforest803 : LeftTag (leftPass book paymentL 3 flagL) branchforest803 := ⟨by decide +kernel⟩
theorem okbranchforest919 : LeftTag (leftPass book paymentL 3 flagL) branchforest919 := ⟨by decide +kernel⟩
theorem okbranchforest920 : LeftTag (leftPass book paymentL 3 flagL) branchforest920 := tagTree (k:=12934) okbranchforest803 okbranchforest919
theorem okbranchforest921 : LeftTag (leftPass book paymentL 3 flagL) branchforest921 := tagTree (k:=9286) okbranchforest732 okbranchforest920
theorem okbranchforest961 : LeftTag (leftPass book paymentL 3 flagL) branchforest961 := ⟨by decide +kernel⟩
theorem okbranchforest980 : LeftTag (leftPass book paymentL 3 flagL) branchforest980 := ⟨by decide +kernel⟩
theorem okbranchforest981 : LeftTag (leftPass book paymentL 3 flagL) branchforest981 := tagTree (k:=1848) okbranchforest961 okbranchforest980
theorem okbranchforest982 : LeftTag (leftPass book paymentL 3 flagL) branchforest982 := ⟨by decide +kernel⟩
theorem okbranchforest983 : LeftTag (leftPass book paymentL 3 flagL) branchforest983 := ⟨by decide +kernel⟩
theorem okbranchforest984 : LeftTag (leftPass book paymentL 3 flagL) branchforest984 := tagTree (k:=1544) okbranchforest982 okbranchforest983
theorem okbranchforest985 : LeftTag (leftPass book paymentL 3 flagL) branchforest985 := tagTree (k:=15241) okbranchforest981 okbranchforest984
theorem okbranchforest986 : LeftTag (leftPass book paymentL 3 flagL) branchforest986 := tagTree (k:=24221) okbranchforest921 okbranchforest985
theorem okforest : LeftTag (leftPass book paymentL 3 flagL) forest := tagShift (k:=39) okbranchforest986
theorem part0to8 : RegionTag forest book 3 flagR c0320 0 8 := ⟨by decide +kernel⟩
theorem part8to16 : RegionTag forest book 3 flagR c0320 8 8 := ⟨by decide +kernel⟩
theorem part0to16 : RegionTag forest book 3 flagR c0320 0 16 := tagJoin part0to8 part8to16
theorem part16to24 : RegionTag forest book 3 flagR c0320 16 8 := ⟨by decide +kernel⟩
theorem part24to32 : RegionTag forest book 3 flagR c0320 24 8 := ⟨by decide +kernel⟩
theorem part16to32 : RegionTag forest book 3 flagR c0320 16 16 := tagJoin part16to24 part24to32
theorem part0to32 : RegionTag forest book 3 flagR c0320 0 32 := tagJoin part0to16 part16to32
theorem part32to40 : RegionTag forest book 3 flagR c0320 32 8 := ⟨by decide +kernel⟩
theorem part40to48 : RegionTag forest book 3 flagR c0320 40 8 := ⟨by decide +kernel⟩
theorem part32to48 : RegionTag forest book 3 flagR c0320 32 16 := tagJoin part32to40 part40to48
theorem part48to56 : RegionTag forest book 3 flagR c0320 48 8 := ⟨by decide +kernel⟩
theorem part56to64 : RegionTag forest book 3 flagR c0320 56 8 := ⟨by decide +kernel⟩
theorem part64to72 : RegionTag forest book 3 flagR c0320 64 8 := ⟨by decide +kernel⟩
theorem part56to72 : RegionTag forest book 3 flagR c0320 56 16 := tagJoin part56to64 part64to72
theorem part48to72 : RegionTag forest book 3 flagR c0320 48 24 := tagJoin part48to56 part56to72
theorem part32to72 : RegionTag forest book 3 flagR c0320 32 40 := tagJoin part32to48 part48to72
theorem part0to72 : RegionTag forest book 3 flagR c0320 0 72 := tagJoin part0to32 part32to72
theorem part72to80 : RegionTag forest book 3 flagR c0320 72 8 := ⟨by decide +kernel⟩
theorem part80to88 : RegionTag forest book 3 flagR c0320 80 8 := ⟨by decide +kernel⟩
theorem part72to88 : RegionTag forest book 3 flagR c0320 72 16 := tagJoin part72to80 part80to88
theorem part88to96 : RegionTag forest book 3 flagR c0320 88 8 := ⟨by decide +kernel⟩
theorem part96to104 : RegionTag forest book 3 flagR c0320 96 8 := ⟨by decide +kernel⟩
theorem part88to104 : RegionTag forest book 3 flagR c0320 88 16 := tagJoin part88to96 part96to104
theorem part72to104 : RegionTag forest book 3 flagR c0320 72 32 := tagJoin part72to88 part88to104
theorem part104to112 : RegionTag forest book 3 flagR c0320 104 8 := ⟨by decide +kernel⟩
theorem part112to120 : RegionTag forest book 3 flagR c0320 112 8 := ⟨by decide +kernel⟩
theorem part104to120 : RegionTag forest book 3 flagR c0320 104 16 := tagJoin part104to112 part112to120
theorem part120to128 : RegionTag forest book 3 flagR c0320 120 8 := ⟨by decide +kernel⟩
theorem part128to136 : RegionTag forest book 3 flagR c0320 128 8 := ⟨by decide +kernel⟩
theorem part136to144 : RegionTag forest book 3 flagR c0320 136 8 := ⟨by decide +kernel⟩
theorem part128to144 : RegionTag forest book 3 flagR c0320 128 16 := tagJoin part128to136 part136to144
theorem part120to144 : RegionTag forest book 3 flagR c0320 120 24 := tagJoin part120to128 part128to144
theorem part104to144 : RegionTag forest book 3 flagR c0320 104 40 := tagJoin part104to120 part120to144
theorem part72to144 : RegionTag forest book 3 flagR c0320 72 72 := tagJoin part72to104 part104to144
theorem part0to144 : RegionTag forest book 3 flagR c0320 0 144 := tagJoin part0to72 part72to144
theorem part144to152 : RegionTag forest book 3 flagR c0320 144 8 := ⟨by decide +kernel⟩
theorem part152to160 : RegionTag forest book 3 flagR c0320 152 8 := ⟨by decide +kernel⟩
theorem part144to160 : RegionTag forest book 3 flagR c0320 144 16 := tagJoin part144to152 part152to160
theorem part160to168 : RegionTag forest book 3 flagR c0320 160 8 := ⟨by decide +kernel⟩
theorem part168to176 : RegionTag forest book 3 flagR c0320 168 8 := ⟨by decide +kernel⟩
theorem part160to176 : RegionTag forest book 3 flagR c0320 160 16 := tagJoin part160to168 part168to176
theorem part144to176 : RegionTag forest book 3 flagR c0320 144 32 := tagJoin part144to160 part160to176
theorem part176to184 : RegionTag forest book 3 flagR c0320 176 8 := ⟨by decide +kernel⟩
theorem part184to192 : RegionTag forest book 3 flagR c0320 184 8 := ⟨by decide +kernel⟩
theorem part176to192 : RegionTag forest book 3 flagR c0320 176 16 := tagJoin part176to184 part184to192
theorem part192to200 : RegionTag forest book 3 flagR c0320 192 8 := ⟨by decide +kernel⟩
theorem part200to208 : RegionTag forest book 3 flagR c0320 200 8 := ⟨by decide +kernel⟩
theorem part208to216 : RegionTag forest book 3 flagR c0320 208 8 := ⟨by decide +kernel⟩
theorem part200to216 : RegionTag forest book 3 flagR c0320 200 16 := tagJoin part200to208 part208to216
theorem part192to216 : RegionTag forest book 3 flagR c0320 192 24 := tagJoin part192to200 part200to216
theorem part176to216 : RegionTag forest book 3 flagR c0320 176 40 := tagJoin part176to192 part192to216
theorem part144to216 : RegionTag forest book 3 flagR c0320 144 72 := tagJoin part144to176 part176to216
theorem part216to224 : RegionTag forest book 3 flagR c0320 216 8 := ⟨by decide +kernel⟩
theorem part224to232 : RegionTag forest book 3 flagR c0320 224 8 := ⟨by decide +kernel⟩
theorem part216to232 : RegionTag forest book 3 flagR c0320 216 16 := tagJoin part216to224 part224to232
theorem part232to240 : RegionTag forest book 3 flagR c0320 232 8 := ⟨by decide +kernel⟩
theorem part240to248 : RegionTag forest book 3 flagR c0320 240 8 := ⟨by decide +kernel⟩
theorem part232to248 : RegionTag forest book 3 flagR c0320 232 16 := tagJoin part232to240 part240to248
theorem part216to248 : RegionTag forest book 3 flagR c0320 216 32 := tagJoin part216to232 part232to248
theorem part248to256 : RegionTag forest book 3 flagR c0320 248 8 := ⟨by decide +kernel⟩
theorem part256to264 : RegionTag forest book 3 flagR c0320 256 8 := ⟨by decide +kernel⟩
theorem part248to264 : RegionTag forest book 3 flagR c0320 248 16 := tagJoin part248to256 part256to264
theorem part264to272 : RegionTag forest book 3 flagR c0320 264 8 := ⟨by decide +kernel⟩
theorem part272to280 : RegionTag forest book 3 flagR c0320 272 8 := ⟨by decide +kernel⟩
theorem part280to288 : RegionTag forest book 3 flagR c0320 280 8 := ⟨by decide +kernel⟩
theorem part272to288 : RegionTag forest book 3 flagR c0320 272 16 := tagJoin part272to280 part280to288
theorem part264to288 : RegionTag forest book 3 flagR c0320 264 24 := tagJoin part264to272 part272to288
theorem part248to288 : RegionTag forest book 3 flagR c0320 248 40 := tagJoin part248to264 part264to288
theorem part216to288 : RegionTag forest book 3 flagR c0320 216 72 := tagJoin part216to248 part248to288
theorem part144to288 : RegionTag forest book 3 flagR c0320 144 144 := tagJoin part144to216 part216to288
theorem part0to288 : RegionTag forest book 3 flagR c0320 0 288 := tagJoin part0to144 part144to288

theorem complete : Complete forest book 3 paymentL paymentR flagL flagR c0320 :=
  tagFinish colsCount clean funds okforest part0to288

end EdenSix.Rk03200
#print axioms EdenSix.Rk03200.complete
