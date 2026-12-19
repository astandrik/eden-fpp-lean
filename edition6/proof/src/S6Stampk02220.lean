import S6Tag
import S6Forestk02220
import S6Raw0222

namespace EdenSix.Rk02220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0222.length = 284 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest422 : LeftTag (leftPass book paymentL 2 flagL) branchforest422 := ⟨by decide +kernel⟩
theorem okbranchforest539 : LeftTag (leftPass book paymentL 2 flagL) branchforest539 := ⟨by decide +kernel⟩
theorem okbranchforest540 : LeftTag (leftPass book paymentL 2 flagL) branchforest540 := tagTree (k:=10018) okbranchforest422 okbranchforest539
theorem okbranchforest584 : LeftTag (leftPass book paymentL 2 flagL) branchforest584 := ⟨by decide +kernel⟩
theorem okbranchforest617 : LeftTag (leftPass book paymentL 2 flagL) branchforest617 := ⟨by decide +kernel⟩
theorem okbranchforest618 : LeftTag (leftPass book paymentL 2 flagL) branchforest618 := tagTree (k:=14942) okbranchforest584 okbranchforest617
theorem okbranchforest619 : LeftTag (leftPass book paymentL 2 flagL) branchforest619 := tagTree (k:=25109) okbranchforest540 okbranchforest618
theorem okforest : LeftTag (leftPass book paymentL 2 flagL) forest := tagShift (k:=77) okbranchforest619
theorem part0to14 : RegionTag forest book 2 flagR c0222 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 2 flagR c0222 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 2 flagR c0222 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 2 flagR c0222 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 2 flagR c0222 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 2 flagR c0222 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 2 flagR c0222 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 2 flagR c0222 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 2 flagR c0222 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 2 flagR c0222 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 2 flagR c0222 84 14 := ⟨by decide +kernel⟩
theorem part70to98 : RegionTag forest book 2 flagR c0222 70 28 := tagJoin part70to84 part84to98
theorem part98to112 : RegionTag forest book 2 flagR c0222 98 14 := ⟨by decide +kernel⟩
theorem part112to126 : RegionTag forest book 2 flagR c0222 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 2 flagR c0222 126 14 := ⟨by decide +kernel⟩
theorem part112to140 : RegionTag forest book 2 flagR c0222 112 28 := tagJoin part112to126 part126to140
theorem part98to140 : RegionTag forest book 2 flagR c0222 98 42 := tagJoin part98to112 part112to140
theorem part70to140 : RegionTag forest book 2 flagR c0222 70 70 := tagJoin part70to98 part98to140
theorem part0to140 : RegionTag forest book 2 flagR c0222 0 140 := tagJoin part0to70 part70to140
theorem part140to154 : RegionTag forest book 2 flagR c0222 140 14 := ⟨by decide +kernel⟩
theorem part154to168 : RegionTag forest book 2 flagR c0222 154 14 := ⟨by decide +kernel⟩
theorem part140to168 : RegionTag forest book 2 flagR c0222 140 28 := tagJoin part140to154 part154to168
theorem part168to182 : RegionTag forest book 2 flagR c0222 168 14 := ⟨by decide +kernel⟩
theorem part182to196 : RegionTag forest book 2 flagR c0222 182 14 := ⟨by decide +kernel⟩
theorem part196to210 : RegionTag forest book 2 flagR c0222 196 14 := ⟨by decide +kernel⟩
theorem part182to210 : RegionTag forest book 2 flagR c0222 182 28 := tagJoin part182to196 part196to210
theorem part168to210 : RegionTag forest book 2 flagR c0222 168 42 := tagJoin part168to182 part182to210
theorem part140to210 : RegionTag forest book 2 flagR c0222 140 70 := tagJoin part140to168 part168to210
theorem part210to224 : RegionTag forest book 2 flagR c0222 210 14 := ⟨by decide +kernel⟩
theorem part224to238 : RegionTag forest book 2 flagR c0222 224 14 := ⟨by decide +kernel⟩
theorem part238to252 : RegionTag forest book 2 flagR c0222 238 14 := ⟨by decide +kernel⟩
theorem part224to252 : RegionTag forest book 2 flagR c0222 224 28 := tagJoin part224to238 part238to252
theorem part210to252 : RegionTag forest book 2 flagR c0222 210 42 := tagJoin part210to224 part224to252
theorem part252to266 : RegionTag forest book 2 flagR c0222 252 14 := ⟨by decide +kernel⟩
theorem part266to280 : RegionTag forest book 2 flagR c0222 266 14 := ⟨by decide +kernel⟩
theorem part280to284 : RegionTag forest book 2 flagR c0222 280 4 := ⟨by decide +kernel⟩
theorem part266to284 : RegionTag forest book 2 flagR c0222 266 18 := tagJoin part266to280 part280to284
theorem part252to284 : RegionTag forest book 2 flagR c0222 252 32 := tagJoin part252to266 part266to284
theorem part210to284 : RegionTag forest book 2 flagR c0222 210 74 := tagJoin part210to252 part252to284
theorem part140to284 : RegionTag forest book 2 flagR c0222 140 144 := tagJoin part140to210 part210to284
theorem part0to284 : RegionTag forest book 2 flagR c0222 0 284 := tagJoin part0to140 part140to284

theorem complete : Complete forest book 2 paymentL paymentR flagL flagR c0222 :=
  tagFinish colsCount clean funds okforest part0to284

end EdenSix.Rk02220
#print axioms EdenSix.Rk02220.complete
