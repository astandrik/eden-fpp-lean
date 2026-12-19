import S6Tag
import S6Forestk06220
import S6Raw0622

namespace EdenSix.Rk06220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0622.length = 300 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest363 : LeftTag (leftPass book paymentL 6 flagL) branchforest363 := ⟨by decide +kernel⟩
theorem okbranchforest535 : LeftTag (leftPass book paymentL 6 flagL) branchforest535 := ⟨by decide +kernel⟩
theorem okbranchforest536 : LeftTag (leftPass book paymentL 6 flagL) branchforest536 := tagTree (k:=10940) okbranchforest363 okbranchforest535
theorem okbranchforest612 : LeftTag (leftPass book paymentL 6 flagL) branchforest612 := ⟨by decide +kernel⟩
theorem okbranchforest643 : LeftTag (leftPass book paymentL 6 flagL) branchforest643 := ⟨by decide +kernel⟩
theorem okbranchforest644 : LeftTag (leftPass book paymentL 6 flagL) branchforest644 := tagTree (k:=14036) okbranchforest612 okbranchforest643
theorem okbranchforest645 : LeftTag (leftPass book paymentL 6 flagL) branchforest645 := tagTree (k:=25416) okbranchforest536 okbranchforest644
theorem okforest : LeftTag (leftPass book paymentL 6 flagL) forest := tagShift (k:=77) okbranchforest645
theorem part0to14 : RegionTag forest book 6 flagR c0622 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 6 flagR c0622 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 6 flagR c0622 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 6 flagR c0622 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 6 flagR c0622 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 6 flagR c0622 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 6 flagR c0622 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 6 flagR c0622 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 6 flagR c0622 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 6 flagR c0622 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 6 flagR c0622 84 14 := ⟨by decide +kernel⟩
theorem part98to112 : RegionTag forest book 6 flagR c0622 98 14 := ⟨by decide +kernel⟩
theorem part84to112 : RegionTag forest book 6 flagR c0622 84 28 := tagJoin part84to98 part98to112
theorem part70to112 : RegionTag forest book 6 flagR c0622 70 42 := tagJoin part70to84 part84to112
theorem part112to126 : RegionTag forest book 6 flagR c0622 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 6 flagR c0622 126 14 := ⟨by decide +kernel⟩
theorem part140to154 : RegionTag forest book 6 flagR c0622 140 14 := ⟨by decide +kernel⟩
theorem part126to154 : RegionTag forest book 6 flagR c0622 126 28 := tagJoin part126to140 part140to154
theorem part112to154 : RegionTag forest book 6 flagR c0622 112 42 := tagJoin part112to126 part126to154
theorem part70to154 : RegionTag forest book 6 flagR c0622 70 84 := tagJoin part70to112 part112to154
theorem part0to154 : RegionTag forest book 6 flagR c0622 0 154 := tagJoin part0to70 part70to154
theorem part154to168 : RegionTag forest book 6 flagR c0622 154 14 := ⟨by decide +kernel⟩
theorem part168to182 : RegionTag forest book 6 flagR c0622 168 14 := ⟨by decide +kernel⟩
theorem part154to182 : RegionTag forest book 6 flagR c0622 154 28 := tagJoin part154to168 part168to182
theorem part182to196 : RegionTag forest book 6 flagR c0622 182 14 := ⟨by decide +kernel⟩
theorem part196to210 : RegionTag forest book 6 flagR c0622 196 14 := ⟨by decide +kernel⟩
theorem part210to224 : RegionTag forest book 6 flagR c0622 210 14 := ⟨by decide +kernel⟩
theorem part196to224 : RegionTag forest book 6 flagR c0622 196 28 := tagJoin part196to210 part210to224
theorem part182to224 : RegionTag forest book 6 flagR c0622 182 42 := tagJoin part182to196 part196to224
theorem part154to224 : RegionTag forest book 6 flagR c0622 154 70 := tagJoin part154to182 part182to224
theorem part224to238 : RegionTag forest book 6 flagR c0622 224 14 := ⟨by decide +kernel⟩
theorem part238to252 : RegionTag forest book 6 flagR c0622 238 14 := ⟨by decide +kernel⟩
theorem part252to266 : RegionTag forest book 6 flagR c0622 252 14 := ⟨by decide +kernel⟩
theorem part238to266 : RegionTag forest book 6 flagR c0622 238 28 := tagJoin part238to252 part252to266
theorem part224to266 : RegionTag forest book 6 flagR c0622 224 42 := tagJoin part224to238 part238to266
theorem part266to280 : RegionTag forest book 6 flagR c0622 266 14 := ⟨by decide +kernel⟩
theorem part280to294 : RegionTag forest book 6 flagR c0622 280 14 := ⟨by decide +kernel⟩
theorem part294to300 : RegionTag forest book 6 flagR c0622 294 6 := ⟨by decide +kernel⟩
theorem part280to300 : RegionTag forest book 6 flagR c0622 280 20 := tagJoin part280to294 part294to300
theorem part266to300 : RegionTag forest book 6 flagR c0622 266 34 := tagJoin part266to280 part280to300
theorem part224to300 : RegionTag forest book 6 flagR c0622 224 76 := tagJoin part224to266 part266to300
theorem part154to300 : RegionTag forest book 6 flagR c0622 154 146 := tagJoin part154to224 part224to300
theorem part0to300 : RegionTag forest book 6 flagR c0622 0 300 := tagJoin part0to154 part154to300

theorem complete : Complete forest book 6 paymentL paymentR flagL flagR c0622 :=
  tagFinish colsCount clean funds okforest part0to300

end EdenSix.Rk06220
#print axioms EdenSix.Rk06220.complete
