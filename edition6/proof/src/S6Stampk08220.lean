import S6Tag
import S6Forestk08220
import S6Raw0822

namespace EdenSix.Rk08220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0822.length = 308 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest361 : LeftTag (leftPass book paymentL 8 flagL) branchforest361 := ⟨by decide +kernel⟩
theorem okbranchforest527 : LeftTag (leftPass book paymentL 8 flagL) branchforest527 := ⟨by decide +kernel⟩
theorem okbranchforest528 : LeftTag (leftPass book paymentL 8 flagL) branchforest528 := tagTree (k:=10940) okbranchforest361 okbranchforest527
theorem okbranchforest622 : LeftTag (leftPass book paymentL 8 flagL) branchforest622 := ⟨by decide +kernel⟩
theorem okbranchforest658 : LeftTag (leftPass book paymentL 8 flagL) branchforest658 := ⟨by decide +kernel⟩
theorem okbranchforest659 : LeftTag (leftPass book paymentL 8 flagL) branchforest659 := tagTree (k:=14036) okbranchforest622 okbranchforest658
theorem okbranchforest660 : LeftTag (leftPass book paymentL 8 flagL) branchforest660 := tagTree (k:=25416) okbranchforest528 okbranchforest659
theorem okforest : LeftTag (leftPass book paymentL 8 flagL) forest := tagShift (k:=77) okbranchforest660
theorem part0to14 : RegionTag forest book 8 flagR c0822 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 8 flagR c0822 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 8 flagR c0822 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 8 flagR c0822 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 8 flagR c0822 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 8 flagR c0822 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 8 flagR c0822 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 8 flagR c0822 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 8 flagR c0822 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 8 flagR c0822 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 8 flagR c0822 84 14 := ⟨by decide +kernel⟩
theorem part98to112 : RegionTag forest book 8 flagR c0822 98 14 := ⟨by decide +kernel⟩
theorem part84to112 : RegionTag forest book 8 flagR c0822 84 28 := tagJoin part84to98 part98to112
theorem part70to112 : RegionTag forest book 8 flagR c0822 70 42 := tagJoin part70to84 part84to112
theorem part112to126 : RegionTag forest book 8 flagR c0822 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 8 flagR c0822 126 14 := ⟨by decide +kernel⟩
theorem part140to154 : RegionTag forest book 8 flagR c0822 140 14 := ⟨by decide +kernel⟩
theorem part126to154 : RegionTag forest book 8 flagR c0822 126 28 := tagJoin part126to140 part140to154
theorem part112to154 : RegionTag forest book 8 flagR c0822 112 42 := tagJoin part112to126 part126to154
theorem part70to154 : RegionTag forest book 8 flagR c0822 70 84 := tagJoin part70to112 part112to154
theorem part0to154 : RegionTag forest book 8 flagR c0822 0 154 := tagJoin part0to70 part70to154
theorem part154to168 : RegionTag forest book 8 flagR c0822 154 14 := ⟨by decide +kernel⟩
theorem part168to182 : RegionTag forest book 8 flagR c0822 168 14 := ⟨by decide +kernel⟩
theorem part154to182 : RegionTag forest book 8 flagR c0822 154 28 := tagJoin part154to168 part168to182
theorem part182to196 : RegionTag forest book 8 flagR c0822 182 14 := ⟨by decide +kernel⟩
theorem part196to210 : RegionTag forest book 8 flagR c0822 196 14 := ⟨by decide +kernel⟩
theorem part210to224 : RegionTag forest book 8 flagR c0822 210 14 := ⟨by decide +kernel⟩
theorem part196to224 : RegionTag forest book 8 flagR c0822 196 28 := tagJoin part196to210 part210to224
theorem part182to224 : RegionTag forest book 8 flagR c0822 182 42 := tagJoin part182to196 part196to224
theorem part154to224 : RegionTag forest book 8 flagR c0822 154 70 := tagJoin part154to182 part182to224
theorem part224to238 : RegionTag forest book 8 flagR c0822 224 14 := ⟨by decide +kernel⟩
theorem part238to252 : RegionTag forest book 8 flagR c0822 238 14 := ⟨by decide +kernel⟩
theorem part252to266 : RegionTag forest book 8 flagR c0822 252 14 := ⟨by decide +kernel⟩
theorem part238to266 : RegionTag forest book 8 flagR c0822 238 28 := tagJoin part238to252 part252to266
theorem part224to266 : RegionTag forest book 8 flagR c0822 224 42 := tagJoin part224to238 part238to266
theorem part266to280 : RegionTag forest book 8 flagR c0822 266 14 := ⟨by decide +kernel⟩
theorem part280to294 : RegionTag forest book 8 flagR c0822 280 14 := ⟨by decide +kernel⟩
theorem part294to308 : RegionTag forest book 8 flagR c0822 294 14 := ⟨by decide +kernel⟩
theorem part280to308 : RegionTag forest book 8 flagR c0822 280 28 := tagJoin part280to294 part294to308
theorem part266to308 : RegionTag forest book 8 flagR c0822 266 42 := tagJoin part266to280 part280to308
theorem part224to308 : RegionTag forest book 8 flagR c0822 224 84 := tagJoin part224to266 part266to308
theorem part154to308 : RegionTag forest book 8 flagR c0822 154 154 := tagJoin part154to224 part224to308
theorem part0to308 : RegionTag forest book 8 flagR c0822 0 308 := tagJoin part0to154 part154to308

theorem complete : Complete forest book 8 paymentL paymentR flagL flagR c0822 :=
  tagFinish colsCount clean funds okforest part0to308

end EdenSix.Rk08220
#print axioms EdenSix.Rk08220.complete
