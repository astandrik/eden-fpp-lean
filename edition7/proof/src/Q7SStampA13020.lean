import Q7STag
import Q7SForest13020
import Q7SRaw1302

namespace EdenSeven.R13020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

theorem colsCount : c1302.length = 328 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel

private theorem leafOk {p : Cut → Bool} {r : Cut} {n w : Nat} (v : p r = true) :
    LeftTag p (.piece n w r) := ⟨v⟩

private theorem firstBool {x y : Bool} : (x && y) = true → x = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.1
private theorem sndBool {x y : Bool} : (x && y) = true → y = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.2
private theorem train0 : ((leftPass book paymentL 13 flagL) item0 && ((leftPass book paymentL 13 flagL) item1 && ((leftPass book paymentL 13 flagL) item2 && ((leftPass book paymentL 13 flagL) item3 && ((leftPass book paymentL 13 flagL) item4 && ((leftPass book paymentL 13 flagL) item5 && ((leftPass book paymentL 13 flagL) item6 && ((leftPass book paymentL 13 flagL) item7 && ((leftPass book paymentL 13 flagL) item8 && ((leftPass book paymentL 13 flagL) item9)))))))))) = true := by decide +kernel
private theorem itemOk0 : (leftPass book paymentL 13 flagL) item0 = true := firstBool train0
private theorem itemOk1 : (leftPass book paymentL 13 flagL) item1 = true := firstBool (sndBool train0)
private theorem itemOk2 : (leftPass book paymentL 13 flagL) item2 = true := firstBool (sndBool (sndBool train0))
private theorem itemOk3 : (leftPass book paymentL 13 flagL) item3 = true := firstBool (sndBool (sndBool (sndBool train0)))
private theorem itemOk4 : (leftPass book paymentL 13 flagL) item4 = true := firstBool (sndBool (sndBool (sndBool (sndBool train0))))
private theorem itemOk5 : (leftPass book paymentL 13 flagL) item5 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))
private theorem itemOk6 : (leftPass book paymentL 13 flagL) item6 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))
private theorem itemOk7 : (leftPass book paymentL 13 flagL) item7 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))
private theorem itemOk8 : (leftPass book paymentL 13 flagL) item8 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))))
private theorem itemOk9 : (leftPass book paymentL 13 flagL) item9 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))))
private theorem train10 : ((leftPass book paymentL 13 flagL) item10 && ((leftPass book paymentL 13 flagL) item11 && ((leftPass book paymentL 13 flagL) item12 && ((leftPass book paymentL 13 flagL) item13 && ((leftPass book paymentL 13 flagL) item14 && ((leftPass book paymentL 13 flagL) item15 && ((leftPass book paymentL 13 flagL) item16 && ((leftPass book paymentL 13 flagL) item17 && ((leftPass book paymentL 13 flagL) item18 && ((leftPass book paymentL 13 flagL) item19)))))))))) = true := by decide +kernel
private theorem itemOk10 : (leftPass book paymentL 13 flagL) item10 = true := firstBool train10
private theorem itemOk11 : (leftPass book paymentL 13 flagL) item11 = true := firstBool (sndBool train10)
private theorem itemOk12 : (leftPass book paymentL 13 flagL) item12 = true := firstBool (sndBool (sndBool train10))
private theorem itemOk13 : (leftPass book paymentL 13 flagL) item13 = true := firstBool (sndBool (sndBool (sndBool train10)))
private theorem itemOk14 : (leftPass book paymentL 13 flagL) item14 = true := firstBool (sndBool (sndBool (sndBool (sndBool train10))))
private theorem itemOk15 : (leftPass book paymentL 13 flagL) item15 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))
private theorem itemOk16 : (leftPass book paymentL 13 flagL) item16 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))
private theorem itemOk17 : (leftPass book paymentL 13 flagL) item17 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))
private theorem itemOk18 : (leftPass book paymentL 13 flagL) item18 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))))
private theorem itemOk19 : (leftPass book paymentL 13 flagL) item19 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))))
private theorem train20 : ((leftPass book paymentL 13 flagL) item20 && ((leftPass book paymentL 13 flagL) item21 && ((leftPass book paymentL 13 flagL) item22 && ((leftPass book paymentL 13 flagL) item23 && ((leftPass book paymentL 13 flagL) item24 && ((leftPass book paymentL 13 flagL) item25 && ((leftPass book paymentL 13 flagL) item26 && ((leftPass book paymentL 13 flagL) item27 && ((leftPass book paymentL 13 flagL) item28 && ((leftPass book paymentL 13 flagL) item29)))))))))) = true := by decide +kernel
private theorem itemOk20 : (leftPass book paymentL 13 flagL) item20 = true := firstBool train20
private theorem itemOk21 : (leftPass book paymentL 13 flagL) item21 = true := firstBool (sndBool train20)
private theorem itemOk22 : (leftPass book paymentL 13 flagL) item22 = true := firstBool (sndBool (sndBool train20))
private theorem itemOk23 : (leftPass book paymentL 13 flagL) item23 = true := firstBool (sndBool (sndBool (sndBool train20)))
private theorem itemOk24 : (leftPass book paymentL 13 flagL) item24 = true := firstBool (sndBool (sndBool (sndBool (sndBool train20))))
private theorem itemOk25 : (leftPass book paymentL 13 flagL) item25 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))
private theorem itemOk26 : (leftPass book paymentL 13 flagL) item26 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))
private theorem itemOk27 : (leftPass book paymentL 13 flagL) item27 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))
private theorem itemOk28 : (leftPass book paymentL 13 flagL) item28 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))))
private theorem itemOk29 : (leftPass book paymentL 13 flagL) item29 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))))
private theorem train30 : ((leftPass book paymentL 13 flagL) item30 && ((leftPass book paymentL 13 flagL) item31 && ((leftPass book paymentL 13 flagL) item32 && ((leftPass book paymentL 13 flagL) item33 && ((leftPass book paymentL 13 flagL) item34 && ((leftPass book paymentL 13 flagL) item35 && ((leftPass book paymentL 13 flagL) item36 && ((leftPass book paymentL 13 flagL) item37 && ((leftPass book paymentL 13 flagL) item38 && ((leftPass book paymentL 13 flagL) item39)))))))))) = true := by decide +kernel
private theorem itemOk30 : (leftPass book paymentL 13 flagL) item30 = true := firstBool train30
private theorem itemOk31 : (leftPass book paymentL 13 flagL) item31 = true := firstBool (sndBool train30)
private theorem itemOk32 : (leftPass book paymentL 13 flagL) item32 = true := firstBool (sndBool (sndBool train30))
private theorem itemOk33 : (leftPass book paymentL 13 flagL) item33 = true := firstBool (sndBool (sndBool (sndBool train30)))
private theorem itemOk34 : (leftPass book paymentL 13 flagL) item34 = true := firstBool (sndBool (sndBool (sndBool (sndBool train30))))
private theorem itemOk35 : (leftPass book paymentL 13 flagL) item35 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))
private theorem itemOk36 : (leftPass book paymentL 13 flagL) item36 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))
private theorem itemOk37 : (leftPass book paymentL 13 flagL) item37 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))
private theorem itemOk38 : (leftPass book paymentL 13 flagL) item38 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))))
private theorem itemOk39 : (leftPass book paymentL 13 flagL) item39 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))))
private theorem train40 : ((leftPass book paymentL 13 flagL) item40 && ((leftPass book paymentL 13 flagL) item41 && ((leftPass book paymentL 13 flagL) item42 && ((leftPass book paymentL 13 flagL) item43 && ((leftPass book paymentL 13 flagL) item44 && ((leftPass book paymentL 13 flagL) item45 && ((leftPass book paymentL 13 flagL) item46 && ((leftPass book paymentL 13 flagL) item47 && ((leftPass book paymentL 13 flagL) item48 && ((leftPass book paymentL 13 flagL) item49)))))))))) = true := by decide +kernel
private theorem itemOk40 : (leftPass book paymentL 13 flagL) item40 = true := firstBool train40
private theorem itemOk41 : (leftPass book paymentL 13 flagL) item41 = true := firstBool (sndBool train40)
private theorem itemOk42 : (leftPass book paymentL 13 flagL) item42 = true := firstBool (sndBool (sndBool train40))
private theorem itemOk43 : (leftPass book paymentL 13 flagL) item43 = true := firstBool (sndBool (sndBool (sndBool train40)))
private theorem itemOk44 : (leftPass book paymentL 13 flagL) item44 = true := firstBool (sndBool (sndBool (sndBool (sndBool train40))))
private theorem itemOk45 : (leftPass book paymentL 13 flagL) item45 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))
private theorem itemOk46 : (leftPass book paymentL 13 flagL) item46 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))
private theorem itemOk47 : (leftPass book paymentL 13 flagL) item47 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))
private theorem itemOk48 : (leftPass book paymentL 13 flagL) item48 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))))
private theorem itemOk49 : (leftPass book paymentL 13 flagL) item49 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))))
private theorem train50 : ((leftPass book paymentL 13 flagL) item50 && ((leftPass book paymentL 13 flagL) item51 && ((leftPass book paymentL 13 flagL) item52 && ((leftPass book paymentL 13 flagL) item53 && ((leftPass book paymentL 13 flagL) item54 && ((leftPass book paymentL 13 flagL) item55 && ((leftPass book paymentL 13 flagL) item56 && ((leftPass book paymentL 13 flagL) item57 && ((leftPass book paymentL 13 flagL) item58 && ((leftPass book paymentL 13 flagL) item59)))))))))) = true := by decide +kernel
private theorem itemOk50 : (leftPass book paymentL 13 flagL) item50 = true := firstBool train50
private theorem itemOk51 : (leftPass book paymentL 13 flagL) item51 = true := firstBool (sndBool train50)
private theorem itemOk52 : (leftPass book paymentL 13 flagL) item52 = true := firstBool (sndBool (sndBool train50))
private theorem itemOk53 : (leftPass book paymentL 13 flagL) item53 = true := firstBool (sndBool (sndBool (sndBool train50)))
private theorem itemOk54 : (leftPass book paymentL 13 flagL) item54 = true := firstBool (sndBool (sndBool (sndBool (sndBool train50))))
private theorem itemOk55 : (leftPass book paymentL 13 flagL) item55 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))
private theorem itemOk56 : (leftPass book paymentL 13 flagL) item56 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))
private theorem itemOk57 : (leftPass book paymentL 13 flagL) item57 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))
private theorem itemOk58 : (leftPass book paymentL 13 flagL) item58 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))))
private theorem itemOk59 : (leftPass book paymentL 13 flagL) item59 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))))
private theorem train60 : ((leftPass book paymentL 13 flagL) item60 && ((leftPass book paymentL 13 flagL) item61 && ((leftPass book paymentL 13 flagL) item62 && ((leftPass book paymentL 13 flagL) item63 && ((leftPass book paymentL 13 flagL) item64 && ((leftPass book paymentL 13 flagL) item65 && ((leftPass book paymentL 13 flagL) item66 && ((leftPass book paymentL 13 flagL) item67 && ((leftPass book paymentL 13 flagL) item68 && ((leftPass book paymentL 13 flagL) item69)))))))))) = true := by decide +kernel
private theorem itemOk60 : (leftPass book paymentL 13 flagL) item60 = true := firstBool train60
private theorem itemOk61 : (leftPass book paymentL 13 flagL) item61 = true := firstBool (sndBool train60)
private theorem itemOk62 : (leftPass book paymentL 13 flagL) item62 = true := firstBool (sndBool (sndBool train60))
private theorem itemOk63 : (leftPass book paymentL 13 flagL) item63 = true := firstBool (sndBool (sndBool (sndBool train60)))
private theorem itemOk64 : (leftPass book paymentL 13 flagL) item64 = true := firstBool (sndBool (sndBool (sndBool (sndBool train60))))
private theorem itemOk65 : (leftPass book paymentL 13 flagL) item65 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))
private theorem itemOk66 : (leftPass book paymentL 13 flagL) item66 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))
private theorem itemOk67 : (leftPass book paymentL 13 flagL) item67 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))
private theorem itemOk68 : (leftPass book paymentL 13 flagL) item68 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))))
private theorem itemOk69 : (leftPass book paymentL 13 flagL) item69 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))))
private theorem train70 : ((leftPass book paymentL 13 flagL) item70 && ((leftPass book paymentL 13 flagL) item71 && ((leftPass book paymentL 13 flagL) item72 && ((leftPass book paymentL 13 flagL) item73 && ((leftPass book paymentL 13 flagL) item74 && ((leftPass book paymentL 13 flagL) item75 && ((leftPass book paymentL 13 flagL) item76 && ((leftPass book paymentL 13 flagL) item77 && ((leftPass book paymentL 13 flagL) item78 && ((leftPass book paymentL 13 flagL) item79)))))))))) = true := by decide +kernel
private theorem itemOk70 : (leftPass book paymentL 13 flagL) item70 = true := firstBool train70
private theorem itemOk71 : (leftPass book paymentL 13 flagL) item71 = true := firstBool (sndBool train70)
private theorem itemOk72 : (leftPass book paymentL 13 flagL) item72 = true := firstBool (sndBool (sndBool train70))
private theorem itemOk73 : (leftPass book paymentL 13 flagL) item73 = true := firstBool (sndBool (sndBool (sndBool train70)))
private theorem itemOk74 : (leftPass book paymentL 13 flagL) item74 = true := firstBool (sndBool (sndBool (sndBool (sndBool train70))))
private theorem itemOk75 : (leftPass book paymentL 13 flagL) item75 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))
private theorem itemOk76 : (leftPass book paymentL 13 flagL) item76 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))
private theorem itemOk77 : (leftPass book paymentL 13 flagL) item77 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))
private theorem itemOk78 : (leftPass book paymentL 13 flagL) item78 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))))
private theorem itemOk79 : (leftPass book paymentL 13 flagL) item79 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))))
private theorem train80 : ((leftPass book paymentL 13 flagL) item80 && ((leftPass book paymentL 13 flagL) item81 && ((leftPass book paymentL 13 flagL) item82 && ((leftPass book paymentL 13 flagL) item83 && ((leftPass book paymentL 13 flagL) item84 && ((leftPass book paymentL 13 flagL) item85 && ((leftPass book paymentL 13 flagL) item86 && ((leftPass book paymentL 13 flagL) item87 && ((leftPass book paymentL 13 flagL) item88 && ((leftPass book paymentL 13 flagL) item89)))))))))) = true := by decide +kernel
private theorem itemOk80 : (leftPass book paymentL 13 flagL) item80 = true := firstBool train80
private theorem itemOk81 : (leftPass book paymentL 13 flagL) item81 = true := firstBool (sndBool train80)
private theorem itemOk82 : (leftPass book paymentL 13 flagL) item82 = true := firstBool (sndBool (sndBool train80))
private theorem itemOk83 : (leftPass book paymentL 13 flagL) item83 = true := firstBool (sndBool (sndBool (sndBool train80)))
private theorem itemOk84 : (leftPass book paymentL 13 flagL) item84 = true := firstBool (sndBool (sndBool (sndBool (sndBool train80))))
private theorem itemOk85 : (leftPass book paymentL 13 flagL) item85 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))
private theorem itemOk86 : (leftPass book paymentL 13 flagL) item86 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))
private theorem itemOk87 : (leftPass book paymentL 13 flagL) item87 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))
private theorem itemOk88 : (leftPass book paymentL 13 flagL) item88 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))))
private theorem itemOk89 : (leftPass book paymentL 13 flagL) item89 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))))
private theorem train90 : ((leftPass book paymentL 13 flagL) item90 && ((leftPass book paymentL 13 flagL) item91 && ((leftPass book paymentL 13 flagL) item92 && ((leftPass book paymentL 13 flagL) item93 && ((leftPass book paymentL 13 flagL) item94))))) = true := by decide +kernel
private theorem itemOk90 : (leftPass book paymentL 13 flagL) item90 = true := firstBool train90
private theorem itemOk91 : (leftPass book paymentL 13 flagL) item91 = true := firstBool (sndBool train90)
private theorem itemOk92 : (leftPass book paymentL 13 flagL) item92 = true := firstBool (sndBool (sndBool train90))
private theorem itemOk93 : (leftPass book paymentL 13 flagL) item93 = true := firstBool (sndBool (sndBool (sndBool train90)))
private theorem itemOk94 : (leftPass book paymentL 13 flagL) item94 = true := (sndBool (sndBool (sndBool (sndBool train90))))
theorem okbranch58 : LeftTag (leftPass book paymentL 13 flagL) branch58 := (tagTree (k:=5) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item91 7239 p5 itemOk91) (@leafOk (leftPass book paymentL 13 flagL) item92 6623 p9 itemOk92)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item83 7239 p5 itemOk83) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item80 6007 p12 itemOk80) (@leafOk (leftPass book paymentL 13 flagL) item79 7239 p20 itemOk79)))) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item63 7860 p48 itemOk63) (@leafOk (leftPass book paymentL 13 flagL) item6 6623 p9 itemOk6)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item67 8478 p54 itemOk67) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item48 6623 p9 itemOk48) (@leafOk (leftPass book paymentL 13 flagL) item57 5391 p57 itemOk57)))))
theorem okbranch207 : LeftTag (leftPass book paymentL 13 flagL) branch207 := (tagTree (k:=9) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item77 7239 p80 itemOk77) (@leafOk (leftPass book paymentL 13 flagL) item61 5391 p57 itemOk61)) (tagTree (k:=5) (@leafOk (leftPass book paymentL 13 flagL) item78 7240 p96 itemOk78) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item52 6323 p112 itemOk52) (@leafOk (leftPass book paymentL 13 flagL) item62 6623 p119 itemOk62)))) (tagTree (k:=5534) (tagTree (k:=8) (@leafOk (leftPass book paymentL 13 flagL) item68 6627 p146 itemOk68) (tagTree (k:=3699) (@leafOk (leftPass book paymentL 13 flagL) item38 4161 p182 itemOk38) (@leafOk (leftPass book paymentL 13 flagL) item37 2924 p197 itemOk37))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item58 1079 p82 itemOk58) (tagTree (k:=607) (@leafOk (leftPass book paymentL 13 flagL) item65 2928 p205 itemOk65) (@leafOk (leftPass book paymentL 13 flagL) item81 1695 p3 itemOk81)))))
theorem okbranch208 : LeftTag (leftPass book paymentL 13 flagL) branch208 := (tagTree (k:=11) okbranch58 okbranch207)
theorem okbranch281 : LeftTag (leftPass book paymentL 13 flagL) branch281 := (tagTree (k:=754) (tagTree (k:=146) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item51 1677 p210 itemOk51) (@leafOk (leftPass book paymentL 13 flagL) item19 3549 p239 itemOk19)) (tagTree (k:=445) (@leafOk (leftPass book paymentL 13 flagL) item53 3385 p262 itemOk53) (tagTree (k:=9) (@leafOk (leftPass book paymentL 13 flagL) item94 1695 p265 itemOk94) (@leafOk (leftPass book paymentL 13 flagL) item61 2160 p269 itemOk61)))) (tagTree (k:=463) (tagTree (k:=454) (@leafOk (leftPass book paymentL 13 flagL) item60 1 1 itemOk60) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item90 1079 p82 itemOk90) (@leafOk (leftPass book paymentL 13 flagL) item73 1080 p270 itemOk73))) (tagTree (k:=608) (@leafOk (leftPass book paymentL 13 flagL) item76 1080 p277 itemOk76) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item82 463 p16 itemOk82) (@leafOk (leftPass book paymentL 13 flagL) item75 463 p16 itemOk75)))))
theorem okbranch305 : LeftTag (leftPass book paymentL 13 flagL) branch305 := (tagTree (k:=613) (tagTree (k:=9) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item60 463 p16 itemOk60) (@leafOk (leftPass book paymentL 13 flagL) item50 1703 p291 itemOk50)) (tagTree (k:=305) (@leafOk (leftPass book paymentL 13 flagL) item66 463 p16 itemOk66) (tagTree (k:=298) (@leafOk (leftPass book paymentL 13 flagL) item74 763 p293 itemOk74) (@leafOk (leftPass book paymentL 13 flagL) item93 463 p16 itemOk93)))) (tagTree (k:=154) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item86 463 p294 itemOk86) (tagTree (k:=5) (@leafOk (leftPass book paymentL 13 flagL) item56 463 p16 itemOk56) (@leafOk (leftPass book paymentL 13 flagL) item47 1231 p300 itemOk47))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item85 1 1 itemOk85) (tagTree (k:=151) (@leafOk (leftPass book paymentL 13 flagL) item59 309 p1 itemOk59) (@leafOk (leftPass book paymentL 13 flagL) item84 1 1 itemOk84)))))
theorem okbranch306 : LeftTag (leftPass book paymentL 13 flagL) branch306 := (tagTree (k:=1828) okbranch281 okbranch305)
theorem okbranch307 : LeftTag (leftPass book paymentL 13 flagL) branch307 := (tagTree (k:=6186) okbranch208 okbranch306)
theorem okbranch318 : LeftTag (leftPass book paymentL 13 flagL) branch318 := (tagTree (k:=9) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item89 463 p206 itemOk89) (@leafOk (leftPass book paymentL 13 flagL) item64 1079 p82 itemOk64)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item55 463 p16 itemOk55) (tagTree (k:=5) (@leafOk (leftPass book paymentL 13 flagL) item2 463 p16 itemOk2) (@leafOk (leftPass book paymentL 13 flagL) item43 1089 p301 itemOk43)))) (tagTree (k:=610) (tagTree (k:=145) (@leafOk (leftPass book paymentL 13 flagL) item49 459 p302 itemOk49) (tagTree (k:=464) (@leafOk (leftPass book paymentL 13 flagL) item88 1 1 itemOk88) (@leafOk (leftPass book paymentL 13 flagL) item54 1079 p82 itemOk54))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item1 463 p16 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item5 463 p16 itemOk5) (@leafOk (leftPass book paymentL 13 flagL) item39 1089 p310 itemOk39)))))
theorem okbranch451 : LeftTag (leftPass book paymentL 13 flagL) branch451 := (tagTree (k:=22) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item44 466 p311 itemOk44) (@leafOk (leftPass book paymentL 13 flagL) item42 464 p315 itemOk42)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item36 1081 p321 itemOk36) (tagTree (k:=17) (@leafOk (leftPass book paymentL 13 flagL) item46 467 p324 itemOk46) (@leafOk (leftPass book paymentL 13 flagL) item18 2304 p339 itemOk18)))) (tagTree (k:=590) (tagTree (k:=130) (@leafOk (leftPass book paymentL 13 flagL) item17 5397 p441 itemOk17) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item45 311 p327 itemOk45) (@leafOk (leftPass book paymentL 13 flagL) item41 771 p442 itemOk41))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item0 1079 p82 itemOk0) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item4 463 p16 itemOk4) (@leafOk (leftPass book paymentL 13 flagL) item10 463 p16 itemOk10)))))
theorem okbranch452 : LeftTag (leftPass book paymentL 13 flagL) branch452 := (tagTree (k:=623) okbranch318 okbranch451)
theorem okbranch504 : LeftTag (leftPass book paymentL 13 flagL) branch504 := (tagTree (k:=614) (tagTree (k:=611) (tagTree (k:=459) (@leafOk (leftPass book paymentL 13 flagL) item29 2310 p452 itemOk29) (@leafOk (leftPass book paymentL 13 flagL) item40 1 1 itemOk40)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item3 1079 p82 itemOk3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item8 1695 p455 itemOk8) (@leafOk (leftPass book paymentL 13 flagL) item13 2157 p458 itemOk13)))) (tagTree (k:=152) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item31 463 p294 itemOk31) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item26 4158 p466 itemOk26) (@leafOk (leftPass book paymentL 13 flagL) item23 4777 p491 itemOk23))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item9 309 p106 itemOk9) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item34 771 p492 itemOk34) (@leafOk (leftPass book paymentL 13 flagL) item28 925 p493 itemOk28)))))
theorem okbranch527 : LeftTag (leftPass book paymentL 13 flagL) branch527 := (tagTree (k:=614) (tagTree (k:=312) (tagTree (k:=308) (@leafOk (leftPass book paymentL 13 flagL) item35 1 1 itemOk35) (@leafOk (leftPass book paymentL 13 flagL) item32 1849 p496 itemOk32)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item25 4159 p513 itemOk25) (tagTree (k:=23) (@leafOk (leftPass book paymentL 13 flagL) item21 4159 p514 itemOk21) (@leafOk (leftPass book paymentL 13 flagL) item16 3543 p4 itemOk16)))) (tagTree (k:=340) (tagTree (k:=309) (@leafOk (leftPass book paymentL 13 flagL) item7 617 p494 itemOk7) (tagTree (k:=8) (@leafOk (leftPass book paymentL 13 flagL) item12 617 p494 itemOk12) (@leafOk (leftPass book paymentL 13 flagL) item20 3543 p4 itemOk20))) (tagTree (k:=124) (@leafOk (leftPass book paymentL 13 flagL) item15 2311 p515 itemOk15) (tagTree (k:=307) (@leafOk (leftPass book paymentL 13 flagL) item35 155 p0 itemOk35) (@leafOk (leftPass book paymentL 13 flagL) item11 617 p494 itemOk11)))))
theorem okbranch528 : LeftTag (leftPass book paymentL 13 flagL) branch528 := (tagTree (k:=922) okbranch504 okbranch527)
theorem okbranch529 : LeftTag (leftPass book paymentL 13 flagL) branch529 := (tagTree (k:=1241) okbranch452 okbranch528)
theorem okbranch530 : LeftTag (leftPass book paymentL 13 flagL) branch530 := (tagTree (k:=9243) okbranch307 okbranch529)
theorem okbranch546 : LeftTag (leftPass book paymentL 13 flagL) branch546 := (tagTree (k:=2630) (tagTree (k:=308) (tagTree (k:=155) (@leafOk (leftPass book paymentL 13 flagL) item30 1233 p495 itemOk30) (@leafOk (leftPass book paymentL 13 flagL) item27 1695 p3 itemOk27)) (tagTree (k:=2315) (@leafOk (leftPass book paymentL 13 flagL) item33 771 p516 itemOk33) (tagTree (k:=4) (@leafOk (leftPass book paymentL 13 flagL) item24 463 p16 itemOk24) (@leafOk (leftPass book paymentL 13 flagL) item22 465 p236 itemOk22)))) (tagTree (k:=6757) (tagTree (k:=6754) (@leafOk (leftPass book paymentL 13 flagL) item14 479 p521 itemOk14) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item91 1079 p82 itemOk91) (@leafOk (leftPass book paymentL 13 flagL) item90 1695 p3 itemOk90))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item81 1695 p3 itemOk81) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item79 1079 p82 itemOk79) (@leafOk (leftPass book paymentL 13 flagL) item63 2317 p530 itemOk63)))))
theorem okbranch635 : LeftTag (leftPass book paymentL 13 flagL) branch635 := (tagTree (k:=6) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item51 1697 p539 itemOk51) (@leafOk (leftPass book paymentL 13 flagL) item67 2318 p550 itemOk67)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item48 2330 p553 itemOk48) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item58 1088 p555 itemOk58) (@leafOk (leftPass book paymentL 13 flagL) item77 617 p557 itemOk77)))) (tagTree (k:=7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item65 2312 p562 itemOk65) (tagTree (k:=5) (@leafOk (leftPass book paymentL 13 flagL) item78 463 p16 itemOk78) (@leafOk (leftPass book paymentL 13 flagL) item53 3532 p582 itemOk53))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item62 1378 p592 itemOk62) (tagTree (k:=8) (@leafOk (leftPass book paymentL 13 flagL) item68 309 p106 itemOk68) (@leafOk (leftPass book paymentL 13 flagL) item19 3550 p618 itemOk19)))))
theorem okbranch636 : LeftTag (leftPass book paymentL 13 flagL) branch636 := (tagTree (k:=9390) okbranch546 okbranch635)
theorem okbranch659 : LeftTag (leftPass book paymentL 13 flagL) branch659 := (tagTree (k:=1072) (tagTree (k:=457) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item52 625 p620 itemOk52) (@leafOk (leftPass book paymentL 13 flagL) item61 2620 p634 itemOk61)) (tagTree (k:=155) (@leafOk (leftPass book paymentL 13 flagL) item60 1079 p638 itemOk60) (tagTree (k:=456) (@leafOk (leftPass book paymentL 13 flagL) item6 1 1 itemOk6) (@leafOk (leftPass book paymentL 13 flagL) item94 1080 p270 itemOk94)))) (tagTree (k:=22) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item69 463 p16 itemOk69) (tagTree (k:=6) (@leafOk (leftPass book paymentL 13 flagL) item56 1 1 itemOk56) (@leafOk (leftPass book paymentL 13 flagL) item76 1080 p640 itemOk76))) (tagTree (k:=593) (@leafOk (leftPass book paymentL 13 flagL) item49 309 p106 itemOk49) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item87 309 p106 itemOk87) (@leafOk (leftPass book paymentL 13 flagL) item75 309 p106 itemOk75)))))
theorem okbranch676 : LeftTag (leftPass book paymentL 13 flagL) branch676 := (tagTree (k:=161) (tagTree (k:=10) (tagTree (k:=4) (@leafOk (leftPass book paymentL 13 flagL) item71 1 1 itemOk71) (@leafOk (leftPass book paymentL 13 flagL) item50 1703 p649 itemOk50)) (tagTree (k:=142) (@leafOk (leftPass book paymentL 13 flagL) item66 463 p16 itemOk66) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item82 309 p106 itemOk82) (@leafOk (leftPass book paymentL 13 flagL) item70 155 p0 itemOk70)))) (tagTree (k:=455) (tagTree (k:=301) (@leafOk (leftPass book paymentL 13 flagL) item74 917 p651 itemOk74) (tagTree (k:=151) (@leafOk (leftPass book paymentL 13 flagL) item72 1 1 itemOk72) (@leafOk (leftPass book paymentL 13 flagL) item93 463 p16 itemOk93))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item56 463 p16 itemOk56) (tagTree (k:=4) (@leafOk (leftPass book paymentL 13 flagL) item59 463 p16 itemOk59) (@leafOk (leftPass book paymentL 13 flagL) item47 1080 p656 itemOk47)))))
theorem okbranch677 : LeftTag (leftPass book paymentL 13 flagL) branch677 := (tagTree (k:=1689) okbranch659 okbranch676)
theorem okbranch678 : LeftTag (leftPass book paymentL 13 flagL) branch678 := (tagTree (k:=9548) okbranch636 okbranch677)
theorem okbranch693 : LeftTag (leftPass book paymentL 13 flagL) branch693 := (tagTree (k:=600) (tagTree (k:=593) (tagTree (k:=591) (@leafOk (leftPass book paymentL 13 flagL) item39 2302 p666 itemOk39) (@leafOk (leftPass book paymentL 13 flagL) item89 463 p294 itemOk89)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item55 463 p16 itemOk55) (tagTree (k:=5) (@leafOk (leftPass book paymentL 13 flagL) item2 463 p16 itemOk2) (@leafOk (leftPass book paymentL 13 flagL) item43 1094 p670 itemOk43)))) (tagTree (k:=610) (tagTree (k:=145) (@leafOk (leftPass book paymentL 13 flagL) item49 309 p1 itemOk49) (tagTree (k:=463) (@leafOk (leftPass book paymentL 13 flagL) item88 155 p0 itemOk88) (@leafOk (leftPass book paymentL 13 flagL) item64 463 p16 itemOk64))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item1 463 p16 itemOk1) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item5 463 p16 itemOk5) (@leafOk (leftPass book paymentL 13 flagL) item45 463 p16 itemOk45)))))
theorem okbranch807 : LeftTag (leftPass book paymentL 13 flagL) branch807 := (tagTree (k:=153) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item46 471 p677 itemOk46) (@leafOk (leftPass book paymentL 13 flagL) item42 463 p679 itemOk42)) (tagTree (k:=10) (@leafOk (leftPass book paymentL 13 flagL) item44 463 p16 itemOk44) (tagTree (k:=8) (@leafOk (leftPass book paymentL 13 flagL) item18 2311 p695 itemOk18) (@leafOk (leftPass book paymentL 13 flagL) item17 5398 p778 itemOk17)))) (tagTree (k:=460) (tagTree (k:=157) (@leafOk (leftPass book paymentL 13 flagL) item41 771 p442 itemOk41) (tagTree (k:=301) (@leafOk (leftPass book paymentL 13 flagL) item36 770 p780 itemOk36) (@leafOk (leftPass book paymentL 13 flagL) item54 463 p16 itemOk54))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item4 463 p16 itemOk4) (tagTree (k:=4) (@leafOk (leftPass book paymentL 13 flagL) item10 463 p16 itemOk10) (@leafOk (leftPass book paymentL 13 flagL) item29 1082 p783 itemOk29)))))
theorem okbranch808 : LeftTag (leftPass book paymentL 13 flagL) branch808 := (tagTree (k:=1214) okbranch693 okbranch807)
theorem okbranch831 : LeftTag (leftPass book paymentL 13 flagL) branch831 := (tagTree (k:=156) (tagTree (k:=153) (tagTree (k:=151) (@leafOk (leftPass book paymentL 13 flagL) item40 1 1 itemOk40) (@leafOk (leftPass book paymentL 13 flagL) item0 463 p16 itemOk0)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item8 1 1 itemOk8) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item13 2157 p786 itemOk13) (@leafOk (leftPass book paymentL 13 flagL) item34 925 p787 itemOk34)))) (tagTree (k:=151) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item28 1079 p82 itemOk28) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item26 4158 p791 itemOk26) (@leafOk (leftPass book paymentL 13 flagL) item23 4777 p805 itemOk23))) (tagTree (k:=310) (@leafOk (leftPass book paymentL 13 flagL) item9 309 p1 itemOk9) (tagTree (k:=151) (@leafOk (leftPass book paymentL 13 flagL) item31 1 1 itemOk31) (@leafOk (leftPass book paymentL 13 flagL) item3 463 p16 itemOk3)))))
theorem okbranch858 : LeftTag (leftPass book paymentL 13 flagL) branch858 := (tagTree (k:=617) (tagTree (k:=6) (tagTree (k:=4) (@leafOk (leftPass book paymentL 13 flagL) item32 617 p456 itemOk32) (@leafOk (leftPass book paymentL 13 flagL) item25 4158 p817 itemOk25)) (tagTree (k:=23) (@leafOk (leftPass book paymentL 13 flagL) item21 4159 p820 itemOk21) (tagTree (k:=585) (@leafOk (leftPass book paymentL 13 flagL) item16 3543 p824 itemOk16) (@leafOk (leftPass book paymentL 13 flagL) item8 463 p274 itemOk8)))) (tagTree (k:=153) (tagTree (k:=6) (@leafOk (leftPass book paymentL 13 flagL) item27 2311 p828 itemOk27) (tagTree (k:=20) (@leafOk (leftPass book paymentL 13 flagL) item20 3543 p4 itemOk20) (@leafOk (leftPass book paymentL 13 flagL) item14 465 p831 itemOk14))) (tagTree (k:=152) (@leafOk (leftPass book paymentL 13 flagL) item35 155 p0 itemOk35) (tagTree (k:=156) (@leafOk (leftPass book paymentL 13 flagL) item7 1 1 itemOk7) (@leafOk (leftPass book paymentL 13 flagL) item30 1 1 itemOk30)))))
theorem okbranch859 : LeftTag (leftPass book paymentL 13 flagL) branch859 := (tagTree (k:=771) okbranch831 okbranch858)
theorem okbranch860 : LeftTag (leftPass book paymentL 13 flagL) branch860 := (tagTree (k:=2291) okbranch808 okbranch859)
theorem okbranch861 : LeftTag (leftPass book paymentL 13 flagL) branch861 := (tagTree (k:=11876) okbranch678 okbranch860)
theorem okbranch862 : LeftTag (leftPass book paymentL 13 flagL) branch862 := (tagTree (k:=12792) okbranch530 okbranch861)
theorem okbranch863 : LeftTag (leftPass book paymentL 13 flagL) branch863 := (tagTree (k:=1079) (tagTree (k:=462) (tagTree (k:=31) (@leafOk (leftPass book paymentL 13 flagL) item12 1 1 itemOk12) (@leafOk (leftPass book paymentL 13 flagL) item15 2311 p515 itemOk15)) (tagTree (k:=155) (@leafOk (leftPass book paymentL 13 flagL) item11 1 1 itemOk11) (tagTree (k:=154) (@leafOk (leftPass book paymentL 13 flagL) item32 1 1 itemOk32) (@leafOk (leftPass book paymentL 13 flagL) item33 155 p0 itemOk33)))) (tagTree (k:=1395) (tagTree (k:=1391) (@leafOk (leftPass book paymentL 13 flagL) item30 1 1 itemOk30) (@leafOk (leftPass book paymentL 13 flagL) item24 463 p16 itemOk24)) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item22 465 p236 itemOk22) (tagTree (k:=6754) (@leafOk (leftPass book paymentL 13 flagL) item14 479 p521 itemOk14) (@leafOk (leftPass book paymentL 13 flagL) item91 1079 p82 itemOk91)))))
theorem okbranch888 : LeftTag (leftPass book paymentL 13 flagL) branch888 := (tagTree (k:=5) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item81 1695 p3 itemOk81) (@leafOk (leftPass book paymentL 13 flagL) item79 1079 p82 itemOk79)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item63 2317 p837 itemOk63) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item51 1697 p539 itemOk51) (@leafOk (leftPass book paymentL 13 flagL) item67 2318 p841 itemOk67)))) (tagTree (k:=4) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item48 2330 p553 itemOk48) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item58 1088 p555 itemOk58) (@leafOk (leftPass book paymentL 13 flagL) item77 617 p557 itemOk77))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item65 2312 p562 itemOk65) (tagTree (k:=5) (@leafOk (leftPass book paymentL 13 flagL) item78 463 p16 itemOk78) (@leafOk (leftPass book paymentL 13 flagL) item53 3532 p855 itemOk53)))))
theorem okbranch889 : LeftTag (leftPass book paymentL 13 flagL) branch889 := (tagTree (k:=9234) okbranch863 okbranch888)
theorem okbranch926 : LeftTag (leftPass book paymentL 13 flagL) branch926 := (tagTree (k:=602) (tagTree (k:=11) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item62 1532 p865 itemOk62) (@leafOk (leftPass book paymentL 13 flagL) item68 463 p16 itemOk68)) (tagTree (k:=134) (@leafOk (leftPass book paymentL 13 flagL) item19 3548 p881 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item52 625 p620 itemOk52) (@leafOk (leftPass book paymentL 13 flagL) item61 2312 p891 itemOk61)))) (tagTree (k:=615) (tagTree (k:=155) (@leafOk (leftPass book paymentL 13 flagL) item60 1079 p638 itemOk60) (tagTree (k:=456) (@leafOk (leftPass book paymentL 13 flagL) item6 1 1 itemOk6) (@leafOk (leftPass book paymentL 13 flagL) item94 1080 p270 itemOk94))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item69 309 p1 itemOk69) (tagTree (k:=6) (@leafOk (leftPass book paymentL 13 flagL) item56 1 1 itemOk56) (@leafOk (leftPass book paymentL 13 flagL) item76 1080 p640 itemOk76)))))
theorem okbranch928 : LeftTag (leftPass book paymentL 13 flagL) branch928 := (tagTree (k:=605) (tagTree (k:=594) (tagTree (k:=440) (@leafOk (leftPass book paymentL 13 flagL) item49 1 1 itemOk49) (@leafOk (leftPass book paymentL 13 flagL) item72 618 p892 itemOk72)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item75 309 p1 itemOk75) (tagTree (k:=4) (@leafOk (leftPass book paymentL 13 flagL) item71 1 1 itemOk71) (@leafOk (leftPass book paymentL 13 flagL) item50 1703 p649 itemOk50)))) (tagTree (k:=603) (tagTree (k:=144) (@leafOk (leftPass book paymentL 13 flagL) item66 463 p16 itemOk66) (tagTree (k:=7) (@leafOk (leftPass book paymentL 13 flagL) item70 155 p0 itemOk70) (@leafOk (leftPass book paymentL 13 flagL) item74 155 p0 itemOk74))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item93 463 p16 itemOk93) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item56 463 p16 itemOk56) (@leafOk (leftPass book paymentL 13 flagL) item59 463 p16 itemOk59)))))
theorem okbranch929 : LeftTag (leftPass book paymentL 13 flagL) branch929 := (tagTree (k:=1239) okbranch926 okbranch928)
theorem okbranch930 : LeftTag (leftPass book paymentL 13 flagL) branch930 := (tagTree (k:=9250) okbranch889 okbranch929)
theorem okbranch936 : LeftTag (leftPass book paymentL 13 flagL) branch936 := (tagTree (k:=618) (tagTree (k:=609) (tagTree (k:=18) (@leafOk (leftPass book paymentL 13 flagL) item47 1080 p656 itemOk47) (@leafOk (leftPass book paymentL 13 flagL) item39 2302 p896 itemOk39)) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item89 463 p294 itemOk89) (tagTree (k:=5) (@leafOk (leftPass book paymentL 13 flagL) item2 463 p16 itemOk2) (@leafOk (leftPass book paymentL 13 flagL) item43 1094 p670 itemOk43)))) (tagTree (k:=611) (tagTree (k:=145) (@leafOk (leftPass book paymentL 13 flagL) item49 309 p1 itemOk49) (tagTree (k:=463) (@leafOk (leftPass book paymentL 13 flagL) item88 155 p0 itemOk88) (@leafOk (leftPass book paymentL 13 flagL) item64 463 p16 itemOk64))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item5 463 p16 itemOk5) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item45 463 p897 itemOk45) (@leafOk (leftPass book paymentL 13 flagL) item42 463 p679 itemOk42)))))
theorem okbranch1023 : LeftTag (leftPass book paymentL 13 flagL) branch1023 := (tagTree (k:=458) (tagTree (k:=10) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item44 463 p16 itemOk44) (@leafOk (leftPass book paymentL 13 flagL) item46 467 p899 itemOk46)) (tagTree (k:=9) (@leafOk (leftPass book paymentL 13 flagL) item18 2311 p909 itemOk18) (tagTree (k:=288) (@leafOk (leftPass book paymentL 13 flagL) item17 5397 p978 itemOk17) (@leafOk (leftPass book paymentL 13 flagL) item36 770 p780 itemOk36)))) (tagTree (k:=157) (tagTree (k:=150) (@leafOk (leftPass book paymentL 13 flagL) item41 463 p16 itemOk41) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item54 463 p16 itemOk54) (@leafOk (leftPass book paymentL 13 flagL) item10 463 p16 itemOk10))) (tagTree (k:=459) (@leafOk (leftPass book paymentL 13 flagL) item29 1694 p983 itemOk29) (tagTree (k:=151) (@leafOk (leftPass book paymentL 13 flagL) item40 1 1 itemOk40) (@leafOk (leftPass book paymentL 13 flagL) item0 463 p16 itemOk0)))))
theorem okbranch1024 : LeftTag (leftPass book paymentL 13 flagL) branch1024 := (tagTree (k:=1235) okbranch936 okbranch1023)
theorem okbranch1044 : LeftTag (leftPass book paymentL 13 flagL) branch1044 := (tagTree (k:=155) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item13 463 p16 itemOk13) (@leafOk (leftPass book paymentL 13 flagL) item34 925 p984 itemOk34)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item28 925 p17 itemOk28) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item26 2310 p989 itemOk26) (@leafOk (leftPass book paymentL 13 flagL) item23 4777 p991 itemOk23)))) (tagTree (k:=462) (tagTree (k:=308) (@leafOk (leftPass book paymentL 13 flagL) item35 1 1 itemOk35) (tagTree (k:=151) (@leafOk (leftPass book paymentL 13 flagL) item31 1 1 itemOk31) (@leafOk (leftPass book paymentL 13 flagL) item3 463 p16 itemOk3))) (tagTree (k:=4) (@leafOk (leftPass book paymentL 13 flagL) item32 463 p294 itemOk32) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item25 4158 p1002 itemOk25) (@leafOk (leftPass book paymentL 13 flagL) item21 4159 p514 itemOk21)))))
theorem okbranch1051 : LeftTag (leftPass book paymentL 13 flagL) branch1051 := (tagTree (k:=893) (tagTree (k:=588) (tagTree (k:=585) (@leafOk (leftPass book paymentL 13 flagL) item16 3543 p1005 itemOk16) (@leafOk (leftPass book paymentL 13 flagL) item8 463 p274 itemOk8)) (tagTree (k:=6) (@leafOk (leftPass book paymentL 13 flagL) item27 463 p16 itemOk27) (tagTree (k:=5) (@leafOk (leftPass book paymentL 13 flagL) item20 3543 p4 itemOk20) (@leafOk (leftPass book paymentL 13 flagL) item14 480 p1008 itemOk14)))) (tagTree (k:=463) (tagTree (k:=309) (@leafOk (leftPass book paymentL 13 flagL) item7 1 1 itemOk7) (tagTree (k:=31) (@leafOk (leftPass book paymentL 13 flagL) item12 1 1 itemOk12) (@leafOk (leftPass book paymentL 13 flagL) item15 2311 p515 itemOk15))) (tagTree (k:=308) (@leafOk (leftPass book paymentL 13 flagL) item13 155 p0 itemOk13) (tagTree (k:=155) (@leafOk (leftPass book paymentL 13 flagL) item11 1 1 itemOk11) (@leafOk (leftPass book paymentL 13 flagL) item32 1 1 itemOk32)))))
theorem okbranch1052 : LeftTag (leftPass book paymentL 13 flagL) branch1052 := (tagTree (k:=646) okbranch1044 okbranch1051)
theorem okbranch1053 : LeftTag (leftPass book paymentL 13 flagL) branch1053 := (tagTree (k:=2463) okbranch1024 okbranch1052)
theorem okbranch1054 : LeftTag (leftPass book paymentL 13 flagL) branch1054 := (tagTree (k:=11705) okbranch930 okbranch1053)
theorem okbranch1067 : LeftTag (leftPass book paymentL 13 flagL) branch1067 := (tagTree (k:=1706) (tagTree (k:=463) (tagTree (k:=308) (@leafOk (leftPass book paymentL 13 flagL) item33 155 p0 itemOk33) (@leafOk (leftPass book paymentL 13 flagL) item30 1 1 itemOk30)) (tagTree (k:=617) (@leafOk (leftPass book paymentL 13 flagL) item27 463 p16 itemOk27) (tagTree (k:=623) (@leafOk (leftPass book paymentL 13 flagL) item26 463 p16 itemOk26) (@leafOk (leftPass book paymentL 13 flagL) item22 465 p236 itemOk22)))) (tagTree (k:=6141) (tagTree (k:=6138) (@leafOk (leftPass book paymentL 13 flagL) item14 479 p521 itemOk14) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item91 1695 p3 itemOk91) (@leafOk (leftPass book paymentL 13 flagL) item92 1079 p82 itemOk92))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item80 463 p16 itemOk80) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item79 1695 p18 itemOk79) (@leafOk (leftPass book paymentL 13 flagL) item63 2316 p1020 itemOk63)))))
theorem okbranch1084 : LeftTag (leftPass book paymentL 13 flagL) branch1084 := (tagTree (k:=6) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item6 1079 p82 itemOk6) (@leafOk (leftPass book paymentL 13 flagL) item67 2934 p1022 itemOk67)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item48 1079 p82 itemOk48) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item58 1079 p82 itemOk58) (@leafOk (leftPass book paymentL 13 flagL) item77 1695 p1025 itemOk77)))) (tagTree (k:=7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item65 2928 p205 itemOk65) (tagTree (k:=5) (@leafOk (leftPass book paymentL 13 flagL) item78 1696 p1030 itemOk78) (@leafOk (leftPass book paymentL 13 flagL) item52 933 p1032 itemOk52))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item62 1079 p116 itemOk62) (tagTree (k:=8) (@leafOk (leftPass book paymentL 13 flagL) item68 1083 p143 itemOk68) (@leafOk (leftPass book paymentL 13 flagL) item37 1079 p1036 itemOk37)))))
theorem okbranch1085 : LeftTag (leftPass book paymentL 13 flagL) branch1085 := (tagTree (k:=7850) okbranch1067 okbranch1084)
theorem okbranch1122 : LeftTag (leftPass book paymentL 13 flagL) branch1122 := (tagTree (k:=623) (tagTree (k:=26) (tagTree (k:=23) (@leafOk (leftPass book paymentL 13 flagL) item81 1695 p3 itemOk81) (@leafOk (leftPass book paymentL 13 flagL) item51 1677 p1040 itemOk51)) (tagTree (k:=143) (@leafOk (leftPass book paymentL 13 flagL) item19 3549 p1058 itemOk19) (tagTree (k:=445) (@leafOk (leftPass book paymentL 13 flagL) item53 3385 p1069 itemOk53) (@leafOk (leftPass book paymentL 13 flagL) item94 1695 p265 itemOk94)))) (tagTree (k:=617) (tagTree (k:=154) (@leafOk (leftPass book paymentL 13 flagL) item61 2160 p1072 itemOk61) (tagTree (k:=456) (@leafOk (leftPass book paymentL 13 flagL) item60 1 1 itemOk60) (@leafOk (leftPass book paymentL 13 flagL) item73 1080 p270 itemOk73))) (tagTree (k:=607) (@leafOk (leftPass book paymentL 13 flagL) item76 1080 p277 itemOk76) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item90 463 p16 itemOk90) (@leafOk (leftPass book paymentL 13 flagL) item75 463 p16 itemOk75)))))
theorem okbranch1127 : LeftTag (leftPass book paymentL 13 flagL) branch1127 := (tagTree (k:=613) (tagTree (k:=9) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item60 463 p16 itemOk60) (@leafOk (leftPass book paymentL 13 flagL) item50 1703 p291 itemOk50)) (tagTree (k:=305) (@leafOk (leftPass book paymentL 13 flagL) item66 463 p16 itemOk66) (tagTree (k:=298) (@leafOk (leftPass book paymentL 13 flagL) item74 1 1 itemOk74) (@leafOk (leftPass book paymentL 13 flagL) item93 463 p16 itemOk93)))) (tagTree (k:=7) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item86 463 p294 itemOk86) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item56 463 p16 itemOk56) (@leafOk (leftPass book paymentL 13 flagL) item59 463 p16 itemOk59))) (tagTree (k:=147) (@leafOk (leftPass book paymentL 13 flagL) item47 1080 p1076 itemOk47) (tagTree (k:=154) (@leafOk (leftPass book paymentL 13 flagL) item85 1 1 itemOk85) (@leafOk (leftPass book paymentL 13 flagL) item84 1 1 itemOk84)))))
theorem okbranch1128 : LeftTag (leftPass book paymentL 13 flagL) branch1128 := (tagTree (k:=1851) okbranch1122 okbranch1127)
theorem okbranch1129 : LeftTag (leftPass book paymentL 13 flagL) branch1129 := (tagTree (k:=8463) okbranch1085 okbranch1128)
theorem okbranch1132 : LeftTag (leftPass book paymentL 13 flagL) branch1132 := (tagTree (k:=154) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item89 463 p206 itemOk89) (@leafOk (leftPass book paymentL 13 flagL) item64 1079 p82 itemOk64)) (tagTree (k:=5) (@leafOk (leftPass book paymentL 13 flagL) item2 463 p16 itemOk2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item43 1089 p301 itemOk43) (@leafOk (leftPass book paymentL 13 flagL) item49 459 p302 itemOk49)))) (tagTree (k:=467) (tagTree (k:=464) (@leafOk (leftPass book paymentL 13 flagL) item88 1 1 itemOk88) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item54 1079 p82 itemOk54) (@leafOk (leftPass book paymentL 13 flagL) item5 463 p16 itemOk5))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item45 465 p1078 itemOk45) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item39 1089 p310 itemOk39) (@leafOk (leftPass book paymentL 13 flagL) item44 466 p311 itemOk44)))))
theorem okbranch1221 : LeftTag (leftPass book paymentL 13 flagL) branch1221 := (tagTree (k:=152) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item42 464 p315 itemOk42) (@leafOk (leftPass book paymentL 13 flagL) item36 1081 p1080 itemOk36)) (tagTree (k:=17) (@leafOk (leftPass book paymentL 13 flagL) item46 467 p1081 itemOk46) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item18 2304 p1092 itemOk18) (@leafOk (leftPass book paymentL 13 flagL) item17 5396 p1161 itemOk17)))) (tagTree (k:=465) (tagTree (k:=459) (@leafOk (leftPass book paymentL 13 flagL) item41 771 p442 itemOk41) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item0 1079 p82 itemOk0) (@leafOk (leftPass book paymentL 13 flagL) item10 463 p16 itemOk10))) (tagTree (k:=459) (@leafOk (leftPass book paymentL 13 flagL) item29 1079 p1166 itemOk29) (tagTree (k:=152) (@leafOk (leftPass book paymentL 13 flagL) item40 1 1 itemOk40) (@leafOk (leftPass book paymentL 13 flagL) item3 1079 p82 itemOk3)))))
theorem okbranch1222 : LeftTag (leftPass book paymentL 13 flagL) branch1222 := (tagTree (k:=624) okbranch1132 okbranch1221)
theorem okbranch1242 : LeftTag (leftPass book paymentL 13 flagL) branch1242 := (tagTree (k:=156) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 13 flagL) item13 2157 p1167 itemOk13) (@leafOk (leftPass book paymentL 13 flagL) item31 463 p294 itemOk31)) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item26 4158 p1175 itemOk26) (tagTree (k:=148) (@leafOk (leftPass book paymentL 13 flagL) item23 4777 p491 itemOk23) (@leafOk (leftPass book paymentL 13 flagL) item34 771 p492 itemOk34)))) (tagTree (k:=461) (tagTree (k:=153) (@leafOk (leftPass book paymentL 13 flagL) item28 925 p493 itemOk28) (tagTree (k:=306) (@leafOk (leftPass book paymentL 13 flagL) item35 1 1 itemOk35) (@leafOk (leftPass book paymentL 13 flagL) item8 1079 p1176 itemOk8))) (tagTree (k:=4) (@leafOk (leftPass book paymentL 13 flagL) item32 1849 p1177 itemOk32) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item25 4159 p1185 itemOk25) (@leafOk (leftPass book paymentL 13 flagL) item21 4159 p514 itemOk21)))))
theorem okbranch1249 : LeftTag (leftPass book paymentL 13 flagL) branch1249 := (tagTree (k:=617) (tagTree (k:=586) (tagTree (k:=277) (@leafOk (leftPass book paymentL 13 flagL) item16 3543 p1188 itemOk16) (@leafOk (leftPass book paymentL 13 flagL) item7 617 p494 itemOk7)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 13 flagL) item12 617 p494 itemOk12) (tagTree (k:=6) (@leafOk (leftPass book paymentL 13 flagL) item27 2311 p1191 itemOk27) (@leafOk (leftPass book paymentL 13 flagL) item20 3543 p4 itemOk20)))) (tagTree (k:=1048) (tagTree (k:=431) (@leafOk (leftPass book paymentL 13 flagL) item15 1695 p3 itemOk15) (tagTree (k:=309) (@leafOk (leftPass book paymentL 13 flagL) item11 617 p494 itemOk11) (@leafOk (leftPass book paymentL 13 flagL) item33 771 p516 itemOk33))) (tagTree (k:=2011) (@leafOk (leftPass book paymentL 13 flagL) item30 617 p494 itemOk30) (tagTree (k:=3) (@leafOk (leftPass book paymentL 13 flagL) item22 465 p236 itemOk22) (@leafOk (leftPass book paymentL 13 flagL) item14 479 p521 itemOk14)))))
theorem okbranch1250 : LeftTag (leftPass book paymentL 13 flagL) branch1250 := (tagTree (k:=646) okbranch1242 okbranch1249)
theorem okbranch1251 : LeftTag (leftPass book paymentL 13 flagL) branch1251 := (tagTree (k:=1854) okbranch1222 okbranch1250)
theorem okbranch1252 : LeftTag (leftPass book paymentL 13 flagL) branch1252 := (tagTree (k:=11543) okbranch1129 okbranch1251)
theorem okbranch1253 : LeftTag (leftPass book paymentL 13 flagL) branch1253 := (tagTree (k:=16787) okbranch1054 okbranch1252)
theorem okbranch1254 : LeftTag (leftPass book paymentL 13 flagL) branch1254 := (tagTree (k:=28961) okbranch862 okbranch1253)
theorem okforest : LeftTag (leftPass book paymentL 13 flagL) forest := (tagShift (k:=77) okbranch1254)
theorem side0to4 : RegionTag forest book 13 flagR c1302 0 4 := ⟨by decide +kernel⟩
theorem side4to6 : RegionTag forest book 13 flagR c1302 4 2 := ⟨by decide +kernel⟩
theorem side6to10 : RegionTag forest book 13 flagR c1302 6 4 := ⟨by decide +kernel⟩
theorem side4to10 : RegionTag forest book 13 flagR c1302 4 6 := tagJoin side4to6 side6to10
theorem side0to10 : RegionTag forest book 13 flagR c1302 0 10 := tagJoin side0to4 side4to10
theorem side10to14 : RegionTag forest book 13 flagR c1302 10 4 := ⟨by decide +kernel⟩
theorem side14to16 : RegionTag forest book 13 flagR c1302 14 2 := ⟨by decide +kernel⟩
theorem side16to20 : RegionTag forest book 13 flagR c1302 16 4 := ⟨by decide +kernel⟩
theorem side14to20 : RegionTag forest book 13 flagR c1302 14 6 := tagJoin side14to16 side16to20
theorem side10to20 : RegionTag forest book 13 flagR c1302 10 10 := tagJoin side10to14 side14to20
theorem side0to20 : RegionTag forest book 13 flagR c1302 0 20 := tagJoin side0to10 side10to20
theorem side20to24 : RegionTag forest book 13 flagR c1302 20 4 := ⟨by decide +kernel⟩
theorem side24to26 : RegionTag forest book 13 flagR c1302 24 2 := ⟨by decide +kernel⟩
theorem side26to30 : RegionTag forest book 13 flagR c1302 26 4 := ⟨by decide +kernel⟩
theorem side24to30 : RegionTag forest book 13 flagR c1302 24 6 := tagJoin side24to26 side26to30
theorem side20to30 : RegionTag forest book 13 flagR c1302 20 10 := tagJoin side20to24 side24to30
theorem side30to34 : RegionTag forest book 13 flagR c1302 30 4 := ⟨by decide +kernel⟩
theorem side34to36 : RegionTag forest book 13 flagR c1302 34 2 := ⟨by decide +kernel⟩
theorem side36to40 : RegionTag forest book 13 flagR c1302 36 4 := ⟨by decide +kernel⟩
theorem side34to40 : RegionTag forest book 13 flagR c1302 34 6 := tagJoin side34to36 side36to40
theorem side30to40 : RegionTag forest book 13 flagR c1302 30 10 := tagJoin side30to34 side34to40
theorem side20to40 : RegionTag forest book 13 flagR c1302 20 20 := tagJoin side20to30 side30to40
theorem side0to40 : RegionTag forest book 13 flagR c1302 0 40 := tagJoin side0to20 side20to40
theorem side40to44 : RegionTag forest book 13 flagR c1302 40 4 := ⟨by decide +kernel⟩
theorem side44to46 : RegionTag forest book 13 flagR c1302 44 2 := ⟨by decide +kernel⟩
theorem side46to50 : RegionTag forest book 13 flagR c1302 46 4 := ⟨by decide +kernel⟩
theorem side44to50 : RegionTag forest book 13 flagR c1302 44 6 := tagJoin side44to46 side46to50
theorem side40to50 : RegionTag forest book 13 flagR c1302 40 10 := tagJoin side40to44 side44to50
theorem side50to54 : RegionTag forest book 13 flagR c1302 50 4 := ⟨by decide +kernel⟩
theorem side54to56 : RegionTag forest book 13 flagR c1302 54 2 := ⟨by decide +kernel⟩
theorem side56to60 : RegionTag forest book 13 flagR c1302 56 4 := ⟨by decide +kernel⟩
theorem side54to60 : RegionTag forest book 13 flagR c1302 54 6 := tagJoin side54to56 side56to60
theorem side50to60 : RegionTag forest book 13 flagR c1302 50 10 := tagJoin side50to54 side54to60
theorem side40to60 : RegionTag forest book 13 flagR c1302 40 20 := tagJoin side40to50 side50to60
theorem side60to64 : RegionTag forest book 13 flagR c1302 60 4 := ⟨by decide +kernel⟩
theorem side64to66 : RegionTag forest book 13 flagR c1302 64 2 := ⟨by decide +kernel⟩
theorem side66to70 : RegionTag forest book 13 flagR c1302 66 4 := ⟨by decide +kernel⟩
theorem side64to70 : RegionTag forest book 13 flagR c1302 64 6 := tagJoin side64to66 side66to70
theorem side60to70 : RegionTag forest book 13 flagR c1302 60 10 := tagJoin side60to64 side64to70
theorem side70to72 : RegionTag forest book 13 flagR c1302 70 2 := ⟨by decide +kernel⟩
theorem side72to76 : RegionTag forest book 13 flagR c1302 72 4 := ⟨by decide +kernel⟩
theorem side70to76 : RegionTag forest book 13 flagR c1302 70 6 := tagJoin side70to72 side72to76
theorem side76to78 : RegionTag forest book 13 flagR c1302 76 2 := ⟨by decide +kernel⟩
theorem side78to82 : RegionTag forest book 13 flagR c1302 78 4 := ⟨by decide +kernel⟩
theorem side76to82 : RegionTag forest book 13 flagR c1302 76 6 := tagJoin side76to78 side78to82
theorem side70to82 : RegionTag forest book 13 flagR c1302 70 12 := tagJoin side70to76 side76to82
theorem side60to82 : RegionTag forest book 13 flagR c1302 60 22 := tagJoin side60to70 side70to82
theorem side40to82 : RegionTag forest book 13 flagR c1302 40 42 := tagJoin side40to60 side60to82
theorem side0to82 : RegionTag forest book 13 flagR c1302 0 82 := tagJoin side0to40 side40to82
theorem side82to86 : RegionTag forest book 13 flagR c1302 82 4 := ⟨by decide +kernel⟩
theorem side86to88 : RegionTag forest book 13 flagR c1302 86 2 := ⟨by decide +kernel⟩
theorem side88to92 : RegionTag forest book 13 flagR c1302 88 4 := ⟨by decide +kernel⟩
theorem side86to92 : RegionTag forest book 13 flagR c1302 86 6 := tagJoin side86to88 side88to92
theorem side82to92 : RegionTag forest book 13 flagR c1302 82 10 := tagJoin side82to86 side86to92
theorem side92to96 : RegionTag forest book 13 flagR c1302 92 4 := ⟨by decide +kernel⟩
theorem side96to98 : RegionTag forest book 13 flagR c1302 96 2 := ⟨by decide +kernel⟩
theorem side98to102 : RegionTag forest book 13 flagR c1302 98 4 := ⟨by decide +kernel⟩
theorem side96to102 : RegionTag forest book 13 flagR c1302 96 6 := tagJoin side96to98 side98to102
theorem side92to102 : RegionTag forest book 13 flagR c1302 92 10 := tagJoin side92to96 side96to102
theorem side82to102 : RegionTag forest book 13 flagR c1302 82 20 := tagJoin side82to92 side92to102
theorem side102to106 : RegionTag forest book 13 flagR c1302 102 4 := ⟨by decide +kernel⟩
theorem side106to108 : RegionTag forest book 13 flagR c1302 106 2 := ⟨by decide +kernel⟩
theorem side108to112 : RegionTag forest book 13 flagR c1302 108 4 := ⟨by decide +kernel⟩
theorem side106to112 : RegionTag forest book 13 flagR c1302 106 6 := tagJoin side106to108 side108to112
theorem side102to112 : RegionTag forest book 13 flagR c1302 102 10 := tagJoin side102to106 side106to112
theorem side112to116 : RegionTag forest book 13 flagR c1302 112 4 := ⟨by decide +kernel⟩
theorem side116to118 : RegionTag forest book 13 flagR c1302 116 2 := ⟨by decide +kernel⟩
theorem side118to122 : RegionTag forest book 13 flagR c1302 118 4 := ⟨by decide +kernel⟩
theorem side116to122 : RegionTag forest book 13 flagR c1302 116 6 := tagJoin side116to118 side118to122
theorem side112to122 : RegionTag forest book 13 flagR c1302 112 10 := tagJoin side112to116 side116to122
theorem side102to122 : RegionTag forest book 13 flagR c1302 102 20 := tagJoin side102to112 side112to122
theorem side82to122 : RegionTag forest book 13 flagR c1302 82 40 := tagJoin side82to102 side102to122
theorem side122to126 : RegionTag forest book 13 flagR c1302 122 4 := ⟨by decide +kernel⟩
theorem side126to128 : RegionTag forest book 13 flagR c1302 126 2 := ⟨by decide +kernel⟩
theorem side128to132 : RegionTag forest book 13 flagR c1302 128 4 := ⟨by decide +kernel⟩
theorem side126to132 : RegionTag forest book 13 flagR c1302 126 6 := tagJoin side126to128 side128to132
theorem side122to132 : RegionTag forest book 13 flagR c1302 122 10 := tagJoin side122to126 side126to132
theorem side132to136 : RegionTag forest book 13 flagR c1302 132 4 := ⟨by decide +kernel⟩
theorem side136to138 : RegionTag forest book 13 flagR c1302 136 2 := ⟨by decide +kernel⟩
theorem side138to142 : RegionTag forest book 13 flagR c1302 138 4 := ⟨by decide +kernel⟩
theorem side136to142 : RegionTag forest book 13 flagR c1302 136 6 := tagJoin side136to138 side138to142
theorem side132to142 : RegionTag forest book 13 flagR c1302 132 10 := tagJoin side132to136 side136to142
theorem side122to142 : RegionTag forest book 13 flagR c1302 122 20 := tagJoin side122to132 side132to142
theorem side142to146 : RegionTag forest book 13 flagR c1302 142 4 := ⟨by decide +kernel⟩
theorem side146to148 : RegionTag forest book 13 flagR c1302 146 2 := ⟨by decide +kernel⟩
theorem side148to152 : RegionTag forest book 13 flagR c1302 148 4 := ⟨by decide +kernel⟩
theorem side146to152 : RegionTag forest book 13 flagR c1302 146 6 := tagJoin side146to148 side148to152
theorem side142to152 : RegionTag forest book 13 flagR c1302 142 10 := tagJoin side142to146 side146to152
theorem side152to154 : RegionTag forest book 13 flagR c1302 152 2 := ⟨by decide +kernel⟩
theorem side154to158 : RegionTag forest book 13 flagR c1302 154 4 := ⟨by decide +kernel⟩
theorem side152to158 : RegionTag forest book 13 flagR c1302 152 6 := tagJoin side152to154 side154to158
theorem side158to160 : RegionTag forest book 13 flagR c1302 158 2 := ⟨by decide +kernel⟩
theorem side160to164 : RegionTag forest book 13 flagR c1302 160 4 := ⟨by decide +kernel⟩
theorem side158to164 : RegionTag forest book 13 flagR c1302 158 6 := tagJoin side158to160 side160to164
theorem side152to164 : RegionTag forest book 13 flagR c1302 152 12 := tagJoin side152to158 side158to164
theorem side142to164 : RegionTag forest book 13 flagR c1302 142 22 := tagJoin side142to152 side152to164
theorem side122to164 : RegionTag forest book 13 flagR c1302 122 42 := tagJoin side122to142 side142to164
theorem side82to164 : RegionTag forest book 13 flagR c1302 82 82 := tagJoin side82to122 side122to164
theorem side0to164 : RegionTag forest book 13 flagR c1302 0 164 := tagJoin side0to82 side82to164
theorem side164to168 : RegionTag forest book 13 flagR c1302 164 4 := ⟨by decide +kernel⟩
theorem side168to170 : RegionTag forest book 13 flagR c1302 168 2 := ⟨by decide +kernel⟩
theorem side170to174 : RegionTag forest book 13 flagR c1302 170 4 := ⟨by decide +kernel⟩
theorem side168to174 : RegionTag forest book 13 flagR c1302 168 6 := tagJoin side168to170 side170to174
theorem side164to174 : RegionTag forest book 13 flagR c1302 164 10 := tagJoin side164to168 side168to174
theorem side174to178 : RegionTag forest book 13 flagR c1302 174 4 := ⟨by decide +kernel⟩
theorem side178to180 : RegionTag forest book 13 flagR c1302 178 2 := ⟨by decide +kernel⟩
theorem side180to184 : RegionTag forest book 13 flagR c1302 180 4 := ⟨by decide +kernel⟩
theorem side178to184 : RegionTag forest book 13 flagR c1302 178 6 := tagJoin side178to180 side180to184
theorem side174to184 : RegionTag forest book 13 flagR c1302 174 10 := tagJoin side174to178 side178to184
theorem side164to184 : RegionTag forest book 13 flagR c1302 164 20 := tagJoin side164to174 side174to184
theorem side184to188 : RegionTag forest book 13 flagR c1302 184 4 := ⟨by decide +kernel⟩
theorem side188to190 : RegionTag forest book 13 flagR c1302 188 2 := ⟨by decide +kernel⟩
theorem side190to194 : RegionTag forest book 13 flagR c1302 190 4 := ⟨by decide +kernel⟩
theorem side188to194 : RegionTag forest book 13 flagR c1302 188 6 := tagJoin side188to190 side190to194
theorem side184to194 : RegionTag forest book 13 flagR c1302 184 10 := tagJoin side184to188 side188to194
theorem side194to198 : RegionTag forest book 13 flagR c1302 194 4 := ⟨by decide +kernel⟩
theorem side198to200 : RegionTag forest book 13 flagR c1302 198 2 := ⟨by decide +kernel⟩
theorem side200to204 : RegionTag forest book 13 flagR c1302 200 4 := ⟨by decide +kernel⟩
theorem side198to204 : RegionTag forest book 13 flagR c1302 198 6 := tagJoin side198to200 side200to204
theorem side194to204 : RegionTag forest book 13 flagR c1302 194 10 := tagJoin side194to198 side198to204
theorem side184to204 : RegionTag forest book 13 flagR c1302 184 20 := tagJoin side184to194 side194to204
theorem side164to204 : RegionTag forest book 13 flagR c1302 164 40 := tagJoin side164to184 side184to204
theorem side204to208 : RegionTag forest book 13 flagR c1302 204 4 := ⟨by decide +kernel⟩
theorem side208to210 : RegionTag forest book 13 flagR c1302 208 2 := ⟨by decide +kernel⟩
theorem side210to214 : RegionTag forest book 13 flagR c1302 210 4 := ⟨by decide +kernel⟩
theorem side208to214 : RegionTag forest book 13 flagR c1302 208 6 := tagJoin side208to210 side210to214
theorem side204to214 : RegionTag forest book 13 flagR c1302 204 10 := tagJoin side204to208 side208to214
theorem side214to218 : RegionTag forest book 13 flagR c1302 214 4 := ⟨by decide +kernel⟩
theorem side218to220 : RegionTag forest book 13 flagR c1302 218 2 := ⟨by decide +kernel⟩
theorem side220to224 : RegionTag forest book 13 flagR c1302 220 4 := ⟨by decide +kernel⟩
theorem side218to224 : RegionTag forest book 13 flagR c1302 218 6 := tagJoin side218to220 side220to224
theorem side214to224 : RegionTag forest book 13 flagR c1302 214 10 := tagJoin side214to218 side218to224
theorem side204to224 : RegionTag forest book 13 flagR c1302 204 20 := tagJoin side204to214 side214to224
theorem side224to228 : RegionTag forest book 13 flagR c1302 224 4 := ⟨by decide +kernel⟩
theorem side228to230 : RegionTag forest book 13 flagR c1302 228 2 := ⟨by decide +kernel⟩
theorem side230to234 : RegionTag forest book 13 flagR c1302 230 4 := ⟨by decide +kernel⟩
theorem side228to234 : RegionTag forest book 13 flagR c1302 228 6 := tagJoin side228to230 side230to234
theorem side224to234 : RegionTag forest book 13 flagR c1302 224 10 := tagJoin side224to228 side228to234
theorem side234to236 : RegionTag forest book 13 flagR c1302 234 2 := ⟨by decide +kernel⟩
theorem side236to240 : RegionTag forest book 13 flagR c1302 236 4 := ⟨by decide +kernel⟩
theorem side234to240 : RegionTag forest book 13 flagR c1302 234 6 := tagJoin side234to236 side236to240
theorem side240to242 : RegionTag forest book 13 flagR c1302 240 2 := ⟨by decide +kernel⟩
theorem side242to246 : RegionTag forest book 13 flagR c1302 242 4 := ⟨by decide +kernel⟩
theorem side240to246 : RegionTag forest book 13 flagR c1302 240 6 := tagJoin side240to242 side242to246
theorem side234to246 : RegionTag forest book 13 flagR c1302 234 12 := tagJoin side234to240 side240to246
theorem side224to246 : RegionTag forest book 13 flagR c1302 224 22 := tagJoin side224to234 side234to246
theorem side204to246 : RegionTag forest book 13 flagR c1302 204 42 := tagJoin side204to224 side224to246
theorem side164to246 : RegionTag forest book 13 flagR c1302 164 82 := tagJoin side164to204 side204to246
theorem side246to250 : RegionTag forest book 13 flagR c1302 246 4 := ⟨by decide +kernel⟩
theorem side250to252 : RegionTag forest book 13 flagR c1302 250 2 := ⟨by decide +kernel⟩
theorem side252to256 : RegionTag forest book 13 flagR c1302 252 4 := ⟨by decide +kernel⟩
theorem side250to256 : RegionTag forest book 13 flagR c1302 250 6 := tagJoin side250to252 side252to256
theorem side246to256 : RegionTag forest book 13 flagR c1302 246 10 := tagJoin side246to250 side250to256
theorem side256to260 : RegionTag forest book 13 flagR c1302 256 4 := ⟨by decide +kernel⟩
theorem side260to262 : RegionTag forest book 13 flagR c1302 260 2 := ⟨by decide +kernel⟩
theorem side262to266 : RegionTag forest book 13 flagR c1302 262 4 := ⟨by decide +kernel⟩
theorem side260to266 : RegionTag forest book 13 flagR c1302 260 6 := tagJoin side260to262 side262to266
theorem side256to266 : RegionTag forest book 13 flagR c1302 256 10 := tagJoin side256to260 side260to266
theorem side246to266 : RegionTag forest book 13 flagR c1302 246 20 := tagJoin side246to256 side256to266
theorem side266to270 : RegionTag forest book 13 flagR c1302 266 4 := ⟨by decide +kernel⟩
theorem side270to272 : RegionTag forest book 13 flagR c1302 270 2 := ⟨by decide +kernel⟩
theorem side272to276 : RegionTag forest book 13 flagR c1302 272 4 := ⟨by decide +kernel⟩
theorem side270to276 : RegionTag forest book 13 flagR c1302 270 6 := tagJoin side270to272 side272to276
theorem side266to276 : RegionTag forest book 13 flagR c1302 266 10 := tagJoin side266to270 side270to276
theorem side276to280 : RegionTag forest book 13 flagR c1302 276 4 := ⟨by decide +kernel⟩
theorem side280to282 : RegionTag forest book 13 flagR c1302 280 2 := ⟨by decide +kernel⟩
theorem side282to286 : RegionTag forest book 13 flagR c1302 282 4 := ⟨by decide +kernel⟩
theorem side280to286 : RegionTag forest book 13 flagR c1302 280 6 := tagJoin side280to282 side282to286
theorem side276to286 : RegionTag forest book 13 flagR c1302 276 10 := tagJoin side276to280 side280to286
theorem side266to286 : RegionTag forest book 13 flagR c1302 266 20 := tagJoin side266to276 side276to286
theorem side246to286 : RegionTag forest book 13 flagR c1302 246 40 := tagJoin side246to266 side266to286
theorem side286to290 : RegionTag forest book 13 flagR c1302 286 4 := ⟨by decide +kernel⟩
theorem side290to292 : RegionTag forest book 13 flagR c1302 290 2 := ⟨by decide +kernel⟩
theorem side292to296 : RegionTag forest book 13 flagR c1302 292 4 := ⟨by decide +kernel⟩
theorem side290to296 : RegionTag forest book 13 flagR c1302 290 6 := tagJoin side290to292 side292to296
theorem side286to296 : RegionTag forest book 13 flagR c1302 286 10 := tagJoin side286to290 side290to296
theorem side296to300 : RegionTag forest book 13 flagR c1302 296 4 := ⟨by decide +kernel⟩
theorem side300to302 : RegionTag forest book 13 flagR c1302 300 2 := ⟨by decide +kernel⟩
theorem side302to306 : RegionTag forest book 13 flagR c1302 302 4 := ⟨by decide +kernel⟩
theorem side300to306 : RegionTag forest book 13 flagR c1302 300 6 := tagJoin side300to302 side302to306
theorem side296to306 : RegionTag forest book 13 flagR c1302 296 10 := tagJoin side296to300 side300to306
theorem side286to306 : RegionTag forest book 13 flagR c1302 286 20 := tagJoin side286to296 side296to306
theorem side306to310 : RegionTag forest book 13 flagR c1302 306 4 := ⟨by decide +kernel⟩
theorem side310to312 : RegionTag forest book 13 flagR c1302 310 2 := ⟨by decide +kernel⟩
theorem side312to316 : RegionTag forest book 13 flagR c1302 312 4 := ⟨by decide +kernel⟩
theorem side310to316 : RegionTag forest book 13 flagR c1302 310 6 := tagJoin side310to312 side312to316
theorem side306to316 : RegionTag forest book 13 flagR c1302 306 10 := tagJoin side306to310 side310to316
theorem side316to318 : RegionTag forest book 13 flagR c1302 316 2 := ⟨by decide +kernel⟩
theorem side318to322 : RegionTag forest book 13 flagR c1302 318 4 := ⟨by decide +kernel⟩
theorem side316to322 : RegionTag forest book 13 flagR c1302 316 6 := tagJoin side316to318 side318to322
theorem side322to324 : RegionTag forest book 13 flagR c1302 322 2 := ⟨by decide +kernel⟩
theorem side324to328 : RegionTag forest book 13 flagR c1302 324 4 := ⟨by decide +kernel⟩
theorem side322to328 : RegionTag forest book 13 flagR c1302 322 6 := tagJoin side322to324 side324to328
theorem side316to328 : RegionTag forest book 13 flagR c1302 316 12 := tagJoin side316to322 side322to328
theorem side306to328 : RegionTag forest book 13 flagR c1302 306 22 := tagJoin side306to316 side316to328
theorem side286to328 : RegionTag forest book 13 flagR c1302 286 42 := tagJoin side286to306 side306to328
theorem side246to328 : RegionTag forest book 13 flagR c1302 246 82 := tagJoin side246to286 side286to328
theorem side164to328 : RegionTag forest book 13 flagR c1302 164 164 := tagJoin side164to246 side246to328
theorem side0to328 : RegionTag forest book 13 flagR c1302 0 328 := tagJoin side0to164 side164to328

theorem complete : Complete forest book 13 paymentL paymentR flagL flagR c1302 :=
  tagFinish colsCount clean funds okforest side0to328

end EdenSeven.R13020
#print axioms EdenSeven.R13020.complete
