import S6Tag
import S6Forestk11220
import S6Raw1122

namespace EdenSix.Rk11220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c1122.length = 320 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest361 : LeftTag (leftPass book paymentL 11 flagL) branchforest361 := ⟨by decide +kernel⟩
theorem okbranchforest527 : LeftTag (leftPass book paymentL 11 flagL) branchforest527 := ⟨by decide +kernel⟩
theorem okbranchforest528 : LeftTag (leftPass book paymentL 11 flagL) branchforest528 := tagTree (k:=10940) okbranchforest361 okbranchforest527
theorem okbranchforest622 : LeftTag (leftPass book paymentL 11 flagL) branchforest622 := ⟨by decide +kernel⟩
theorem okbranchforest658 : LeftTag (leftPass book paymentL 11 flagL) branchforest658 := ⟨by decide +kernel⟩
theorem okbranchforest659 : LeftTag (leftPass book paymentL 11 flagL) branchforest659 := tagTree (k:=14036) okbranchforest622 okbranchforest658
theorem okbranchforest660 : LeftTag (leftPass book paymentL 11 flagL) branchforest660 := tagTree (k:=25416) okbranchforest528 okbranchforest659
theorem okforest : LeftTag (leftPass book paymentL 11 flagL) forest := tagShift (k:=77) okbranchforest660
theorem part0to14 : RegionTag forest book 11 flagR c1122 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 11 flagR c1122 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 11 flagR c1122 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 11 flagR c1122 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 11 flagR c1122 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 11 flagR c1122 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 11 flagR c1122 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 11 flagR c1122 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 11 flagR c1122 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 11 flagR c1122 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 11 flagR c1122 84 14 := ⟨by decide +kernel⟩
theorem part98to112 : RegionTag forest book 11 flagR c1122 98 14 := ⟨by decide +kernel⟩
theorem part84to112 : RegionTag forest book 11 flagR c1122 84 28 := tagJoin part84to98 part98to112
theorem part70to112 : RegionTag forest book 11 flagR c1122 70 42 := tagJoin part70to84 part84to112
theorem part112to126 : RegionTag forest book 11 flagR c1122 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 11 flagR c1122 126 14 := ⟨by decide +kernel⟩
theorem part140to154 : RegionTag forest book 11 flagR c1122 140 14 := ⟨by decide +kernel⟩
theorem part126to154 : RegionTag forest book 11 flagR c1122 126 28 := tagJoin part126to140 part140to154
theorem part112to154 : RegionTag forest book 11 flagR c1122 112 42 := tagJoin part112to126 part126to154
theorem part70to154 : RegionTag forest book 11 flagR c1122 70 84 := tagJoin part70to112 part112to154
theorem part0to154 : RegionTag forest book 11 flagR c1122 0 154 := tagJoin part0to70 part70to154
theorem part154to168 : RegionTag forest book 11 flagR c1122 154 14 := ⟨by decide +kernel⟩
theorem part168to182 : RegionTag forest book 11 flagR c1122 168 14 := ⟨by decide +kernel⟩
theorem part182to196 : RegionTag forest book 11 flagR c1122 182 14 := ⟨by decide +kernel⟩
theorem part168to196 : RegionTag forest book 11 flagR c1122 168 28 := tagJoin part168to182 part182to196
theorem part154to196 : RegionTag forest book 11 flagR c1122 154 42 := tagJoin part154to168 part168to196
theorem part196to210 : RegionTag forest book 11 flagR c1122 196 14 := ⟨by decide +kernel⟩
theorem part210to224 : RegionTag forest book 11 flagR c1122 210 14 := ⟨by decide +kernel⟩
theorem part224to238 : RegionTag forest book 11 flagR c1122 224 14 := ⟨by decide +kernel⟩
theorem part210to238 : RegionTag forest book 11 flagR c1122 210 28 := tagJoin part210to224 part224to238
theorem part196to238 : RegionTag forest book 11 flagR c1122 196 42 := tagJoin part196to210 part210to238
theorem part154to238 : RegionTag forest book 11 flagR c1122 154 84 := tagJoin part154to196 part196to238
theorem part238to252 : RegionTag forest book 11 flagR c1122 238 14 := ⟨by decide +kernel⟩
theorem part252to266 : RegionTag forest book 11 flagR c1122 252 14 := ⟨by decide +kernel⟩
theorem part266to280 : RegionTag forest book 11 flagR c1122 266 14 := ⟨by decide +kernel⟩
theorem part252to280 : RegionTag forest book 11 flagR c1122 252 28 := tagJoin part252to266 part266to280
theorem part238to280 : RegionTag forest book 11 flagR c1122 238 42 := tagJoin part238to252 part252to280
theorem part280to294 : RegionTag forest book 11 flagR c1122 280 14 := ⟨by decide +kernel⟩
theorem part294to308 : RegionTag forest book 11 flagR c1122 294 14 := ⟨by decide +kernel⟩
theorem part308to320 : RegionTag forest book 11 flagR c1122 308 12 := ⟨by decide +kernel⟩
theorem part294to320 : RegionTag forest book 11 flagR c1122 294 26 := tagJoin part294to308 part308to320
theorem part280to320 : RegionTag forest book 11 flagR c1122 280 40 := tagJoin part280to294 part294to320
theorem part238to320 : RegionTag forest book 11 flagR c1122 238 82 := tagJoin part238to280 part280to320
theorem part154to320 : RegionTag forest book 11 flagR c1122 154 166 := tagJoin part154to238 part238to320
theorem part0to320 : RegionTag forest book 11 flagR c1122 0 320 := tagJoin part0to154 part154to320

theorem complete : Complete forest book 11 paymentL paymentR flagL flagR c1122 :=
  tagFinish colsCount clean funds okforest part0to320

end EdenSix.Rk11220
#print axioms EdenSix.Rk11220.complete
