import S6Tag
import S6Forestk00111
import S6Raw0011

namespace EdenSix.Rk00111
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0011.length = 276 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest391 : LeftTag (leftPass book paymentL 0 flagL) branchforest391 := ⟨by decide +kernel⟩
theorem okbranchforest559 : LeftTag (leftPass book paymentL 0 flagL) branchforest559 := ⟨by decide +kernel⟩
theorem okbranchforest560 : LeftTag (leftPass book paymentL 0 flagL) branchforest560 := tagTree (k:=8780) okbranchforest391 okbranchforest559
theorem okbranchforest646 : LeftTag (leftPass book paymentL 0 flagL) branchforest646 := ⟨by decide +kernel⟩
theorem okbranchforest655 : LeftTag (leftPass book paymentL 0 flagL) branchforest655 := ⟨by decide +kernel⟩
theorem okbranchforest656 : LeftTag (leftPass book paymentL 0 flagL) branchforest656 := tagTree (k:=15247) okbranchforest646 okbranchforest655
theorem okbranchforest657 : LeftTag (leftPass book paymentL 0 flagL) branchforest657 := tagTree (k:=23564) okbranchforest560 okbranchforest656
theorem okforest : LeftTag (leftPass book paymentL 0 flagL) forest := tagShift (k:=77) okbranchforest657
theorem part0to14 : RegionTag forest book 0 flagR c0011 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 0 flagR c0011 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 0 flagR c0011 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 0 flagR c0011 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 0 flagR c0011 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 0 flagR c0011 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 0 flagR c0011 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 0 flagR c0011 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 0 flagR c0011 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 0 flagR c0011 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 0 flagR c0011 84 14 := ⟨by decide +kernel⟩
theorem part70to98 : RegionTag forest book 0 flagR c0011 70 28 := tagJoin part70to84 part84to98
theorem part98to112 : RegionTag forest book 0 flagR c0011 98 14 := ⟨by decide +kernel⟩
theorem part112to126 : RegionTag forest book 0 flagR c0011 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 0 flagR c0011 126 14 := ⟨by decide +kernel⟩
theorem part112to140 : RegionTag forest book 0 flagR c0011 112 28 := tagJoin part112to126 part126to140
theorem part98to140 : RegionTag forest book 0 flagR c0011 98 42 := tagJoin part98to112 part112to140
theorem part70to140 : RegionTag forest book 0 flagR c0011 70 70 := tagJoin part70to98 part98to140
theorem part0to140 : RegionTag forest book 0 flagR c0011 0 140 := tagJoin part0to70 part70to140
theorem part140to154 : RegionTag forest book 0 flagR c0011 140 14 := ⟨by decide +kernel⟩
theorem part154to168 : RegionTag forest book 0 flagR c0011 154 14 := ⟨by decide +kernel⟩
theorem part140to168 : RegionTag forest book 0 flagR c0011 140 28 := tagJoin part140to154 part154to168
theorem part168to182 : RegionTag forest book 0 flagR c0011 168 14 := ⟨by decide +kernel⟩
theorem part182to196 : RegionTag forest book 0 flagR c0011 182 14 := ⟨by decide +kernel⟩
theorem part196to210 : RegionTag forest book 0 flagR c0011 196 14 := ⟨by decide +kernel⟩
theorem part182to210 : RegionTag forest book 0 flagR c0011 182 28 := tagJoin part182to196 part196to210
theorem part168to210 : RegionTag forest book 0 flagR c0011 168 42 := tagJoin part168to182 part182to210
theorem part140to210 : RegionTag forest book 0 flagR c0011 140 70 := tagJoin part140to168 part168to210
theorem part210to224 : RegionTag forest book 0 flagR c0011 210 14 := ⟨by decide +kernel⟩
theorem part224to238 : RegionTag forest book 0 flagR c0011 224 14 := ⟨by decide +kernel⟩
theorem part210to238 : RegionTag forest book 0 flagR c0011 210 28 := tagJoin part210to224 part224to238
theorem part238to252 : RegionTag forest book 0 flagR c0011 238 14 := ⟨by decide +kernel⟩
theorem part252to266 : RegionTag forest book 0 flagR c0011 252 14 := ⟨by decide +kernel⟩
theorem part266to276 : RegionTag forest book 0 flagR c0011 266 10 := ⟨by decide +kernel⟩
theorem part252to276 : RegionTag forest book 0 flagR c0011 252 24 := tagJoin part252to266 part266to276
theorem part238to276 : RegionTag forest book 0 flagR c0011 238 38 := tagJoin part238to252 part252to276
theorem part210to276 : RegionTag forest book 0 flagR c0011 210 66 := tagJoin part210to238 part238to276
theorem part140to276 : RegionTag forest book 0 flagR c0011 140 136 := tagJoin part140to210 part210to276
theorem part0to276 : RegionTag forest book 0 flagR c0011 0 276 := tagJoin part0to140 part140to276

theorem complete : Complete forest book 0 paymentL paymentR flagL flagR c0011 :=
  tagFinish colsCount clean funds okforest part0to276

end EdenSix.Rk00111
#print axioms EdenSix.Rk00111.complete
