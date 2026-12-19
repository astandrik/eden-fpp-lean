import S6Tag
import S6Forestk06120
import S6Raw0612

namespace EdenSix.Rk06120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0612.length = 300 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest361 : LeftTag (leftPass book paymentL 6 flagL) branchforest361 := ⟨by decide +kernel⟩
theorem okbranchforest533 : LeftTag (leftPass book paymentL 6 flagL) branchforest533 := ⟨by decide +kernel⟩
theorem okbranchforest534 : LeftTag (leftPass book paymentL 6 flagL) branchforest534 := tagTree (k:=10940) okbranchforest361 okbranchforest533
theorem okbranchforest611 : LeftTag (leftPass book paymentL 6 flagL) branchforest611 := ⟨by decide +kernel⟩
theorem okbranchforest642 : LeftTag (leftPass book paymentL 6 flagL) branchforest642 := ⟨by decide +kernel⟩
theorem okbranchforest643 : LeftTag (leftPass book paymentL 6 flagL) branchforest643 := tagTree (k:=14036) okbranchforest611 okbranchforest642
theorem okbranchforest644 : LeftTag (leftPass book paymentL 6 flagL) branchforest644 := tagTree (k:=25416) okbranchforest534 okbranchforest643
theorem okforest : LeftTag (leftPass book paymentL 6 flagL) forest := tagShift (k:=77) okbranchforest644
theorem part0to14 : RegionTag forest book 6 flagR c0612 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 6 flagR c0612 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 6 flagR c0612 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 6 flagR c0612 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 6 flagR c0612 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 6 flagR c0612 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 6 flagR c0612 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 6 flagR c0612 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 6 flagR c0612 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 6 flagR c0612 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 6 flagR c0612 84 14 := ⟨by decide +kernel⟩
theorem part98to112 : RegionTag forest book 6 flagR c0612 98 14 := ⟨by decide +kernel⟩
theorem part84to112 : RegionTag forest book 6 flagR c0612 84 28 := tagJoin part84to98 part98to112
theorem part70to112 : RegionTag forest book 6 flagR c0612 70 42 := tagJoin part70to84 part84to112
theorem part112to126 : RegionTag forest book 6 flagR c0612 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 6 flagR c0612 126 14 := ⟨by decide +kernel⟩
theorem part140to154 : RegionTag forest book 6 flagR c0612 140 14 := ⟨by decide +kernel⟩
theorem part126to154 : RegionTag forest book 6 flagR c0612 126 28 := tagJoin part126to140 part140to154
theorem part112to154 : RegionTag forest book 6 flagR c0612 112 42 := tagJoin part112to126 part126to154
theorem part70to154 : RegionTag forest book 6 flagR c0612 70 84 := tagJoin part70to112 part112to154
theorem part0to154 : RegionTag forest book 6 flagR c0612 0 154 := tagJoin part0to70 part70to154
theorem part154to168 : RegionTag forest book 6 flagR c0612 154 14 := ⟨by decide +kernel⟩
theorem part168to182 : RegionTag forest book 6 flagR c0612 168 14 := ⟨by decide +kernel⟩
theorem part154to182 : RegionTag forest book 6 flagR c0612 154 28 := tagJoin part154to168 part168to182
theorem part182to196 : RegionTag forest book 6 flagR c0612 182 14 := ⟨by decide +kernel⟩
theorem part196to210 : RegionTag forest book 6 flagR c0612 196 14 := ⟨by decide +kernel⟩
theorem part210to224 : RegionTag forest book 6 flagR c0612 210 14 := ⟨by decide +kernel⟩
theorem part196to224 : RegionTag forest book 6 flagR c0612 196 28 := tagJoin part196to210 part210to224
theorem part182to224 : RegionTag forest book 6 flagR c0612 182 42 := tagJoin part182to196 part196to224
theorem part154to224 : RegionTag forest book 6 flagR c0612 154 70 := tagJoin part154to182 part182to224
theorem part224to238 : RegionTag forest book 6 flagR c0612 224 14 := ⟨by decide +kernel⟩
theorem part238to252 : RegionTag forest book 6 flagR c0612 238 14 := ⟨by decide +kernel⟩
theorem part252to266 : RegionTag forest book 6 flagR c0612 252 14 := ⟨by decide +kernel⟩
theorem part238to266 : RegionTag forest book 6 flagR c0612 238 28 := tagJoin part238to252 part252to266
theorem part224to266 : RegionTag forest book 6 flagR c0612 224 42 := tagJoin part224to238 part238to266
theorem part266to280 : RegionTag forest book 6 flagR c0612 266 14 := ⟨by decide +kernel⟩
theorem part280to294 : RegionTag forest book 6 flagR c0612 280 14 := ⟨by decide +kernel⟩
theorem part294to300 : RegionTag forest book 6 flagR c0612 294 6 := ⟨by decide +kernel⟩
theorem part280to300 : RegionTag forest book 6 flagR c0612 280 20 := tagJoin part280to294 part294to300
theorem part266to300 : RegionTag forest book 6 flagR c0612 266 34 := tagJoin part266to280 part280to300
theorem part224to300 : RegionTag forest book 6 flagR c0612 224 76 := tagJoin part224to266 part266to300
theorem part154to300 : RegionTag forest book 6 flagR c0612 154 146 := tagJoin part154to224 part224to300
theorem part0to300 : RegionTag forest book 6 flagR c0612 0 300 := tagJoin part0to154 part154to300

theorem complete : Complete forest book 6 paymentL paymentR flagL flagR c0612 :=
  tagFinish colsCount clean funds okforest part0to300

end EdenSix.Rk06120
#print axioms EdenSix.Rk06120.complete
