import S6Tag
import S6Forestk09020
import S6Raw0902

namespace EdenSix.Rk09020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0902.length = 312 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest361 : LeftTag (leftPass book paymentL 9 flagL) branchforest361 := ⟨by decide +kernel⟩
theorem okbranchforest527 : LeftTag (leftPass book paymentL 9 flagL) branchforest527 := ⟨by decide +kernel⟩
theorem okbranchforest528 : LeftTag (leftPass book paymentL 9 flagL) branchforest528 := tagTree (k:=10940) okbranchforest361 okbranchforest527
theorem okbranchforest622 : LeftTag (leftPass book paymentL 9 flagL) branchforest622 := ⟨by decide +kernel⟩
theorem okbranchforest658 : LeftTag (leftPass book paymentL 9 flagL) branchforest658 := ⟨by decide +kernel⟩
theorem okbranchforest659 : LeftTag (leftPass book paymentL 9 flagL) branchforest659 := tagTree (k:=14036) okbranchforest622 okbranchforest658
theorem okbranchforest660 : LeftTag (leftPass book paymentL 9 flagL) branchforest660 := tagTree (k:=25416) okbranchforest528 okbranchforest659
theorem okforest : LeftTag (leftPass book paymentL 9 flagL) forest := tagShift (k:=77) okbranchforest660
theorem part0to14 : RegionTag forest book 9 flagR c0902 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 9 flagR c0902 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 9 flagR c0902 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 9 flagR c0902 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 9 flagR c0902 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 9 flagR c0902 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 9 flagR c0902 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 9 flagR c0902 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 9 flagR c0902 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 9 flagR c0902 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 9 flagR c0902 84 14 := ⟨by decide +kernel⟩
theorem part98to112 : RegionTag forest book 9 flagR c0902 98 14 := ⟨by decide +kernel⟩
theorem part84to112 : RegionTag forest book 9 flagR c0902 84 28 := tagJoin part84to98 part98to112
theorem part70to112 : RegionTag forest book 9 flagR c0902 70 42 := tagJoin part70to84 part84to112
theorem part112to126 : RegionTag forest book 9 flagR c0902 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 9 flagR c0902 126 14 := ⟨by decide +kernel⟩
theorem part140to154 : RegionTag forest book 9 flagR c0902 140 14 := ⟨by decide +kernel⟩
theorem part126to154 : RegionTag forest book 9 flagR c0902 126 28 := tagJoin part126to140 part140to154
theorem part112to154 : RegionTag forest book 9 flagR c0902 112 42 := tagJoin part112to126 part126to154
theorem part70to154 : RegionTag forest book 9 flagR c0902 70 84 := tagJoin part70to112 part112to154
theorem part0to154 : RegionTag forest book 9 flagR c0902 0 154 := tagJoin part0to70 part70to154
theorem part154to168 : RegionTag forest book 9 flagR c0902 154 14 := ⟨by decide +kernel⟩
theorem part168to182 : RegionTag forest book 9 flagR c0902 168 14 := ⟨by decide +kernel⟩
theorem part182to196 : RegionTag forest book 9 flagR c0902 182 14 := ⟨by decide +kernel⟩
theorem part168to196 : RegionTag forest book 9 flagR c0902 168 28 := tagJoin part168to182 part182to196
theorem part154to196 : RegionTag forest book 9 flagR c0902 154 42 := tagJoin part154to168 part168to196
theorem part196to210 : RegionTag forest book 9 flagR c0902 196 14 := ⟨by decide +kernel⟩
theorem part210to224 : RegionTag forest book 9 flagR c0902 210 14 := ⟨by decide +kernel⟩
theorem part224to238 : RegionTag forest book 9 flagR c0902 224 14 := ⟨by decide +kernel⟩
theorem part210to238 : RegionTag forest book 9 flagR c0902 210 28 := tagJoin part210to224 part224to238
theorem part196to238 : RegionTag forest book 9 flagR c0902 196 42 := tagJoin part196to210 part210to238
theorem part154to238 : RegionTag forest book 9 flagR c0902 154 84 := tagJoin part154to196 part196to238
theorem part238to252 : RegionTag forest book 9 flagR c0902 238 14 := ⟨by decide +kernel⟩
theorem part252to266 : RegionTag forest book 9 flagR c0902 252 14 := ⟨by decide +kernel⟩
theorem part266to280 : RegionTag forest book 9 flagR c0902 266 14 := ⟨by decide +kernel⟩
theorem part252to280 : RegionTag forest book 9 flagR c0902 252 28 := tagJoin part252to266 part266to280
theorem part238to280 : RegionTag forest book 9 flagR c0902 238 42 := tagJoin part238to252 part252to280
theorem part280to294 : RegionTag forest book 9 flagR c0902 280 14 := ⟨by decide +kernel⟩
theorem part294to308 : RegionTag forest book 9 flagR c0902 294 14 := ⟨by decide +kernel⟩
theorem part308to312 : RegionTag forest book 9 flagR c0902 308 4 := ⟨by decide +kernel⟩
theorem part294to312 : RegionTag forest book 9 flagR c0902 294 18 := tagJoin part294to308 part308to312
theorem part280to312 : RegionTag forest book 9 flagR c0902 280 32 := tagJoin part280to294 part294to312
theorem part238to312 : RegionTag forest book 9 flagR c0902 238 74 := tagJoin part238to280 part280to312
theorem part154to312 : RegionTag forest book 9 flagR c0902 154 158 := tagJoin part154to238 part238to312
theorem part0to312 : RegionTag forest book 9 flagR c0902 0 312 := tagJoin part0to154 part154to312

theorem complete : Complete forest book 9 paymentL paymentR flagL flagR c0902 :=
  tagFinish colsCount clean funds okforest part0to312

end EdenSix.Rk09020
#print axioms EdenSix.Rk09020.complete
