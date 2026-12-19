import S6Tag
import S6Forestk04020
import S6Raw0402

namespace EdenSix.Rk04020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0402.length = 292 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest346 : LeftTag (leftPass book paymentL 4 flagL) branchforest346 := ⟨by decide +kernel⟩
theorem okbranchforest492 : LeftTag (leftPass book paymentL 4 flagL) branchforest492 := ⟨by decide +kernel⟩
theorem okbranchforest493 : LeftTag (leftPass book paymentL 4 flagL) branchforest493 := tagTree (k:=10480) okbranchforest346 okbranchforest492
theorem okbranchforest603 : LeftTag (leftPass book paymentL 4 flagL) branchforest603 := ⟨by decide +kernel⟩
theorem okbranchforest632 : LeftTag (leftPass book paymentL 4 flagL) branchforest632 := ⟨by decide +kernel⟩
theorem okbranchforest633 : LeftTag (leftPass book paymentL 4 flagL) branchforest633 := tagTree (k:=14168) okbranchforest603 okbranchforest632
theorem okbranchforest634 : LeftTag (leftPass book paymentL 4 flagL) branchforest634 := tagTree (k:=25262) okbranchforest493 okbranchforest633
theorem okforest : LeftTag (leftPass book paymentL 4 flagL) forest := tagShift (k:=77) okbranchforest634
theorem part0to14 : RegionTag forest book 4 flagR c0402 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 4 flagR c0402 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 4 flagR c0402 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 4 flagR c0402 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 4 flagR c0402 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 4 flagR c0402 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 4 flagR c0402 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 4 flagR c0402 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 4 flagR c0402 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 4 flagR c0402 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 4 flagR c0402 84 14 := ⟨by decide +kernel⟩
theorem part70to98 : RegionTag forest book 4 flagR c0402 70 28 := tagJoin part70to84 part84to98
theorem part98to112 : RegionTag forest book 4 flagR c0402 98 14 := ⟨by decide +kernel⟩
theorem part112to126 : RegionTag forest book 4 flagR c0402 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 4 flagR c0402 126 14 := ⟨by decide +kernel⟩
theorem part112to140 : RegionTag forest book 4 flagR c0402 112 28 := tagJoin part112to126 part126to140
theorem part98to140 : RegionTag forest book 4 flagR c0402 98 42 := tagJoin part98to112 part112to140
theorem part70to140 : RegionTag forest book 4 flagR c0402 70 70 := tagJoin part70to98 part98to140
theorem part0to140 : RegionTag forest book 4 flagR c0402 0 140 := tagJoin part0to70 part70to140
theorem part140to154 : RegionTag forest book 4 flagR c0402 140 14 := ⟨by decide +kernel⟩
theorem part154to168 : RegionTag forest book 4 flagR c0402 154 14 := ⟨by decide +kernel⟩
theorem part140to168 : RegionTag forest book 4 flagR c0402 140 28 := tagJoin part140to154 part154to168
theorem part168to182 : RegionTag forest book 4 flagR c0402 168 14 := ⟨by decide +kernel⟩
theorem part182to196 : RegionTag forest book 4 flagR c0402 182 14 := ⟨by decide +kernel⟩
theorem part196to210 : RegionTag forest book 4 flagR c0402 196 14 := ⟨by decide +kernel⟩
theorem part182to210 : RegionTag forest book 4 flagR c0402 182 28 := tagJoin part182to196 part196to210
theorem part168to210 : RegionTag forest book 4 flagR c0402 168 42 := tagJoin part168to182 part182to210
theorem part140to210 : RegionTag forest book 4 flagR c0402 140 70 := tagJoin part140to168 part168to210
theorem part210to224 : RegionTag forest book 4 flagR c0402 210 14 := ⟨by decide +kernel⟩
theorem part224to238 : RegionTag forest book 4 flagR c0402 224 14 := ⟨by decide +kernel⟩
theorem part238to252 : RegionTag forest book 4 flagR c0402 238 14 := ⟨by decide +kernel⟩
theorem part224to252 : RegionTag forest book 4 flagR c0402 224 28 := tagJoin part224to238 part238to252
theorem part210to252 : RegionTag forest book 4 flagR c0402 210 42 := tagJoin part210to224 part224to252
theorem part252to266 : RegionTag forest book 4 flagR c0402 252 14 := ⟨by decide +kernel⟩
theorem part266to280 : RegionTag forest book 4 flagR c0402 266 14 := ⟨by decide +kernel⟩
theorem part280to292 : RegionTag forest book 4 flagR c0402 280 12 := ⟨by decide +kernel⟩
theorem part266to292 : RegionTag forest book 4 flagR c0402 266 26 := tagJoin part266to280 part280to292
theorem part252to292 : RegionTag forest book 4 flagR c0402 252 40 := tagJoin part252to266 part266to292
theorem part210to292 : RegionTag forest book 4 flagR c0402 210 82 := tagJoin part210to252 part252to292
theorem part140to292 : RegionTag forest book 4 flagR c0402 140 152 := tagJoin part140to210 part210to292
theorem part0to292 : RegionTag forest book 4 flagR c0402 0 292 := tagJoin part0to140 part140to292

theorem complete : Complete forest book 4 paymentL paymentR flagL flagR c0402 :=
  tagFinish colsCount clean funds okforest part0to292

end EdenSix.Rk04020
#print axioms EdenSix.Rk04020.complete
