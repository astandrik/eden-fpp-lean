import S6Tag
import S6Forestk05120
import S6Raw0512

namespace EdenSix.Rk05120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0512.length = 296 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest361 : LeftTag (leftPass book paymentL 5 flagL) branchforest361 := ⟨by decide +kernel⟩
theorem okbranchforest512 : LeftTag (leftPass book paymentL 5 flagL) branchforest512 := ⟨by decide +kernel⟩
theorem okbranchforest513 : LeftTag (leftPass book paymentL 5 flagL) branchforest513 := tagTree (k:=10789) okbranchforest361 okbranchforest512
theorem okbranchforest610 : LeftTag (leftPass book paymentL 5 flagL) branchforest610 := ⟨by decide +kernel⟩
theorem okbranchforest639 : LeftTag (leftPass book paymentL 5 flagL) branchforest639 := ⟨by decide +kernel⟩
theorem okbranchforest640 : LeftTag (leftPass book paymentL 5 flagL) branchforest640 := tagTree (k:=14176) okbranchforest610 okbranchforest639
theorem okbranchforest641 : LeftTag (leftPass book paymentL 5 flagL) branchforest641 := tagTree (k:=25272) okbranchforest513 okbranchforest640
theorem okforest : LeftTag (leftPass book paymentL 5 flagL) forest := tagShift (k:=77) okbranchforest641
theorem part0to14 : RegionTag forest book 5 flagR c0512 0 14 := ⟨by decide +kernel⟩
theorem part14to28 : RegionTag forest book 5 flagR c0512 14 14 := ⟨by decide +kernel⟩
theorem part0to28 : RegionTag forest book 5 flagR c0512 0 28 := tagJoin part0to14 part14to28
theorem part28to42 : RegionTag forest book 5 flagR c0512 28 14 := ⟨by decide +kernel⟩
theorem part42to56 : RegionTag forest book 5 flagR c0512 42 14 := ⟨by decide +kernel⟩
theorem part56to70 : RegionTag forest book 5 flagR c0512 56 14 := ⟨by decide +kernel⟩
theorem part42to70 : RegionTag forest book 5 flagR c0512 42 28 := tagJoin part42to56 part56to70
theorem part28to70 : RegionTag forest book 5 flagR c0512 28 42 := tagJoin part28to42 part42to70
theorem part0to70 : RegionTag forest book 5 flagR c0512 0 70 := tagJoin part0to28 part28to70
theorem part70to84 : RegionTag forest book 5 flagR c0512 70 14 := ⟨by decide +kernel⟩
theorem part84to98 : RegionTag forest book 5 flagR c0512 84 14 := ⟨by decide +kernel⟩
theorem part98to112 : RegionTag forest book 5 flagR c0512 98 14 := ⟨by decide +kernel⟩
theorem part84to112 : RegionTag forest book 5 flagR c0512 84 28 := tagJoin part84to98 part98to112
theorem part70to112 : RegionTag forest book 5 flagR c0512 70 42 := tagJoin part70to84 part84to112
theorem part112to126 : RegionTag forest book 5 flagR c0512 112 14 := ⟨by decide +kernel⟩
theorem part126to140 : RegionTag forest book 5 flagR c0512 126 14 := ⟨by decide +kernel⟩
theorem part140to154 : RegionTag forest book 5 flagR c0512 140 14 := ⟨by decide +kernel⟩
theorem part126to154 : RegionTag forest book 5 flagR c0512 126 28 := tagJoin part126to140 part140to154
theorem part112to154 : RegionTag forest book 5 flagR c0512 112 42 := tagJoin part112to126 part126to154
theorem part70to154 : RegionTag forest book 5 flagR c0512 70 84 := tagJoin part70to112 part112to154
theorem part0to154 : RegionTag forest book 5 flagR c0512 0 154 := tagJoin part0to70 part70to154
theorem part154to168 : RegionTag forest book 5 flagR c0512 154 14 := ⟨by decide +kernel⟩
theorem part168to182 : RegionTag forest book 5 flagR c0512 168 14 := ⟨by decide +kernel⟩
theorem part154to182 : RegionTag forest book 5 flagR c0512 154 28 := tagJoin part154to168 part168to182
theorem part182to196 : RegionTag forest book 5 flagR c0512 182 14 := ⟨by decide +kernel⟩
theorem part196to210 : RegionTag forest book 5 flagR c0512 196 14 := ⟨by decide +kernel⟩
theorem part210to224 : RegionTag forest book 5 flagR c0512 210 14 := ⟨by decide +kernel⟩
theorem part196to224 : RegionTag forest book 5 flagR c0512 196 28 := tagJoin part196to210 part210to224
theorem part182to224 : RegionTag forest book 5 flagR c0512 182 42 := tagJoin part182to196 part196to224
theorem part154to224 : RegionTag forest book 5 flagR c0512 154 70 := tagJoin part154to182 part182to224
theorem part224to238 : RegionTag forest book 5 flagR c0512 224 14 := ⟨by decide +kernel⟩
theorem part238to252 : RegionTag forest book 5 flagR c0512 238 14 := ⟨by decide +kernel⟩
theorem part252to266 : RegionTag forest book 5 flagR c0512 252 14 := ⟨by decide +kernel⟩
theorem part238to266 : RegionTag forest book 5 flagR c0512 238 28 := tagJoin part238to252 part252to266
theorem part224to266 : RegionTag forest book 5 flagR c0512 224 42 := tagJoin part224to238 part238to266
theorem part266to280 : RegionTag forest book 5 flagR c0512 266 14 := ⟨by decide +kernel⟩
theorem part280to294 : RegionTag forest book 5 flagR c0512 280 14 := ⟨by decide +kernel⟩
theorem part294to296 : RegionTag forest book 5 flagR c0512 294 2 := ⟨by decide +kernel⟩
theorem part280to296 : RegionTag forest book 5 flagR c0512 280 16 := tagJoin part280to294 part294to296
theorem part266to296 : RegionTag forest book 5 flagR c0512 266 30 := tagJoin part266to280 part280to296
theorem part224to296 : RegionTag forest book 5 flagR c0512 224 72 := tagJoin part224to266 part266to296
theorem part154to296 : RegionTag forest book 5 flagR c0512 154 142 := tagJoin part154to224 part224to296
theorem part0to296 : RegionTag forest book 5 flagR c0512 0 296 := tagJoin part0to154 part154to296

theorem complete : Complete forest book 5 paymentL paymentR flagL flagR c0512 :=
  tagFinish colsCount clean funds okforest part0to296

end EdenSix.Rk05120
#print axioms EdenSix.Rk05120.complete
