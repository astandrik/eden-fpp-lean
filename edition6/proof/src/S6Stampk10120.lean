import S6Tag
import S6Forestk10120
import S6Raw1012

namespace EdenSix.Rk10120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c1012.length = 316 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest361 : LeftTag (leftPass book paymentL 10 flagL) branchforest361 := ⟨by decide +kernel⟩
theorem okbranchforest527 : LeftTag (leftPass book paymentL 10 flagL) branchforest527 := ⟨by decide +kernel⟩
theorem okbranchforest528 : LeftTag (leftPass book paymentL 10 flagL) branchforest528 := tagTree (k:=10940) okbranchforest361 okbranchforest527
theorem okbranchforest622 : LeftTag (leftPass book paymentL 10 flagL) branchforest622 := ⟨by decide +kernel⟩
theorem okbranchforest658 : LeftTag (leftPass book paymentL 10 flagL) branchforest658 := ⟨by decide +kernel⟩
theorem okbranchforest659 : LeftTag (leftPass book paymentL 10 flagL) branchforest659 := tagTree (k:=14036) okbranchforest622 okbranchforest658
theorem okbranchforest660 : LeftTag (leftPass book paymentL 10 flagL) branchforest660 := tagTree (k:=25416) okbranchforest528 okbranchforest659
theorem okforest : LeftTag (leftPass book paymentL 10 flagL) forest := tagShift (k:=77) okbranchforest660
theorem part0to14 : RegionTag forest book 10 flagR c1012 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 10 flagR c1012 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 10 flagR c1012 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 10 flagR c1012 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 10 flagR c1012 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 10 flagR c1012 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 10 flagR c1012 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 10 flagR c1012 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 10 flagR c1012 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 10 flagR c1012 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 10 flagR c1012 84 14 := ⟨by decide +kernel⟩
theorem part98to112 : RegionTag forest book 10 flagR c1012 98 14 := ⟨by decide +kernel⟩
theorem part84to112 : RegionTag forest book 10 flagR c1012 84 28 := tagJoin part84to98 part98to112
theorem part70to112 : RegionTag forest book 10 flagR c1012 70 42 := tagJoin part70to84 part84to112
theorem part112to126 : RegionTag forest book 10 flagR c1012 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 10 flagR c1012 126 14 := ⟨by decide +kernel⟩
theorem part140to154 : RegionTag forest book 10 flagR c1012 140 14 := ⟨by decide +kernel⟩
theorem part126to154 : RegionTag forest book 10 flagR c1012 126 28 := tagJoin part126to140 part140to154
theorem part112to154 : RegionTag forest book 10 flagR c1012 112 42 := tagJoin part112to126 part126to154
theorem part70to154 : RegionTag forest book 10 flagR c1012 70 84 := tagJoin part70to112 part112to154
theorem part0to154 : RegionTag forest book 10 flagR c1012 0 154 := tagJoin part0to70 part70to154
theorem part154to168 : RegionTag forest book 10 flagR c1012 154 14 := ⟨by decide +kernel⟩
theorem part168to182 : RegionTag forest book 10 flagR c1012 168 14 := ⟨by decide +kernel⟩
theorem part182to196 : RegionTag forest book 10 flagR c1012 182 14 := ⟨by decide +kernel⟩
theorem part168to196 : RegionTag forest book 10 flagR c1012 168 28 := tagJoin part168to182 part182to196
theorem part154to196 : RegionTag forest book 10 flagR c1012 154 42 := tagJoin part154to168 part168to196
theorem part196to210 : RegionTag forest book 10 flagR c1012 196 14 := ⟨by decide +kernel⟩
theorem part210to224 : RegionTag forest book 10 flagR c1012 210 14 := ⟨by decide +kernel⟩
theorem part224to238 : RegionTag forest book 10 flagR c1012 224 14 := ⟨by decide +kernel⟩
theorem part210to238 : RegionTag forest book 10 flagR c1012 210 28 := tagJoin part210to224 part224to238
theorem part196to238 : RegionTag forest book 10 flagR c1012 196 42 := tagJoin part196to210 part210to238
theorem part154to238 : RegionTag forest book 10 flagR c1012 154 84 := tagJoin part154to196 part196to238
theorem part238to252 : RegionTag forest book 10 flagR c1012 238 14 := ⟨by decide +kernel⟩
theorem part252to266 : RegionTag forest book 10 flagR c1012 252 14 := ⟨by decide +kernel⟩
theorem part266to280 : RegionTag forest book 10 flagR c1012 266 14 := ⟨by decide +kernel⟩
theorem part252to280 : RegionTag forest book 10 flagR c1012 252 28 := tagJoin part252to266 part266to280
theorem part238to280 : RegionTag forest book 10 flagR c1012 238 42 := tagJoin part238to252 part252to280
theorem part280to294 : RegionTag forest book 10 flagR c1012 280 14 := ⟨by decide +kernel⟩
theorem part294to308 : RegionTag forest book 10 flagR c1012 294 14 := ⟨by decide +kernel⟩
theorem part308to316 : RegionTag forest book 10 flagR c1012 308 8 := ⟨by decide +kernel⟩
theorem part294to316 : RegionTag forest book 10 flagR c1012 294 22 := tagJoin part294to308 part308to316
theorem part280to316 : RegionTag forest book 10 flagR c1012 280 36 := tagJoin part280to294 part294to316
theorem part238to316 : RegionTag forest book 10 flagR c1012 238 78 := tagJoin part238to280 part280to316
theorem part154to316 : RegionTag forest book 10 flagR c1012 154 162 := tagJoin part154to238 part238to316
theorem part0to316 : RegionTag forest book 10 flagR c1012 0 316 := tagJoin part0to154 part154to316

theorem complete : Complete forest book 10 paymentL paymentR flagL flagR c1012 :=
  tagFinish colsCount clean funds okforest part0to316

end EdenSix.Rk10120
#print axioms EdenSix.Rk10120.complete
