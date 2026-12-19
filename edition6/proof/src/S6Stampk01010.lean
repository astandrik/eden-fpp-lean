import S6Tag
import S6Forestk01010
import S6Raw0101

namespace EdenSix.Rk01010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0101.length = 280 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest297 : LeftTag (leftPass book paymentL 1 flagL) branchforest297 := ⟨by decide +kernel⟩
theorem okbranchforest444 : LeftTag (leftPass book paymentL 1 flagL) branchforest444 := ⟨by decide +kernel⟩
theorem okbranchforest445 : LeftTag (leftPass book paymentL 1 flagL) branchforest445 := tagTree (k:=8471) okbranchforest297 okbranchforest444
theorem okbranchforest543 : LeftTag (leftPass book paymentL 1 flagL) branchforest543 := ⟨by decide +kernel⟩
theorem okbranchforest567 : LeftTag (leftPass book paymentL 1 flagL) branchforest567 := ⟨by decide +kernel⟩
theorem okbranchforest568 : LeftTag (leftPass book paymentL 1 flagL) branchforest568 := tagTree (k:=14788) okbranchforest543 okbranchforest567
theorem okbranchforest569 : LeftTag (leftPass book paymentL 1 flagL) branchforest569 := tagTree (k:=24025) okbranchforest445 okbranchforest568
theorem okforest : LeftTag (leftPass book paymentL 1 flagL) forest := tagShift (k:=77) okbranchforest569
theorem part0to14 : RegionTag forest book 1 flagR c0101 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 1 flagR c0101 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 1 flagR c0101 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 1 flagR c0101 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 1 flagR c0101 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 1 flagR c0101 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 1 flagR c0101 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 1 flagR c0101 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 1 flagR c0101 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 1 flagR c0101 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 1 flagR c0101 84 14 := ⟨by decide +kernel⟩
theorem part70to98 : RegionTag forest book 1 flagR c0101 70 28 := tagJoin part70to84 part84to98
theorem part98to112 : RegionTag forest book 1 flagR c0101 98 14 := ⟨by decide +kernel⟩
theorem part112to126 : RegionTag forest book 1 flagR c0101 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 1 flagR c0101 126 14 := ⟨by decide +kernel⟩
theorem part112to140 : RegionTag forest book 1 flagR c0101 112 28 := tagJoin part112to126 part126to140
theorem part98to140 : RegionTag forest book 1 flagR c0101 98 42 := tagJoin part98to112 part112to140
theorem part70to140 : RegionTag forest book 1 flagR c0101 70 70 := tagJoin part70to98 part98to140
theorem part0to140 : RegionTag forest book 1 flagR c0101 0 140 := tagJoin part0to70 part70to140
theorem part140to154 : RegionTag forest book 1 flagR c0101 140 14 := ⟨by decide +kernel⟩
theorem part154to168 : RegionTag forest book 1 flagR c0101 154 14 := ⟨by decide +kernel⟩
theorem part140to168 : RegionTag forest book 1 flagR c0101 140 28 := tagJoin part140to154 part154to168
theorem part168to182 : RegionTag forest book 1 flagR c0101 168 14 := ⟨by decide +kernel⟩
theorem part182to196 : RegionTag forest book 1 flagR c0101 182 14 := ⟨by decide +kernel⟩
theorem part196to210 : RegionTag forest book 1 flagR c0101 196 14 := ⟨by decide +kernel⟩
theorem part182to210 : RegionTag forest book 1 flagR c0101 182 28 := tagJoin part182to196 part196to210
theorem part168to210 : RegionTag forest book 1 flagR c0101 168 42 := tagJoin part168to182 part182to210
theorem part140to210 : RegionTag forest book 1 flagR c0101 140 70 := tagJoin part140to168 part168to210
theorem part210to224 : RegionTag forest book 1 flagR c0101 210 14 := ⟨by decide +kernel⟩
theorem part224to238 : RegionTag forest book 1 flagR c0101 224 14 := ⟨by decide +kernel⟩
theorem part210to238 : RegionTag forest book 1 flagR c0101 210 28 := tagJoin part210to224 part224to238
theorem part238to252 : RegionTag forest book 1 flagR c0101 238 14 := ⟨by decide +kernel⟩
theorem part252to266 : RegionTag forest book 1 flagR c0101 252 14 := ⟨by decide +kernel⟩
theorem part266to280 : RegionTag forest book 1 flagR c0101 266 14 := ⟨by decide +kernel⟩
theorem part252to280 : RegionTag forest book 1 flagR c0101 252 28 := tagJoin part252to266 part266to280
theorem part238to280 : RegionTag forest book 1 flagR c0101 238 42 := tagJoin part238to252 part252to280
theorem part210to280 : RegionTag forest book 1 flagR c0101 210 70 := tagJoin part210to238 part238to280
theorem part140to280 : RegionTag forest book 1 flagR c0101 140 140 := tagJoin part140to210 part210to280
theorem part0to280 : RegionTag forest book 1 flagR c0101 0 280 := tagJoin part0to140 part140to280

theorem complete : Complete forest book 1 paymentL paymentR flagL flagR c0101 :=
  tagFinish colsCount clean funds okforest part0to280

end EdenSix.Rk01010
#print axioms EdenSix.Rk01010.complete
