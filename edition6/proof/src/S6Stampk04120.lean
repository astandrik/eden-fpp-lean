import S6Tag
import S6Forestk04120
import S6Raw0412

namespace EdenSix.Rk04120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0412.length = 292 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest356 : LeftTag (leftPass book paymentL 4 flagL) branchforest356 := ⟨by decide +kernel⟩
theorem okbranchforest505 : LeftTag (leftPass book paymentL 4 flagL) branchforest505 := ⟨by decide +kernel⟩
theorem okbranchforest506 : LeftTag (leftPass book paymentL 4 flagL) branchforest506 := tagTree (k:=10631) okbranchforest356 okbranchforest505
theorem okbranchforest616 : LeftTag (leftPass book paymentL 4 flagL) branchforest616 := ⟨by decide +kernel⟩
theorem okbranchforest645 : LeftTag (leftPass book paymentL 4 flagL) branchforest645 := ⟨by decide +kernel⟩
theorem okbranchforest646 : LeftTag (leftPass book paymentL 4 flagL) branchforest646 := tagTree (k:=14169) okbranchforest616 okbranchforest645
theorem okbranchforest647 : LeftTag (leftPass book paymentL 4 flagL) branchforest647 := tagTree (k:=25262) okbranchforest506 okbranchforest646
theorem okforest : LeftTag (leftPass book paymentL 4 flagL) forest := tagShift (k:=77) okbranchforest647
theorem part0to14 : RegionTag forest book 4 flagR c0412 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 4 flagR c0412 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 4 flagR c0412 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 4 flagR c0412 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 4 flagR c0412 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 4 flagR c0412 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 4 flagR c0412 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 4 flagR c0412 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 4 flagR c0412 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 4 flagR c0412 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 4 flagR c0412 84 14 := ⟨by decide +kernel⟩
theorem part70to98 : RegionTag forest book 4 flagR c0412 70 28 := tagJoin part70to84 part84to98
theorem part98to112 : RegionTag forest book 4 flagR c0412 98 14 := ⟨by decide +kernel⟩
theorem part112to126 : RegionTag forest book 4 flagR c0412 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 4 flagR c0412 126 14 := ⟨by decide +kernel⟩
theorem part112to140 : RegionTag forest book 4 flagR c0412 112 28 := tagJoin part112to126 part126to140
theorem part98to140 : RegionTag forest book 4 flagR c0412 98 42 := tagJoin part98to112 part112to140
theorem part70to140 : RegionTag forest book 4 flagR c0412 70 70 := tagJoin part70to98 part98to140
theorem part0to140 : RegionTag forest book 4 flagR c0412 0 140 := tagJoin part0to70 part70to140
theorem part140to154 : RegionTag forest book 4 flagR c0412 140 14 := ⟨by decide +kernel⟩
theorem part154to168 : RegionTag forest book 4 flagR c0412 154 14 := ⟨by decide +kernel⟩
theorem part140to168 : RegionTag forest book 4 flagR c0412 140 28 := tagJoin part140to154 part154to168
theorem part168to182 : RegionTag forest book 4 flagR c0412 168 14 := ⟨by decide +kernel⟩
theorem part182to196 : RegionTag forest book 4 flagR c0412 182 14 := ⟨by decide +kernel⟩
theorem part196to210 : RegionTag forest book 4 flagR c0412 196 14 := ⟨by decide +kernel⟩
theorem part182to210 : RegionTag forest book 4 flagR c0412 182 28 := tagJoin part182to196 part196to210
theorem part168to210 : RegionTag forest book 4 flagR c0412 168 42 := tagJoin part168to182 part182to210
theorem part140to210 : RegionTag forest book 4 flagR c0412 140 70 := tagJoin part140to168 part168to210
theorem part210to224 : RegionTag forest book 4 flagR c0412 210 14 := ⟨by decide +kernel⟩
theorem part224to238 : RegionTag forest book 4 flagR c0412 224 14 := ⟨by decide +kernel⟩
theorem part238to252 : RegionTag forest book 4 flagR c0412 238 14 := ⟨by decide +kernel⟩
theorem part224to252 : RegionTag forest book 4 flagR c0412 224 28 := tagJoin part224to238 part238to252
theorem part210to252 : RegionTag forest book 4 flagR c0412 210 42 := tagJoin part210to224 part224to252
theorem part252to266 : RegionTag forest book 4 flagR c0412 252 14 := ⟨by decide +kernel⟩
theorem part266to280 : RegionTag forest book 4 flagR c0412 266 14 := ⟨by decide +kernel⟩
theorem part280to292 : RegionTag forest book 4 flagR c0412 280 12 := ⟨by decide +kernel⟩
theorem part266to292 : RegionTag forest book 4 flagR c0412 266 26 := tagJoin part266to280 part280to292
theorem part252to292 : RegionTag forest book 4 flagR c0412 252 40 := tagJoin part252to266 part266to292
theorem part210to292 : RegionTag forest book 4 flagR c0412 210 82 := tagJoin part210to252 part252to292
theorem part140to292 : RegionTag forest book 4 flagR c0412 140 152 := tagJoin part140to210 part210to292
theorem part0to292 : RegionTag forest book 4 flagR c0412 0 292 := tagJoin part0to140 part140to292

theorem complete : Complete forest book 4 paymentL paymentR flagL flagR c0412 :=
  tagFinish colsCount clean funds okforest part0to292

end EdenSix.Rk04120
#print axioms EdenSix.Rk04120.complete
