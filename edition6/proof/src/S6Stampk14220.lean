import S6Tag
import S6Forestk14220
import S6Raw1422

namespace EdenSix.Rk14220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c1422.length = 332 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest361 : LeftTag (leftPass book paymentL 14 flagL) branchforest361 := ⟨by decide +kernel⟩
theorem okbranchforest527 : LeftTag (leftPass book paymentL 14 flagL) branchforest527 := ⟨by decide +kernel⟩
theorem okbranchforest528 : LeftTag (leftPass book paymentL 14 flagL) branchforest528 := tagTree (k:=10940) okbranchforest361 okbranchforest527
theorem okbranchforest622 : LeftTag (leftPass book paymentL 14 flagL) branchforest622 := ⟨by decide +kernel⟩
theorem okbranchforest658 : LeftTag (leftPass book paymentL 14 flagL) branchforest658 := ⟨by decide +kernel⟩
theorem okbranchforest659 : LeftTag (leftPass book paymentL 14 flagL) branchforest659 := tagTree (k:=14036) okbranchforest622 okbranchforest658
theorem okbranchforest660 : LeftTag (leftPass book paymentL 14 flagL) branchforest660 := tagTree (k:=25416) okbranchforest528 okbranchforest659
theorem okforest : LeftTag (leftPass book paymentL 14 flagL) forest := tagShift (k:=77) okbranchforest660
theorem part0to14 : RegionTag forest book 14 flagR c1422 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 14 flagR c1422 14 14 := ⟨by decide +kernel⟩
theorem part28to42 : RegionTag forest book 14 flagR c1422 28 14 := ⟨by decide +kernel⟩
theorem part14to42 : RegionTag forest book 14 flagR c1422 14 28 := tagJoin part14to28 part28to42
theorem part0to42 : RegionTag forest book 14 flagR c1422 0 42 := tagJoin part0to14 part14to42
theorem part42to56 : RegionTag forest book 14 flagR c1422 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 14 flagR c1422 56 14 := ⟨by decide +kernel⟩
theorem part70to84 : RegionTag forest book 14 flagR c1422 70 14 := ⟨by decide +kernel⟩
theorem part56to84 : RegionTag forest book 14 flagR c1422 56 28 := tagJoin part56to70 part70to84
theorem part42to84 : RegionTag forest book 14 flagR c1422 42 42 := tagJoin part42to56 part56to84
theorem part0to84 : RegionTag forest book 14 flagR c1422 0 84 := tagJoin part0to42 part42to84
theorem part84to98 : RegionTag forest book 14 flagR c1422 84 14 := ⟨by decide +kernel⟩
theorem part98to112 : RegionTag forest book 14 flagR c1422 98 14 := ⟨by decide +kernel⟩
theorem part112to126 : RegionTag forest book 14 flagR c1422 112 14 := ⟨by decide +kernel⟩
theorem part98to126 : RegionTag forest book 14 flagR c1422 98 28 := tagJoin part98to112 part112to126
theorem part84to126 : RegionTag forest book 14 flagR c1422 84 42 := tagJoin part84to98 part98to126
theorem part126to140 : RegionTag forest book 14 flagR c1422 126 14 := ⟨by decide +kernel⟩
theorem part140to154 : RegionTag forest book 14 flagR c1422 140 14 := ⟨by decide +kernel⟩
theorem part154to168 : RegionTag forest book 14 flagR c1422 154 14 := ⟨by decide +kernel⟩
theorem part140to168 : RegionTag forest book 14 flagR c1422 140 28 := tagJoin part140to154 part154to168
theorem part126to168 : RegionTag forest book 14 flagR c1422 126 42 := tagJoin part126to140 part140to168
theorem part84to168 : RegionTag forest book 14 flagR c1422 84 84 := tagJoin part84to126 part126to168
theorem part0to168 : RegionTag forest book 14 flagR c1422 0 168 := tagJoin part0to84 part84to168
theorem part168to182 : RegionTag forest book 14 flagR c1422 168 14 := ⟨by decide +kernel⟩
theorem part182to196 : RegionTag forest book 14 flagR c1422 182 14 := ⟨by decide +kernel⟩
theorem part196to210 : RegionTag forest book 14 flagR c1422 196 14 := ⟨by decide +kernel⟩
theorem part182to210 : RegionTag forest book 14 flagR c1422 182 28 := tagJoin part182to196 part196to210
theorem part168to210 : RegionTag forest book 14 flagR c1422 168 42 := tagJoin part168to182 part182to210
theorem part210to224 : RegionTag forest book 14 flagR c1422 210 14 := ⟨by decide +kernel⟩
theorem part224to238 : RegionTag forest book 14 flagR c1422 224 14 := ⟨by decide +kernel⟩
theorem part238to252 : RegionTag forest book 14 flagR c1422 238 14 := ⟨by decide +kernel⟩
theorem part224to252 : RegionTag forest book 14 flagR c1422 224 28 := tagJoin part224to238 part238to252
theorem part210to252 : RegionTag forest book 14 flagR c1422 210 42 := tagJoin part210to224 part224to252
theorem part168to252 : RegionTag forest book 14 flagR c1422 168 84 := tagJoin part168to210 part210to252
theorem part252to266 : RegionTag forest book 14 flagR c1422 252 14 := ⟨by decide +kernel⟩
theorem part266to280 : RegionTag forest book 14 flagR c1422 266 14 := ⟨by decide +kernel⟩
theorem part280to294 : RegionTag forest book 14 flagR c1422 280 14 := ⟨by decide +kernel⟩
theorem part266to294 : RegionTag forest book 14 flagR c1422 266 28 := tagJoin part266to280 part280to294
theorem part252to294 : RegionTag forest book 14 flagR c1422 252 42 := tagJoin part252to266 part266to294
theorem part294to308 : RegionTag forest book 14 flagR c1422 294 14 := ⟨by decide +kernel⟩
theorem part308to322 : RegionTag forest book 14 flagR c1422 308 14 := ⟨by decide +kernel⟩
theorem part322to332 : RegionTag forest book 14 flagR c1422 322 10 := ⟨by decide +kernel⟩
theorem part308to332 : RegionTag forest book 14 flagR c1422 308 24 := tagJoin part308to322 part322to332
theorem part294to332 : RegionTag forest book 14 flagR c1422 294 38 := tagJoin part294to308 part308to332
theorem part252to332 : RegionTag forest book 14 flagR c1422 252 80 := tagJoin part252to294 part294to332
theorem part168to332 : RegionTag forest book 14 flagR c1422 168 164 := tagJoin part168to252 part252to332
theorem part0to332 : RegionTag forest book 14 flagR c1422 0 332 := tagJoin part0to168 part168to332

theorem complete : Complete forest book 14 paymentL paymentR flagL flagR c1422 :=
  tagFinish colsCount clean funds okforest part0to332

end EdenSix.Rk14220
#print axioms EdenSix.Rk14220.complete
