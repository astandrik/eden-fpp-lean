import S6Tag
import S6Forestk00221
import S6Raw0022

namespace EdenSix.Rk00221
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0022.length = 276 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest360 : LeftTag (leftPass book paymentL 0 flagL) branchforest360 := ⟨by decide +kernel⟩
theorem okbranchforest502 : LeftTag (leftPass book paymentL 0 flagL) branchforest502 := ⟨by decide +kernel⟩
theorem okbranchforest503 : LeftTag (leftPass book paymentL 0 flagL) branchforest503 := tagTree (k:=9246) okbranchforest360 okbranchforest502
theorem okbranchforest579 : LeftTag (leftPass book paymentL 0 flagL) branchforest579 := ⟨by decide +kernel⟩
theorem okbranchforest583 : LeftTag (leftPass book paymentL 0 flagL) branchforest583 := ⟨by decide +kernel⟩
theorem okbranchforest584 : LeftTag (leftPass book paymentL 0 flagL) branchforest584 := tagTree (k:=14633) okbranchforest579 okbranchforest583
theorem okbranchforest585 : LeftTag (leftPass book paymentL 0 flagL) branchforest585 := tagTree (k:=24179) okbranchforest503 okbranchforest584
theorem okforest : LeftTag (leftPass book paymentL 0 flagL) forest := tagShift (k:=77) okbranchforest585
theorem part0to14 : RegionTag forest book 0 flagR c0022 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 0 flagR c0022 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 0 flagR c0022 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 0 flagR c0022 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 0 flagR c0022 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 0 flagR c0022 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 0 flagR c0022 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 0 flagR c0022 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 0 flagR c0022 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 0 flagR c0022 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 0 flagR c0022 84 14 := ⟨by decide +kernel⟩
theorem part70to98 : RegionTag forest book 0 flagR c0022 70 28 := tagJoin part70to84 part84to98
theorem part98to112 : RegionTag forest book 0 flagR c0022 98 14 := ⟨by decide +kernel⟩
theorem part112to126 : RegionTag forest book 0 flagR c0022 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 0 flagR c0022 126 14 := ⟨by decide +kernel⟩
theorem part112to140 : RegionTag forest book 0 flagR c0022 112 28 := tagJoin part112to126 part126to140
theorem part98to140 : RegionTag forest book 0 flagR c0022 98 42 := tagJoin part98to112 part112to140
theorem part70to140 : RegionTag forest book 0 flagR c0022 70 70 := tagJoin part70to98 part98to140
theorem part0to140 : RegionTag forest book 0 flagR c0022 0 140 := tagJoin part0to70 part70to140
theorem part140to154 : RegionTag forest book 0 flagR c0022 140 14 := ⟨by decide +kernel⟩
theorem part154to168 : RegionTag forest book 0 flagR c0022 154 14 := ⟨by decide +kernel⟩
theorem part140to168 : RegionTag forest book 0 flagR c0022 140 28 := tagJoin part140to154 part154to168
theorem part168to182 : RegionTag forest book 0 flagR c0022 168 14 := ⟨by decide +kernel⟩
theorem part182to196 : RegionTag forest book 0 flagR c0022 182 14 := ⟨by decide +kernel⟩
theorem part196to210 : RegionTag forest book 0 flagR c0022 196 14 := ⟨by decide +kernel⟩
theorem part182to210 : RegionTag forest book 0 flagR c0022 182 28 := tagJoin part182to196 part196to210
theorem part168to210 : RegionTag forest book 0 flagR c0022 168 42 := tagJoin part168to182 part182to210
theorem part140to210 : RegionTag forest book 0 flagR c0022 140 70 := tagJoin part140to168 part168to210
theorem part210to224 : RegionTag forest book 0 flagR c0022 210 14 := ⟨by decide +kernel⟩
theorem part224to238 : RegionTag forest book 0 flagR c0022 224 14 := ⟨by decide +kernel⟩
theorem part210to238 : RegionTag forest book 0 flagR c0022 210 28 := tagJoin part210to224 part224to238
theorem part238to252 : RegionTag forest book 0 flagR c0022 238 14 := ⟨by decide +kernel⟩
theorem part252to266 : RegionTag forest book 0 flagR c0022 252 14 := ⟨by decide +kernel⟩
theorem part266to276 : RegionTag forest book 0 flagR c0022 266 10 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 0 flagR c0022 252 24 := tagJoin part252to266 part266to276
theorem part238to276 : RegionTag forest book 0 flagR c0022 238 38 := tagJoin part238to252 part252to276
theorem part210to276 : RegionTag forest book 0 flagR c0022 210 66 := tagJoin part210to238 part238to276
theorem part140to276 : RegionTag forest book 0 flagR c0022 140 136 := tagJoin part140to210 part210to276
theorem part0to276 : RegionTag forest book 0 flagR c0022 0 276 := tagJoin part0to140 part140to276

theorem complete : Complete forest book 0 paymentL paymentR flagL flagR c0022 :=
  tagFinish colsCount clean funds okforest part0to276

end EdenSix.Rk00221
#print axioms EdenSix.Rk00221.complete
