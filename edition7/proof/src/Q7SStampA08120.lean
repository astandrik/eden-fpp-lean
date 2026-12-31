import Q7STag
import Q7SForest08120
import Q7SRaw0812

namespace EdenSeven.R08120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

theorem colsCount : c0812.length = 308 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel

private theorem leafOk {p : Cut → Bool} {r : Cut} {n w : Nat} (v : p r = true) :
    LeftTag p (.piece n w r) := ⟨v⟩

private theorem firstBool {x y : Bool} : (x && y) = true → x = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.1
private theorem sndBool {x y : Bool} : (x && y) = true → y = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.2
private theorem train0 : ((leftPass book paymentL 8 flagL) item0 && ((leftPass book paymentL 8 flagL) item1 && ((leftPass book paymentL 8 flagL) item2 && ((leftPass book paymentL 8 flagL) item3 && ((leftPass book paymentL 8 flagL) item4 && ((leftPass book paymentL 8 flagL) item5 && ((leftPass book paymentL 8 flagL) item6 && ((leftPass book paymentL 8 flagL) item7 && ((leftPass book paymentL 8 flagL) item8 && ((leftPass book paymentL 8 flagL) item9)))))))))) = true := by decide +kernel
private theorem itemOk0 : (leftPass book paymentL 8 flagL) item0 = true := firstBool train0
private theorem itemOk1 : (leftPass book paymentL 8 flagL) item1 = true := firstBool (sndBool train0)
private theorem itemOk2 : (leftPass book paymentL 8 flagL) item2 = true := firstBool (sndBool (sndBool train0))
private theorem itemOk3 : (leftPass book paymentL 8 flagL) item3 = true := firstBool (sndBool (sndBool (sndBool train0)))
private theorem itemOk4 : (leftPass book paymentL 8 flagL) item4 = true := firstBool (sndBool (sndBool (sndBool (sndBool train0))))
private theorem itemOk5 : (leftPass book paymentL 8 flagL) item5 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))
private theorem itemOk6 : (leftPass book paymentL 8 flagL) item6 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))
private theorem itemOk7 : (leftPass book paymentL 8 flagL) item7 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))
private theorem itemOk8 : (leftPass book paymentL 8 flagL) item8 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))))
private theorem itemOk9 : (leftPass book paymentL 8 flagL) item9 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))))
private theorem train10 : ((leftPass book paymentL 8 flagL) item10 && ((leftPass book paymentL 8 flagL) item11 && ((leftPass book paymentL 8 flagL) item12 && ((leftPass book paymentL 8 flagL) item13 && ((leftPass book paymentL 8 flagL) item14 && ((leftPass book paymentL 8 flagL) item15 && ((leftPass book paymentL 8 flagL) item16 && ((leftPass book paymentL 8 flagL) item17 && ((leftPass book paymentL 8 flagL) item18 && ((leftPass book paymentL 8 flagL) item19)))))))))) = true := by decide +kernel
private theorem itemOk10 : (leftPass book paymentL 8 flagL) item10 = true := firstBool train10
private theorem itemOk11 : (leftPass book paymentL 8 flagL) item11 = true := firstBool (sndBool train10)
private theorem itemOk12 : (leftPass book paymentL 8 flagL) item12 = true := firstBool (sndBool (sndBool train10))
private theorem itemOk13 : (leftPass book paymentL 8 flagL) item13 = true := firstBool (sndBool (sndBool (sndBool train10)))
private theorem itemOk14 : (leftPass book paymentL 8 flagL) item14 = true := firstBool (sndBool (sndBool (sndBool (sndBool train10))))
private theorem itemOk15 : (leftPass book paymentL 8 flagL) item15 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))
private theorem itemOk16 : (leftPass book paymentL 8 flagL) item16 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))
private theorem itemOk17 : (leftPass book paymentL 8 flagL) item17 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))
private theorem itemOk18 : (leftPass book paymentL 8 flagL) item18 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))))
private theorem itemOk19 : (leftPass book paymentL 8 flagL) item19 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))))
private theorem train20 : ((leftPass book paymentL 8 flagL) item20 && ((leftPass book paymentL 8 flagL) item21 && ((leftPass book paymentL 8 flagL) item22 && ((leftPass book paymentL 8 flagL) item23 && ((leftPass book paymentL 8 flagL) item24 && ((leftPass book paymentL 8 flagL) item25 && ((leftPass book paymentL 8 flagL) item26 && ((leftPass book paymentL 8 flagL) item27 && ((leftPass book paymentL 8 flagL) item28 && ((leftPass book paymentL 8 flagL) item29)))))))))) = true := by decide +kernel
private theorem itemOk20 : (leftPass book paymentL 8 flagL) item20 = true := firstBool train20
private theorem itemOk21 : (leftPass book paymentL 8 flagL) item21 = true := firstBool (sndBool train20)
private theorem itemOk22 : (leftPass book paymentL 8 flagL) item22 = true := firstBool (sndBool (sndBool train20))
private theorem itemOk23 : (leftPass book paymentL 8 flagL) item23 = true := firstBool (sndBool (sndBool (sndBool train20)))
private theorem itemOk24 : (leftPass book paymentL 8 flagL) item24 = true := firstBool (sndBool (sndBool (sndBool (sndBool train20))))
private theorem itemOk25 : (leftPass book paymentL 8 flagL) item25 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))
private theorem itemOk26 : (leftPass book paymentL 8 flagL) item26 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))
private theorem itemOk27 : (leftPass book paymentL 8 flagL) item27 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))
private theorem itemOk28 : (leftPass book paymentL 8 flagL) item28 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))))
private theorem itemOk29 : (leftPass book paymentL 8 flagL) item29 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))))
private theorem train30 : ((leftPass book paymentL 8 flagL) item30 && ((leftPass book paymentL 8 flagL) item31 && ((leftPass book paymentL 8 flagL) item32 && ((leftPass book paymentL 8 flagL) item33 && ((leftPass book paymentL 8 flagL) item34 && ((leftPass book paymentL 8 flagL) item35 && ((leftPass book paymentL 8 flagL) item36 && ((leftPass book paymentL 8 flagL) item37 && ((leftPass book paymentL 8 flagL) item38 && ((leftPass book paymentL 8 flagL) item39)))))))))) = true := by decide +kernel
private theorem itemOk30 : (leftPass book paymentL 8 flagL) item30 = true := firstBool train30
private theorem itemOk31 : (leftPass book paymentL 8 flagL) item31 = true := firstBool (sndBool train30)
private theorem itemOk32 : (leftPass book paymentL 8 flagL) item32 = true := firstBool (sndBool (sndBool train30))
private theorem itemOk33 : (leftPass book paymentL 8 flagL) item33 = true := firstBool (sndBool (sndBool (sndBool train30)))
private theorem itemOk34 : (leftPass book paymentL 8 flagL) item34 = true := firstBool (sndBool (sndBool (sndBool (sndBool train30))))
private theorem itemOk35 : (leftPass book paymentL 8 flagL) item35 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))
private theorem itemOk36 : (leftPass book paymentL 8 flagL) item36 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))
private theorem itemOk37 : (leftPass book paymentL 8 flagL) item37 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))
private theorem itemOk38 : (leftPass book paymentL 8 flagL) item38 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))))
private theorem itemOk39 : (leftPass book paymentL 8 flagL) item39 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))))
private theorem train40 : ((leftPass book paymentL 8 flagL) item40 && ((leftPass book paymentL 8 flagL) item41 && ((leftPass book paymentL 8 flagL) item42 && ((leftPass book paymentL 8 flagL) item43 && ((leftPass book paymentL 8 flagL) item44 && ((leftPass book paymentL 8 flagL) item45 && ((leftPass book paymentL 8 flagL) item46 && ((leftPass book paymentL 8 flagL) item47 && ((leftPass book paymentL 8 flagL) item48 && ((leftPass book paymentL 8 flagL) item49)))))))))) = true := by decide +kernel
private theorem itemOk40 : (leftPass book paymentL 8 flagL) item40 = true := firstBool train40
private theorem itemOk41 : (leftPass book paymentL 8 flagL) item41 = true := firstBool (sndBool train40)
private theorem itemOk42 : (leftPass book paymentL 8 flagL) item42 = true := firstBool (sndBool (sndBool train40))
private theorem itemOk43 : (leftPass book paymentL 8 flagL) item43 = true := firstBool (sndBool (sndBool (sndBool train40)))
private theorem itemOk44 : (leftPass book paymentL 8 flagL) item44 = true := firstBool (sndBool (sndBool (sndBool (sndBool train40))))
private theorem itemOk45 : (leftPass book paymentL 8 flagL) item45 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))
private theorem itemOk46 : (leftPass book paymentL 8 flagL) item46 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))
private theorem itemOk47 : (leftPass book paymentL 8 flagL) item47 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))
private theorem itemOk48 : (leftPass book paymentL 8 flagL) item48 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))))
private theorem itemOk49 : (leftPass book paymentL 8 flagL) item49 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))))
private theorem train50 : ((leftPass book paymentL 8 flagL) item50 && ((leftPass book paymentL 8 flagL) item51 && ((leftPass book paymentL 8 flagL) item52 && ((leftPass book paymentL 8 flagL) item53 && ((leftPass book paymentL 8 flagL) item54 && ((leftPass book paymentL 8 flagL) item55 && ((leftPass book paymentL 8 flagL) item56 && ((leftPass book paymentL 8 flagL) item57 && ((leftPass book paymentL 8 flagL) item58 && ((leftPass book paymentL 8 flagL) item59)))))))))) = true := by decide +kernel
private theorem itemOk50 : (leftPass book paymentL 8 flagL) item50 = true := firstBool train50
private theorem itemOk51 : (leftPass book paymentL 8 flagL) item51 = true := firstBool (sndBool train50)
private theorem itemOk52 : (leftPass book paymentL 8 flagL) item52 = true := firstBool (sndBool (sndBool train50))
private theorem itemOk53 : (leftPass book paymentL 8 flagL) item53 = true := firstBool (sndBool (sndBool (sndBool train50)))
private theorem itemOk54 : (leftPass book paymentL 8 flagL) item54 = true := firstBool (sndBool (sndBool (sndBool (sndBool train50))))
private theorem itemOk55 : (leftPass book paymentL 8 flagL) item55 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))
private theorem itemOk56 : (leftPass book paymentL 8 flagL) item56 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))
private theorem itemOk57 : (leftPass book paymentL 8 flagL) item57 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))
private theorem itemOk58 : (leftPass book paymentL 8 flagL) item58 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))))
private theorem itemOk59 : (leftPass book paymentL 8 flagL) item59 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))))
private theorem train60 : ((leftPass book paymentL 8 flagL) item60 && ((leftPass book paymentL 8 flagL) item61 && ((leftPass book paymentL 8 flagL) item62 && ((leftPass book paymentL 8 flagL) item63 && ((leftPass book paymentL 8 flagL) item64 && ((leftPass book paymentL 8 flagL) item65 && ((leftPass book paymentL 8 flagL) item66 && ((leftPass book paymentL 8 flagL) item67 && ((leftPass book paymentL 8 flagL) item68 && ((leftPass book paymentL 8 flagL) item69)))))))))) = true := by decide +kernel
private theorem itemOk60 : (leftPass book paymentL 8 flagL) item60 = true := firstBool train60
private theorem itemOk61 : (leftPass book paymentL 8 flagL) item61 = true := firstBool (sndBool train60)
private theorem itemOk62 : (leftPass book paymentL 8 flagL) item62 = true := firstBool (sndBool (sndBool train60))
private theorem itemOk63 : (leftPass book paymentL 8 flagL) item63 = true := firstBool (sndBool (sndBool (sndBool train60)))
private theorem itemOk64 : (leftPass book paymentL 8 flagL) item64 = true := firstBool (sndBool (sndBool (sndBool (sndBool train60))))
private theorem itemOk65 : (leftPass book paymentL 8 flagL) item65 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))
private theorem itemOk66 : (leftPass book paymentL 8 flagL) item66 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))
private theorem itemOk67 : (leftPass book paymentL 8 flagL) item67 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))
private theorem itemOk68 : (leftPass book paymentL 8 flagL) item68 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))))
private theorem itemOk69 : (leftPass book paymentL 8 flagL) item69 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))))
private theorem train70 : ((leftPass book paymentL 8 flagL) item70 && ((leftPass book paymentL 8 flagL) item71 && ((leftPass book paymentL 8 flagL) item72 && ((leftPass book paymentL 8 flagL) item73 && ((leftPass book paymentL 8 flagL) item74 && ((leftPass book paymentL 8 flagL) item75 && ((leftPass book paymentL 8 flagL) item76 && ((leftPass book paymentL 8 flagL) item77 && ((leftPass book paymentL 8 flagL) item78 && ((leftPass book paymentL 8 flagL) item79)))))))))) = true := by decide +kernel
private theorem itemOk70 : (leftPass book paymentL 8 flagL) item70 = true := firstBool train70
private theorem itemOk71 : (leftPass book paymentL 8 flagL) item71 = true := firstBool (sndBool train70)
private theorem itemOk72 : (leftPass book paymentL 8 flagL) item72 = true := firstBool (sndBool (sndBool train70))
private theorem itemOk73 : (leftPass book paymentL 8 flagL) item73 = true := firstBool (sndBool (sndBool (sndBool train70)))
private theorem itemOk74 : (leftPass book paymentL 8 flagL) item74 = true := firstBool (sndBool (sndBool (sndBool (sndBool train70))))
private theorem itemOk75 : (leftPass book paymentL 8 flagL) item75 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))
private theorem itemOk76 : (leftPass book paymentL 8 flagL) item76 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))
private theorem itemOk77 : (leftPass book paymentL 8 flagL) item77 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))
private theorem itemOk78 : (leftPass book paymentL 8 flagL) item78 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))))
private theorem itemOk79 : (leftPass book paymentL 8 flagL) item79 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))))
private theorem train80 : ((leftPass book paymentL 8 flagL) item80 && ((leftPass book paymentL 8 flagL) item81 && ((leftPass book paymentL 8 flagL) item82 && ((leftPass book paymentL 8 flagL) item83 && ((leftPass book paymentL 8 flagL) item84 && ((leftPass book paymentL 8 flagL) item85 && ((leftPass book paymentL 8 flagL) item86 && ((leftPass book paymentL 8 flagL) item87 && ((leftPass book paymentL 8 flagL) item88 && ((leftPass book paymentL 8 flagL) item89)))))))))) = true := by decide +kernel
private theorem itemOk80 : (leftPass book paymentL 8 flagL) item80 = true := firstBool train80
private theorem itemOk81 : (leftPass book paymentL 8 flagL) item81 = true := firstBool (sndBool train80)
private theorem itemOk82 : (leftPass book paymentL 8 flagL) item82 = true := firstBool (sndBool (sndBool train80))
private theorem itemOk83 : (leftPass book paymentL 8 flagL) item83 = true := firstBool (sndBool (sndBool (sndBool train80)))
private theorem itemOk84 : (leftPass book paymentL 8 flagL) item84 = true := firstBool (sndBool (sndBool (sndBool (sndBool train80))))
private theorem itemOk85 : (leftPass book paymentL 8 flagL) item85 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))
private theorem itemOk86 : (leftPass book paymentL 8 flagL) item86 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))
private theorem itemOk87 : (leftPass book paymentL 8 flagL) item87 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))
private theorem itemOk88 : (leftPass book paymentL 8 flagL) item88 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))))
private theorem itemOk89 : (leftPass book paymentL 8 flagL) item89 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))))
private theorem train90 : ((leftPass book paymentL 8 flagL) item90 && ((leftPass book paymentL 8 flagL) item91 && ((leftPass book paymentL 8 flagL) item92 && ((leftPass book paymentL 8 flagL) item93 && ((leftPass book paymentL 8 flagL) item94))))) = true := by decide +kernel
private theorem itemOk90 : (leftPass book paymentL 8 flagL) item90 = true := firstBool train90
private theorem itemOk91 : (leftPass book paymentL 8 flagL) item91 = true := firstBool (sndBool train90)
private theorem itemOk92 : (leftPass book paymentL 8 flagL) item92 = true := firstBool (sndBool (sndBool train90))
private theorem itemOk93 : (leftPass book paymentL 8 flagL) item93 = true := firstBool (sndBool (sndBool (sndBool train90)))
private theorem itemOk94 : (leftPass book paymentL 8 flagL) item94 = true := (sndBool (sndBool (sndBool (sndBool train90))))
theorem okbranch52 : LeftTag (leftPass book paymentL 8 flagL) branch52 := (tagTree (k:=5) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item91 7239 p5 itemOk91) (@leafOk (leftPass book paymentL 8 flagL) item92 6623 p9 itemOk92)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item83 7239 p5 itemOk83) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item80 6007 p12 itemOk80) (@leafOk (leftPass book paymentL 8 flagL) item79 7239 p5 itemOk79)))) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item63 7860 p40 itemOk63) (@leafOk (leftPass book paymentL 8 flagL) item6 6623 p9 itemOk6)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item67 8478 p48 itemOk67) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item48 6623 p9 itemOk48) (@leafOk (leftPass book paymentL 8 flagL) item57 5391 p51 itemOk57)))))
theorem okbranch200 : LeftTag (leftPass book paymentL 8 flagL) branch200 := (tagTree (k:=9) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item77 7239 p74 itemOk77) (@leafOk (leftPass book paymentL 8 flagL) item61 5391 p51 itemOk61)) (tagTree (k:=5) (@leafOk (leftPass book paymentL 8 flagL) item78 7240 p89 itemOk78) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item52 6323 p105 itemOk52) (@leafOk (leftPass book paymentL 8 flagL) item62 6623 p112 itemOk62)))) (tagTree (k:=5534) (tagTree (k:=8) (@leafOk (leftPass book paymentL 8 flagL) item68 6627 p139 itemOk68) (tagTree (k:=3699) (@leafOk (leftPass book paymentL 8 flagL) item38 4161 p175 itemOk38) (@leafOk (leftPass book paymentL 8 flagL) item37 2924 p190 itemOk37))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item58 1079 p76 itemOk58) (tagTree (k:=607) (@leafOk (leftPass book paymentL 8 flagL) item65 2928 p198 itemOk65) (@leafOk (leftPass book paymentL 8 flagL) item81 1695 p3 itemOk81)))))
theorem okbranch201 : LeftTag (leftPass book paymentL 8 flagL) branch201 := (tagTree (k:=11) okbranch52 okbranch200)
theorem okbranch274 : LeftTag (leftPass book paymentL 8 flagL) branch274 := (tagTree (k:=754) (tagTree (k:=146) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item51 1677 p203 itemOk51) (@leafOk (leftPass book paymentL 8 flagL) item19 3549 p232 itemOk19)) (tagTree (k:=445) (@leafOk (leftPass book paymentL 8 flagL) item53 3385 p255 itemOk53) (tagTree (k:=9) (@leafOk (leftPass book paymentL 8 flagL) item94 1695 p258 itemOk94) (@leafOk (leftPass book paymentL 8 flagL) item61 2160 p262 itemOk61)))) (tagTree (k:=463) (tagTree (k:=454) (@leafOk (leftPass book paymentL 8 flagL) item60 1 1 itemOk60) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item90 1079 p76 itemOk90) (@leafOk (leftPass book paymentL 8 flagL) item73 1080 p263 itemOk73))) (tagTree (k:=608) (@leafOk (leftPass book paymentL 8 flagL) item76 1080 p270 itemOk76) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item82 463 p41 itemOk82) (@leafOk (leftPass book paymentL 8 flagL) item75 463 p41 itemOk75)))))
theorem okbranch298 : LeftTag (leftPass book paymentL 8 flagL) branch298 := (tagTree (k:=613) (tagTree (k:=9) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item60 463 p41 itemOk60) (@leafOk (leftPass book paymentL 8 flagL) item50 1703 p284 itemOk50)) (tagTree (k:=305) (@leafOk (leftPass book paymentL 8 flagL) item66 463 p41 itemOk66) (tagTree (k:=298) (@leafOk (leftPass book paymentL 8 flagL) item74 763 p286 itemOk74) (@leafOk (leftPass book paymentL 8 flagL) item93 463 p41 itemOk93)))) (tagTree (k:=154) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item86 463 p287 itemOk86) (tagTree (k:=5) (@leafOk (leftPass book paymentL 8 flagL) item56 463 p41 itemOk56) (@leafOk (leftPass book paymentL 8 flagL) item47 1231 p293 itemOk47))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item85 1 1 itemOk85) (tagTree (k:=151) (@leafOk (leftPass book paymentL 8 flagL) item59 309 p1 itemOk59) (@leafOk (leftPass book paymentL 8 flagL) item84 1 1 itemOk84)))))
theorem okbranch299 : LeftTag (leftPass book paymentL 8 flagL) branch299 := (tagTree (k:=1828) okbranch274 okbranch298)
theorem okbranch300 : LeftTag (leftPass book paymentL 8 flagL) branch300 := (tagTree (k:=6186) okbranch201 okbranch299)
theorem okbranch311 : LeftTag (leftPass book paymentL 8 flagL) branch311 := (tagTree (k:=9) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item89 463 p199 itemOk89) (@leafOk (leftPass book paymentL 8 flagL) item64 1079 p76 itemOk64)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item55 463 p41 itemOk55) (tagTree (k:=5) (@leafOk (leftPass book paymentL 8 flagL) item2 463 p41 itemOk2) (@leafOk (leftPass book paymentL 8 flagL) item43 1089 p294 itemOk43)))) (tagTree (k:=610) (tagTree (k:=145) (@leafOk (leftPass book paymentL 8 flagL) item49 459 p295 itemOk49) (tagTree (k:=464) (@leafOk (leftPass book paymentL 8 flagL) item88 1 1 itemOk88) (@leafOk (leftPass book paymentL 8 flagL) item54 1079 p76 itemOk54))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item1 463 p41 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item5 463 p41 itemOk5) (@leafOk (leftPass book paymentL 8 flagL) item39 1089 p303 itemOk39)))))
theorem okbranch444 : LeftTag (leftPass book paymentL 8 flagL) branch444 := (tagTree (k:=22) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item44 466 p304 itemOk44) (@leafOk (leftPass book paymentL 8 flagL) item42 464 p308 itemOk42)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item36 1081 p314 itemOk36) (tagTree (k:=17) (@leafOk (leftPass book paymentL 8 flagL) item46 467 p317 itemOk46) (@leafOk (leftPass book paymentL 8 flagL) item18 2304 p332 itemOk18)))) (tagTree (k:=590) (tagTree (k:=130) (@leafOk (leftPass book paymentL 8 flagL) item17 5397 p434 itemOk17) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item45 311 p320 itemOk45) (@leafOk (leftPass book paymentL 8 flagL) item41 771 p435 itemOk41))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item0 1079 p76 itemOk0) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item4 463 p41 itemOk4) (@leafOk (leftPass book paymentL 8 flagL) item10 463 p41 itemOk10)))))
theorem okbranch445 : LeftTag (leftPass book paymentL 8 flagL) branch445 := (tagTree (k:=623) okbranch311 okbranch444)
theorem okbranch495 : LeftTag (leftPass book paymentL 8 flagL) branch495 := (tagTree (k:=614) (tagTree (k:=611) (tagTree (k:=459) (@leafOk (leftPass book paymentL 8 flagL) item29 2310 p444 itemOk29) (@leafOk (leftPass book paymentL 8 flagL) item40 1 1 itemOk40)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item3 1079 p76 itemOk3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item8 1695 p447 itemOk8) (@leafOk (leftPass book paymentL 8 flagL) item13 2157 p450 itemOk13)))) (tagTree (k:=152) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item31 463 p287 itemOk31) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item26 4158 p458 itemOk26) (@leafOk (leftPass book paymentL 8 flagL) item23 4777 p483 itemOk23))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item9 309 p99 itemOk9) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item34 771 p484 itemOk34) (@leafOk (leftPass book paymentL 8 flagL) item28 925 p42 itemOk28)))))
theorem okbranch518 : LeftTag (leftPass book paymentL 8 flagL) branch518 := (tagTree (k:=614) (tagTree (k:=312) (tagTree (k:=308) (@leafOk (leftPass book paymentL 8 flagL) item35 1 1 itemOk35) (@leafOk (leftPass book paymentL 8 flagL) item32 1849 p487 itemOk32)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item25 4159 p504 itemOk25) (tagTree (k:=23) (@leafOk (leftPass book paymentL 8 flagL) item21 4159 p505 itemOk21) (@leafOk (leftPass book paymentL 8 flagL) item16 3543 p4 itemOk16)))) (tagTree (k:=340) (tagTree (k:=309) (@leafOk (leftPass book paymentL 8 flagL) item7 617 p485 itemOk7) (tagTree (k:=8) (@leafOk (leftPass book paymentL 8 flagL) item12 617 p485 itemOk12) (@leafOk (leftPass book paymentL 8 flagL) item20 3543 p4 itemOk20))) (tagTree (k:=124) (@leafOk (leftPass book paymentL 8 flagL) item15 2311 p506 itemOk15) (tagTree (k:=307) (@leafOk (leftPass book paymentL 8 flagL) item35 155 p0 itemOk35) (@leafOk (leftPass book paymentL 8 flagL) item11 617 p485 itemOk11)))))
theorem okbranch519 : LeftTag (leftPass book paymentL 8 flagL) branch519 := (tagTree (k:=922) okbranch495 okbranch518)
theorem okbranch520 : LeftTag (leftPass book paymentL 8 flagL) branch520 := (tagTree (k:=1241) okbranch445 okbranch519)
theorem okbranch521 : LeftTag (leftPass book paymentL 8 flagL) branch521 := (tagTree (k:=9243) okbranch300 okbranch520)
theorem okbranch528 : LeftTag (leftPass book paymentL 8 flagL) branch528 := (tagTree (k:=2630) (tagTree (k:=308) (tagTree (k:=155) (@leafOk (leftPass book paymentL 8 flagL) item30 1233 p486 itemOk30) (@leafOk (leftPass book paymentL 8 flagL) item27 1695 p3 itemOk27)) (tagTree (k:=2315) (@leafOk (leftPass book paymentL 8 flagL) item33 771 p507 itemOk33) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item24 463 p41 itemOk24) (@leafOk (leftPass book paymentL 8 flagL) item22 465 p229 itemOk22)))) (tagTree (k:=6756) (tagTree (k:=6754) (@leafOk (leftPass book paymentL 8 flagL) item14 479 p512 itemOk14) (@leafOk (leftPass book paymentL 8 flagL) item91 1079 p76 itemOk91)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item90 1695 p3 itemOk90) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item81 1695 p3 itemOk81) (@leafOk (leftPass book paymentL 8 flagL) item79 1079 p76 itemOk79)))))
theorem okbranch600 : LeftTag (leftPass book paymentL 8 flagL) branch600 := (tagTree (k:=6) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item63 2317 p521 itemOk63) (@leafOk (leftPass book paymentL 8 flagL) item51 1697 p530 itemOk51)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item67 2318 p541 itemOk67) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item48 2330 p544 itemOk48) (@leafOk (leftPass book paymentL 8 flagL) item58 1088 p546 itemOk58)))) (tagTree (k:=7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item77 617 p548 itemOk77) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item65 2312 p553 itemOk65) (@leafOk (leftPass book paymentL 8 flagL) item78 463 p41 itemOk78))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item53 3532 p573 itemOk53) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item62 1378 p583 itemOk62) (@leafOk (leftPass book paymentL 8 flagL) item68 309 p99 itemOk68)))))
theorem okbranch601 : LeftTag (leftPass book paymentL 8 flagL) branch601 := (tagTree (k:=9389) okbranch528 okbranch600)
theorem okbranch650 : LeftTag (leftPass book paymentL 8 flagL) branch650 := (tagTree (k:=1204) (tagTree (k:=138) (tagTree (k:=136) (@leafOk (leftPass book paymentL 8 flagL) item19 3550 p609 itemOk19) (@leafOk (leftPass book paymentL 8 flagL) item52 625 p611 itemOk52)) (tagTree (k:=455) (@leafOk (leftPass book paymentL 8 flagL) item61 2620 p625 itemOk61) (tagTree (k:=155) (@leafOk (leftPass book paymentL 8 flagL) item60 1079 p629 itemOk60) (@leafOk (leftPass book paymentL 8 flagL) item6 1 1 itemOk6)))) (tagTree (k:=11) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item94 1080 p263 itemOk94) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item69 463 p41 itemOk69) (@leafOk (leftPass book paymentL 8 flagL) item56 1 1 itemOk56))) (tagTree (k:=15) (@leafOk (leftPass book paymentL 8 flagL) item76 1080 p631 itemOk76) (tagTree (k:=593) (@leafOk (leftPass book paymentL 8 flagL) item49 309 p99 itemOk49) (@leafOk (leftPass book paymentL 8 flagL) item87 309 p99 itemOk87)))))
theorem okbranch662 : LeftTag (leftPass book paymentL 8 flagL) branch662 := (tagTree (k:=155) (tagTree (k:=5) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item75 309 p99 itemOk75) (@leafOk (leftPass book paymentL 8 flagL) item71 1 1 itemOk71)) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item50 1703 p640 itemOk50) (tagTree (k:=142) (@leafOk (leftPass book paymentL 8 flagL) item66 463 p41 itemOk66) (@leafOk (leftPass book paymentL 8 flagL) item82 309 p99 itemOk82)))) (tagTree (k:=459) (tagTree (k:=7) (@leafOk (leftPass book paymentL 8 flagL) item70 155 p0 itemOk70) (tagTree (k:=301) (@leafOk (leftPass book paymentL 8 flagL) item74 917 p642 itemOk74) (@leafOk (leftPass book paymentL 8 flagL) item72 1 1 itemOk72))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item93 463 p41 itemOk93) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item56 463 p41 itemOk56) (@leafOk (leftPass book paymentL 8 flagL) item59 463 p41 itemOk59)))))
theorem okbranch663 : LeftTag (leftPass book paymentL 8 flagL) branch663 := (tagTree (k:=1824) okbranch650 okbranch662)
theorem okbranch664 : LeftTag (leftPass book paymentL 8 flagL) branch664 := (tagTree (k:=9412) okbranch601 okbranch663)
theorem okbranch684 : LeftTag (leftPass book paymentL 8 flagL) branch684 := (tagTree (k:=617) (tagTree (k:=609) (tagTree (k:=18) (@leafOk (leftPass book paymentL 8 flagL) item47 1080 p647 itemOk47) (@leafOk (leftPass book paymentL 8 flagL) item39 2302 p657 itemOk39)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item89 463 p287 itemOk89) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item55 463 p41 itemOk55) (@leafOk (leftPass book paymentL 8 flagL) item2 463 p41 itemOk2)))) (tagTree (k:=609) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item43 1094 p661 itemOk43) (tagTree (k:=145) (@leafOk (leftPass book paymentL 8 flagL) item49 309 p1 itemOk49) (@leafOk (leftPass book paymentL 8 flagL) item88 155 p0 itemOk88))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item64 463 p41 itemOk64) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item1 463 p41 itemOk1) (@leafOk (leftPass book paymentL 8 flagL) item5 463 p41 itemOk5)))))
theorem okbranch795 : LeftTag (leftPass book paymentL 8 flagL) branch795 := (tagTree (k:=23) (tagTree (k:=3) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item45 463 p41 itemOk45) (@leafOk (leftPass book paymentL 8 flagL) item46 471 p668 itemOk46)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item42 463 p670 itemOk42) (tagTree (k:=10) (@leafOk (leftPass book paymentL 8 flagL) item44 463 p41 itemOk44) (@leafOk (leftPass book paymentL 8 flagL) item18 2311 p686 itemOk18)))) (tagTree (k:=590) (tagTree (k:=132) (@leafOk (leftPass book paymentL 8 flagL) item17 5398 p769 itemOk17) (tagTree (k:=157) (@leafOk (leftPass book paymentL 8 flagL) item41 771 p435 itemOk41) (@leafOk (leftPass book paymentL 8 flagL) item36 770 p771 itemOk36))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item54 463 p41 itemOk54) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item4 463 p41 itemOk4) (@leafOk (leftPass book paymentL 8 flagL) item10 463 p41 itemOk10)))))
theorem okbranch796 : LeftTag (leftPass book paymentL 8 flagL) branch796 := (tagTree (k:=1230) okbranch684 okbranch795)
theorem okbranch821 : LeftTag (leftPass book paymentL 8 flagL) branch821 := (tagTree (k:=614) (tagTree (k:=610) (tagTree (k:=459) (@leafOk (leftPass book paymentL 8 flagL) item29 1082 p773 itemOk29) (@leafOk (leftPass book paymentL 8 flagL) item40 1 1 itemOk40)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item0 463 p41 itemOk0) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item8 1 1 itemOk8) (@leafOk (leftPass book paymentL 8 flagL) item13 2157 p776 itemOk13)))) (tagTree (k:=6) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item34 925 p777 itemOk34) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item28 1079 p76 itemOk28) (@leafOk (leftPass book paymentL 8 flagL) item26 4158 p781 itemOk26))) (tagTree (k:=146) (@leafOk (leftPass book paymentL 8 flagL) item23 4777 p795 itemOk23) (tagTree (k:=310) (@leafOk (leftPass book paymentL 8 flagL) item9 309 p1 itemOk9) (@leafOk (leftPass book paymentL 8 flagL) item31 1 1 itemOk31)))))
theorem okbranch848 : LeftTag (leftPass book paymentL 8 flagL) branch848 := (tagTree (k:=617) (tagTree (k:=7) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item3 463 p41 itemOk3) (@leafOk (leftPass book paymentL 8 flagL) item32 617 p448 itemOk32)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item25 4158 p807 itemOk25) (tagTree (k:=23) (@leafOk (leftPass book paymentL 8 flagL) item21 4159 p810 itemOk21) (@leafOk (leftPass book paymentL 8 flagL) item16 3543 p814 itemOk16)))) (tagTree (k:=29) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item8 463 p267 itemOk8) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item27 2311 p818 itemOk27) (@leafOk (leftPass book paymentL 8 flagL) item20 3543 p4 itemOk20))) (tagTree (k:=127) (@leafOk (leftPass book paymentL 8 flagL) item14 465 p821 itemOk14) (tagTree (k:=152) (@leafOk (leftPass book paymentL 8 flagL) item35 155 p0 itemOk35) (@leafOk (leftPass book paymentL 8 flagL) item7 1 1 itemOk7)))))
theorem okbranch849 : LeftTag (leftPass book paymentL 8 flagL) branch849 := (tagTree (k:=1227) okbranch821 okbranch848)
theorem okbranch850 : LeftTag (leftPass book paymentL 8 flagL) branch850 := (tagTree (k:=1850) okbranch796 okbranch849)
theorem okbranch851 : LeftTag (leftPass book paymentL 8 flagL) branch851 := (tagTree (k:=11858) okbranch664 okbranch850)
theorem okbranch852 : LeftTag (leftPass book paymentL 8 flagL) branch852 := (tagTree (k:=12792) okbranch521 okbranch851)
theorem okbranch853 : LeftTag (leftPass book paymentL 8 flagL) branch853 := (tagTree (k:=924) (tagTree (k:=184) (tagTree (k:=153) (@leafOk (leftPass book paymentL 8 flagL) item30 1 1 itemOk30) (@leafOk (leftPass book paymentL 8 flagL) item12 1 1 itemOk12)) (tagTree (k:=431) (@leafOk (leftPass book paymentL 8 flagL) item15 2311 p506 itemOk15) (tagTree (k:=155) (@leafOk (leftPass book paymentL 8 flagL) item11 1 1 itemOk11) (@leafOk (leftPass book paymentL 8 flagL) item32 1 1 itemOk32)))) (tagTree (k:=1699) (tagTree (k:=308) (@leafOk (leftPass book paymentL 8 flagL) item33 155 p0 itemOk33) (@leafOk (leftPass book paymentL 8 flagL) item30 1 1 itemOk30)) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item24 463 p41 itemOk24) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item22 465 p229 itemOk22) (@leafOk (leftPass book paymentL 8 flagL) item14 479 p512 itemOk14)))))
theorem okbranch864 : LeftTag (leftPass book paymentL 8 flagL) branch864 := (tagTree (k:=7) (tagTree (k:=4) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item91 1079 p76 itemOk91) (@leafOk (leftPass book paymentL 8 flagL) item81 1695 p3 itemOk81)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item79 1079 p76 itemOk79) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item63 2317 p827 itemOk63) (@leafOk (leftPass book paymentL 8 flagL) item51 1697 p530 itemOk51)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item67 2318 p831 itemOk67) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item48 2330 p544 itemOk48) (@leafOk (leftPass book paymentL 8 flagL) item58 1088 p546 itemOk58))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item77 617 p548 itemOk77) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item65 2312 p553 itemOk65) (@leafOk (leftPass book paymentL 8 flagL) item78 463 p41 itemOk78)))))
theorem okbranch865 : LeftTag (leftPass book paymentL 8 flagL) branch865 := (tagTree (k:=9384) okbranch853 okbranch864)
theorem okbranch916 : LeftTag (leftPass book paymentL 8 flagL) branch916 := (tagTree (k:=148) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item53 3532 p845 itemOk53) (@leafOk (leftPass book paymentL 8 flagL) item62 1532 p855 itemOk62)) (tagTree (k:=10) (@leafOk (leftPass book paymentL 8 flagL) item68 463 p41 itemOk68) (tagTree (k:=134) (@leafOk (leftPass book paymentL 8 flagL) item19 3548 p871 itemOk19) (@leafOk (leftPass book paymentL 8 flagL) item52 625 p611 itemOk52)))) (tagTree (k:=1066) (tagTree (k:=455) (@leafOk (leftPass book paymentL 8 flagL) item61 2312 p881 itemOk61) (tagTree (k:=155) (@leafOk (leftPass book paymentL 8 flagL) item60 1079 p629 itemOk60) (@leafOk (leftPass book paymentL 8 flagL) item6 1 1 itemOk6))) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item94 1080 p263 itemOk94) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item69 309 p1 itemOk69) (@leafOk (leftPass book paymentL 8 flagL) item56 1 1 itemOk56)))))
theorem okbranch918 : LeftTag (leftPass book paymentL 8 flagL) branch918 := (tagTree (k:=614) (tagTree (k:=455) (tagTree (k:=15) (@leafOk (leftPass book paymentL 8 flagL) item76 1080 p631 itemOk76) (@leafOk (leftPass book paymentL 8 flagL) item49 1 1 itemOk49)) (tagTree (k:=154) (@leafOk (leftPass book paymentL 8 flagL) item72 618 p882 itemOk72) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item75 309 p1 itemOk75) (@leafOk (leftPass book paymentL 8 flagL) item71 1 1 itemOk71)))) (tagTree (k:=157) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item50 1703 p640 itemOk50) (tagTree (k:=144) (@leafOk (leftPass book paymentL 8 flagL) item66 463 p41 itemOk66) (@leafOk (leftPass book paymentL 8 flagL) item70 155 p0 itemOk70))) (tagTree (k:=452) (@leafOk (leftPass book paymentL 8 flagL) item74 155 p0 itemOk74) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item93 463 p41 itemOk93) (@leafOk (leftPass book paymentL 8 flagL) item56 463 p41 itemOk56)))))
theorem okbranch919 : LeftTag (leftPass book paymentL 8 flagL) branch919 := (tagTree (k:=1225) okbranch916 okbranch918)
theorem okbranch920 : LeftTag (leftPass book paymentL 8 flagL) branch920 := (tagTree (k:=9402) okbranch865 okbranch919)
theorem okbranch926 : LeftTag (leftPass book paymentL 8 flagL) branch926 := (tagTree (k:=621) (tagTree (k:=22) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item59 463 p41 itemOk59) (@leafOk (leftPass book paymentL 8 flagL) item47 1080 p647 itemOk47)) (tagTree (k:=591) (@leafOk (leftPass book paymentL 8 flagL) item39 2302 p886 itemOk39) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item89 463 p287 itemOk89) (@leafOk (leftPass book paymentL 8 flagL) item2 463 p41 itemOk2)))) (tagTree (k:=609) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item43 1094 p661 itemOk43) (tagTree (k:=145) (@leafOk (leftPass book paymentL 8 flagL) item49 309 p1 itemOk49) (@leafOk (leftPass book paymentL 8 flagL) item88 155 p0 itemOk88))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item64 463 p41 itemOk64) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item5 463 p41 itemOk5) (@leafOk (leftPass book paymentL 8 flagL) item45 463 p887 itemOk45)))))
theorem okbranch1008 : LeftTag (leftPass book paymentL 8 flagL) branch1008 := (tagTree (k:=309) (tagTree (k:=3) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item42 463 p670 itemOk42) (@leafOk (leftPass book paymentL 8 flagL) item44 463 p41 itemOk44)) (tagTree (k:=9) (@leafOk (leftPass book paymentL 8 flagL) item46 467 p889 itemOk46) (tagTree (k:=9) (@leafOk (leftPass book paymentL 8 flagL) item18 2311 p899 itemOk18) (@leafOk (leftPass book paymentL 8 flagL) item17 5397 p968 itemOk17)))) (tagTree (k:=304) (tagTree (k:=151) (@leafOk (leftPass book paymentL 8 flagL) item36 770 p771 itemOk36) (tagTree (k:=150) (@leafOk (leftPass book paymentL 8 flagL) item41 463 p41 itemOk41) (@leafOk (leftPass book paymentL 8 flagL) item54 463 p41 itemOk54))) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item10 463 p41 itemOk10) (tagTree (k:=459) (@leafOk (leftPass book paymentL 8 flagL) item29 1082 p773 itemOk29) (@leafOk (leftPass book paymentL 8 flagL) item40 1 1 itemOk40)))))
theorem okbranch1009 : LeftTag (leftPass book paymentL 8 flagL) branch1009 := (tagTree (k:=1237) okbranch926 okbranch1008)
theorem okbranch1028 : LeftTag (leftPass book paymentL 8 flagL) branch1028 := (tagTree (k:=10) (tagTree (k:=4) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item0 463 p41 itemOk0) (@leafOk (leftPass book paymentL 8 flagL) item13 463 p41 itemOk13)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item34 925 p777 itemOk34) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item28 1079 p76 itemOk28) (@leafOk (leftPass book paymentL 8 flagL) item26 2310 p973 itemOk26)))) (tagTree (k:=610) (tagTree (k:=456) (@leafOk (leftPass book paymentL 8 flagL) item23 4777 p975 itemOk23) (tagTree (k:=151) (@leafOk (leftPass book paymentL 8 flagL) item31 1 1 itemOk31) (@leafOk (leftPass book paymentL 8 flagL) item3 463 p41 itemOk3))) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item32 463 p287 itemOk32) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item25 4158 p986 itemOk25) (@leafOk (leftPass book paymentL 8 flagL) item21 4159 p505 itemOk21)))))
theorem okbranch1035 : LeftTag (leftPass book paymentL 8 flagL) branch1035 := (tagTree (k:=893) (tagTree (k:=588) (tagTree (k:=585) (@leafOk (leftPass book paymentL 8 flagL) item16 3543 p989 itemOk16) (@leafOk (leftPass book paymentL 8 flagL) item8 463 p267 itemOk8)) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item27 463 p41 itemOk27) (tagTree (k:=5) (@leafOk (leftPass book paymentL 8 flagL) item20 3543 p4 itemOk20) (@leafOk (leftPass book paymentL 8 flagL) item14 480 p992 itemOk14)))) (tagTree (k:=463) (tagTree (k:=309) (@leafOk (leftPass book paymentL 8 flagL) item7 1 1 itemOk7) (tagTree (k:=31) (@leafOk (leftPass book paymentL 8 flagL) item12 1 1 itemOk12) (@leafOk (leftPass book paymentL 8 flagL) item15 2311 p506 itemOk15))) (tagTree (k:=308) (@leafOk (leftPass book paymentL 8 flagL) item13 155 p0 itemOk13) (tagTree (k:=155) (@leafOk (leftPass book paymentL 8 flagL) item11 1 1 itemOk11) (@leafOk (leftPass book paymentL 8 flagL) item32 1 1 itemOk32)))))
theorem okbranch1036 : LeftTag (leftPass book paymentL 8 flagL) branch1036 := (tagTree (k:=649) okbranch1028 okbranch1035)
theorem okbranch1037 : LeftTag (leftPass book paymentL 8 flagL) branch1037 := (tagTree (k:=2464) okbranch1009 okbranch1036)
theorem okbranch1038 : LeftTag (leftPass book paymentL 8 flagL) branch1038 := (tagTree (k:=11854) okbranch920 okbranch1037)
theorem okbranch1051 : LeftTag (leftPass book paymentL 8 flagL) branch1051 := (tagTree (k:=1706) (tagTree (k:=463) (tagTree (k:=308) (@leafOk (leftPass book paymentL 8 flagL) item33 155 p0 itemOk33) (@leafOk (leftPass book paymentL 8 flagL) item30 1 1 itemOk30)) (tagTree (k:=617) (@leafOk (leftPass book paymentL 8 flagL) item27 463 p41 itemOk27) (tagTree (k:=623) (@leafOk (leftPass book paymentL 8 flagL) item26 463 p41 itemOk26) (@leafOk (leftPass book paymentL 8 flagL) item22 465 p229 itemOk22)))) (tagTree (k:=6141) (tagTree (k:=6138) (@leafOk (leftPass book paymentL 8 flagL) item14 479 p512 itemOk14) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item91 1695 p3 itemOk91) (@leafOk (leftPass book paymentL 8 flagL) item92 1079 p76 itemOk92))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item80 463 p41 itemOk80) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item79 1695 p3 itemOk79) (@leafOk (leftPass book paymentL 8 flagL) item63 2316 p1004 itemOk63)))))
theorem okbranch1067 : LeftTag (leftPass book paymentL 8 flagL) branch1067 := (tagTree (k:=6) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item6 1079 p76 itemOk6) (@leafOk (leftPass book paymentL 8 flagL) item67 2934 p1006 itemOk67)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item48 1079 p76 itemOk48) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item58 1079 p76 itemOk58) (@leafOk (leftPass book paymentL 8 flagL) item77 1695 p1009 itemOk77)))) (tagTree (k:=7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item65 2928 p198 itemOk65) (tagTree (k:=5) (@leafOk (leftPass book paymentL 8 flagL) item78 1696 p1013 itemOk78) (@leafOk (leftPass book paymentL 8 flagL) item52 933 p1015 itemOk52))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item62 1079 p109 itemOk62) (tagTree (k:=8) (@leafOk (leftPass book paymentL 8 flagL) item68 1083 p136 itemOk68) (@leafOk (leftPass book paymentL 8 flagL) item37 1079 p1019 itemOk37)))))
theorem okbranch1068 : LeftTag (leftPass book paymentL 8 flagL) branch1068 := (tagTree (k:=7850) okbranch1051 okbranch1067)
theorem okbranch1105 : LeftTag (leftPass book paymentL 8 flagL) branch1105 := (tagTree (k:=623) (tagTree (k:=26) (tagTree (k:=23) (@leafOk (leftPass book paymentL 8 flagL) item81 1695 p3 itemOk81) (@leafOk (leftPass book paymentL 8 flagL) item51 1677 p1023 itemOk51)) (tagTree (k:=143) (@leafOk (leftPass book paymentL 8 flagL) item19 3549 p1041 itemOk19) (tagTree (k:=445) (@leafOk (leftPass book paymentL 8 flagL) item53 3385 p1052 itemOk53) (@leafOk (leftPass book paymentL 8 flagL) item94 1695 p258 itemOk94)))) (tagTree (k:=617) (tagTree (k:=154) (@leafOk (leftPass book paymentL 8 flagL) item61 2160 p1055 itemOk61) (tagTree (k:=456) (@leafOk (leftPass book paymentL 8 flagL) item60 1 1 itemOk60) (@leafOk (leftPass book paymentL 8 flagL) item73 1080 p263 itemOk73))) (tagTree (k:=607) (@leafOk (leftPass book paymentL 8 flagL) item76 1080 p270 itemOk76) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item90 463 p41 itemOk90) (@leafOk (leftPass book paymentL 8 flagL) item75 463 p41 itemOk75)))))
theorem okbranch1110 : LeftTag (leftPass book paymentL 8 flagL) branch1110 := (tagTree (k:=613) (tagTree (k:=9) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item60 463 p41 itemOk60) (@leafOk (leftPass book paymentL 8 flagL) item50 1703 p284 itemOk50)) (tagTree (k:=305) (@leafOk (leftPass book paymentL 8 flagL) item66 463 p41 itemOk66) (tagTree (k:=298) (@leafOk (leftPass book paymentL 8 flagL) item74 1 1 itemOk74) (@leafOk (leftPass book paymentL 8 flagL) item93 463 p41 itemOk93)))) (tagTree (k:=7) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item86 463 p287 itemOk86) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item56 463 p41 itemOk56) (@leafOk (leftPass book paymentL 8 flagL) item59 463 p41 itemOk59))) (tagTree (k:=147) (@leafOk (leftPass book paymentL 8 flagL) item47 1080 p1059 itemOk47) (tagTree (k:=154) (@leafOk (leftPass book paymentL 8 flagL) item85 1 1 itemOk85) (@leafOk (leftPass book paymentL 8 flagL) item84 1 1 itemOk84)))))
theorem okbranch1111 : LeftTag (leftPass book paymentL 8 flagL) branch1111 := (tagTree (k:=1851) okbranch1105 okbranch1110)
theorem okbranch1112 : LeftTag (leftPass book paymentL 8 flagL) branch1112 := (tagTree (k:=8463) okbranch1068 okbranch1111)
theorem okbranch1115 : LeftTag (leftPass book paymentL 8 flagL) branch1115 := (tagTree (k:=154) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item89 463 p199 itemOk89) (@leafOk (leftPass book paymentL 8 flagL) item64 1079 p76 itemOk64)) (tagTree (k:=5) (@leafOk (leftPass book paymentL 8 flagL) item2 463 p41 itemOk2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item43 1089 p294 itemOk43) (@leafOk (leftPass book paymentL 8 flagL) item49 459 p295 itemOk49)))) (tagTree (k:=467) (tagTree (k:=464) (@leafOk (leftPass book paymentL 8 flagL) item88 1 1 itemOk88) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item54 1079 p76 itemOk54) (@leafOk (leftPass book paymentL 8 flagL) item5 463 p41 itemOk5))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item45 465 p1061 itemOk45) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item39 1089 p303 itemOk39) (@leafOk (leftPass book paymentL 8 flagL) item44 466 p304 itemOk44)))))
theorem okbranch1204 : LeftTag (leftPass book paymentL 8 flagL) branch1204 := (tagTree (k:=152) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item42 464 p308 itemOk42) (@leafOk (leftPass book paymentL 8 flagL) item36 1081 p1063 itemOk36)) (tagTree (k:=17) (@leafOk (leftPass book paymentL 8 flagL) item46 467 p1064 itemOk46) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item18 2304 p1075 itemOk18) (@leafOk (leftPass book paymentL 8 flagL) item17 5396 p1144 itemOk17)))) (tagTree (k:=465) (tagTree (k:=459) (@leafOk (leftPass book paymentL 8 flagL) item41 771 p435 itemOk41) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item0 1079 p76 itemOk0) (@leafOk (leftPass book paymentL 8 flagL) item10 463 p41 itemOk10))) (tagTree (k:=459) (@leafOk (leftPass book paymentL 8 flagL) item29 1079 p1149 itemOk29) (tagTree (k:=152) (@leafOk (leftPass book paymentL 8 flagL) item40 1 1 itemOk40) (@leafOk (leftPass book paymentL 8 flagL) item3 1079 p76 itemOk3)))))
theorem okbranch1205 : LeftTag (leftPass book paymentL 8 flagL) branch1205 := (tagTree (k:=624) okbranch1115 okbranch1204)
theorem okbranch1225 : LeftTag (leftPass book paymentL 8 flagL) branch1225 := (tagTree (k:=156) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item13 2157 p1150 itemOk13) (@leafOk (leftPass book paymentL 8 flagL) item31 463 p287 itemOk31)) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item26 4158 p1158 itemOk26) (tagTree (k:=148) (@leafOk (leftPass book paymentL 8 flagL) item23 4777 p483 itemOk23) (@leafOk (leftPass book paymentL 8 flagL) item34 771 p484 itemOk34)))) (tagTree (k:=461) (tagTree (k:=153) (@leafOk (leftPass book paymentL 8 flagL) item28 925 p42 itemOk28) (tagTree (k:=306) (@leafOk (leftPass book paymentL 8 flagL) item35 1 1 itemOk35) (@leafOk (leftPass book paymentL 8 flagL) item8 1079 p1159 itemOk8))) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item32 1849 p1160 itemOk32) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item25 4159 p1168 itemOk25) (@leafOk (leftPass book paymentL 8 flagL) item21 4159 p505 itemOk21)))))
theorem okbranch1232 : LeftTag (leftPass book paymentL 8 flagL) branch1232 := (tagTree (k:=617) (tagTree (k:=586) (tagTree (k:=277) (@leafOk (leftPass book paymentL 8 flagL) item16 3543 p1171 itemOk16) (@leafOk (leftPass book paymentL 8 flagL) item7 617 p485 itemOk7)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item12 617 p485 itemOk12) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item27 2311 p1174 itemOk27) (@leafOk (leftPass book paymentL 8 flagL) item20 3543 p4 itemOk20)))) (tagTree (k:=1048) (tagTree (k:=431) (@leafOk (leftPass book paymentL 8 flagL) item15 1695 p3 itemOk15) (tagTree (k:=309) (@leafOk (leftPass book paymentL 8 flagL) item11 617 p485 itemOk11) (@leafOk (leftPass book paymentL 8 flagL) item33 771 p507 itemOk33))) (tagTree (k:=2011) (@leafOk (leftPass book paymentL 8 flagL) item30 617 p485 itemOk30) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item22 465 p229 itemOk22) (@leafOk (leftPass book paymentL 8 flagL) item14 479 p512 itemOk14)))))
theorem okbranch1233 : LeftTag (leftPass book paymentL 8 flagL) branch1233 := (tagTree (k:=646) okbranch1225 okbranch1232)
theorem okbranch1234 : LeftTag (leftPass book paymentL 8 flagL) branch1234 := (tagTree (k:=1854) okbranch1205 okbranch1233)
theorem okbranch1235 : LeftTag (leftPass book paymentL 8 flagL) branch1235 := (tagTree (k:=11543) okbranch1112 okbranch1234)
theorem okbranch1236 : LeftTag (leftPass book paymentL 8 flagL) branch1236 := (tagTree (k:=16940) okbranch1038 okbranch1235)
theorem okbranch1237 : LeftTag (leftPass book paymentL 8 flagL) branch1237 := (tagTree (k:=28808) okbranch852 okbranch1236)
theorem okforest : LeftTag (leftPass book paymentL 8 flagL) forest := (tagShift (k:=77) okbranch1237)
theorem side0to4 : RegionTag forest book 8 flagR c0812 0 4 := ⟨by decide +kernel⟩
theorem side4to8 : RegionTag forest book 8 flagR c0812 4 4 := ⟨by decide +kernel⟩
theorem side0to8 : RegionTag forest book 8 flagR c0812 0 8 := tagJoin side0to4 side4to8
theorem side8to12 : RegionTag forest book 8 flagR c0812 8 4 := ⟨by decide +kernel⟩
theorem side12to14 : RegionTag forest book 8 flagR c0812 12 2 := ⟨by decide +kernel⟩
theorem side14to18 : RegionTag forest book 8 flagR c0812 14 4 := ⟨by decide +kernel⟩
theorem side12to18 : RegionTag forest book 8 flagR c0812 12 6 := tagJoin side12to14 side14to18
theorem side8to18 : RegionTag forest book 8 flagR c0812 8 10 := tagJoin side8to12 side12to18
theorem side0to18 : RegionTag forest book 8 flagR c0812 0 18 := tagJoin side0to8 side8to18
theorem side18to22 : RegionTag forest book 8 flagR c0812 18 4 := ⟨by decide +kernel⟩
theorem side22to24 : RegionTag forest book 8 flagR c0812 22 2 := ⟨by decide +kernel⟩
theorem side24to28 : RegionTag forest book 8 flagR c0812 24 4 := ⟨by decide +kernel⟩
theorem side22to28 : RegionTag forest book 8 flagR c0812 22 6 := tagJoin side22to24 side24to28
theorem side18to28 : RegionTag forest book 8 flagR c0812 18 10 := tagJoin side18to22 side22to28
theorem side28to32 : RegionTag forest book 8 flagR c0812 28 4 := ⟨by decide +kernel⟩
theorem side32to34 : RegionTag forest book 8 flagR c0812 32 2 := ⟨by decide +kernel⟩
theorem side34to38 : RegionTag forest book 8 flagR c0812 34 4 := ⟨by decide +kernel⟩
theorem side32to38 : RegionTag forest book 8 flagR c0812 32 6 := tagJoin side32to34 side34to38
theorem side28to38 : RegionTag forest book 8 flagR c0812 28 10 := tagJoin side28to32 side32to38
theorem side18to38 : RegionTag forest book 8 flagR c0812 18 20 := tagJoin side18to28 side28to38
theorem side0to38 : RegionTag forest book 8 flagR c0812 0 38 := tagJoin side0to18 side18to38
theorem side38to42 : RegionTag forest book 8 flagR c0812 38 4 := ⟨by decide +kernel⟩
theorem side42to46 : RegionTag forest book 8 flagR c0812 42 4 := ⟨by decide +kernel⟩
theorem side38to46 : RegionTag forest book 8 flagR c0812 38 8 := tagJoin side38to42 side42to46
theorem side46to50 : RegionTag forest book 8 flagR c0812 46 4 := ⟨by decide +kernel⟩
theorem side50to52 : RegionTag forest book 8 flagR c0812 50 2 := ⟨by decide +kernel⟩
theorem side52to56 : RegionTag forest book 8 flagR c0812 52 4 := ⟨by decide +kernel⟩
theorem side50to56 : RegionTag forest book 8 flagR c0812 50 6 := tagJoin side50to52 side52to56
theorem side46to56 : RegionTag forest book 8 flagR c0812 46 10 := tagJoin side46to50 side50to56
theorem side38to56 : RegionTag forest book 8 flagR c0812 38 18 := tagJoin side38to46 side46to56
theorem side56to60 : RegionTag forest book 8 flagR c0812 56 4 := ⟨by decide +kernel⟩
theorem side60to62 : RegionTag forest book 8 flagR c0812 60 2 := ⟨by decide +kernel⟩
theorem side62to66 : RegionTag forest book 8 flagR c0812 62 4 := ⟨by decide +kernel⟩
theorem side60to66 : RegionTag forest book 8 flagR c0812 60 6 := tagJoin side60to62 side62to66
theorem side56to66 : RegionTag forest book 8 flagR c0812 56 10 := tagJoin side56to60 side60to66
theorem side66to70 : RegionTag forest book 8 flagR c0812 66 4 := ⟨by decide +kernel⟩
theorem side70to72 : RegionTag forest book 8 flagR c0812 70 2 := ⟨by decide +kernel⟩
theorem side72to76 : RegionTag forest book 8 flagR c0812 72 4 := ⟨by decide +kernel⟩
theorem side70to76 : RegionTag forest book 8 flagR c0812 70 6 := tagJoin side70to72 side72to76
theorem side66to76 : RegionTag forest book 8 flagR c0812 66 10 := tagJoin side66to70 side70to76
theorem side56to76 : RegionTag forest book 8 flagR c0812 56 20 := tagJoin side56to66 side66to76
theorem side38to76 : RegionTag forest book 8 flagR c0812 38 38 := tagJoin side38to56 side56to76
theorem side0to76 : RegionTag forest book 8 flagR c0812 0 76 := tagJoin side0to38 side38to76
theorem side76to80 : RegionTag forest book 8 flagR c0812 76 4 := ⟨by decide +kernel⟩
theorem side80to84 : RegionTag forest book 8 flagR c0812 80 4 := ⟨by decide +kernel⟩
theorem side76to84 : RegionTag forest book 8 flagR c0812 76 8 := tagJoin side76to80 side80to84
theorem side84to88 : RegionTag forest book 8 flagR c0812 84 4 := ⟨by decide +kernel⟩
theorem side88to90 : RegionTag forest book 8 flagR c0812 88 2 := ⟨by decide +kernel⟩
theorem side90to94 : RegionTag forest book 8 flagR c0812 90 4 := ⟨by decide +kernel⟩
theorem side88to94 : RegionTag forest book 8 flagR c0812 88 6 := tagJoin side88to90 side90to94
theorem side84to94 : RegionTag forest book 8 flagR c0812 84 10 := tagJoin side84to88 side88to94
theorem side76to94 : RegionTag forest book 8 flagR c0812 76 18 := tagJoin side76to84 side84to94
theorem side94to98 : RegionTag forest book 8 flagR c0812 94 4 := ⟨by decide +kernel⟩
theorem side98to100 : RegionTag forest book 8 flagR c0812 98 2 := ⟨by decide +kernel⟩
theorem side100to104 : RegionTag forest book 8 flagR c0812 100 4 := ⟨by decide +kernel⟩
theorem side98to104 : RegionTag forest book 8 flagR c0812 98 6 := tagJoin side98to100 side100to104
theorem side94to104 : RegionTag forest book 8 flagR c0812 94 10 := tagJoin side94to98 side98to104
theorem side104to108 : RegionTag forest book 8 flagR c0812 104 4 := ⟨by decide +kernel⟩
theorem side108to110 : RegionTag forest book 8 flagR c0812 108 2 := ⟨by decide +kernel⟩
theorem side110to114 : RegionTag forest book 8 flagR c0812 110 4 := ⟨by decide +kernel⟩
theorem side108to114 : RegionTag forest book 8 flagR c0812 108 6 := tagJoin side108to110 side110to114
theorem side104to114 : RegionTag forest book 8 flagR c0812 104 10 := tagJoin side104to108 side108to114
theorem side94to114 : RegionTag forest book 8 flagR c0812 94 20 := tagJoin side94to104 side104to114
theorem side76to114 : RegionTag forest book 8 flagR c0812 76 38 := tagJoin side76to94 side94to114
theorem side114to118 : RegionTag forest book 8 flagR c0812 114 4 := ⟨by decide +kernel⟩
theorem side118to120 : RegionTag forest book 8 flagR c0812 118 2 := ⟨by decide +kernel⟩
theorem side120to124 : RegionTag forest book 8 flagR c0812 120 4 := ⟨by decide +kernel⟩
theorem side118to124 : RegionTag forest book 8 flagR c0812 118 6 := tagJoin side118to120 side120to124
theorem side114to124 : RegionTag forest book 8 flagR c0812 114 10 := tagJoin side114to118 side118to124
theorem side124to128 : RegionTag forest book 8 flagR c0812 124 4 := ⟨by decide +kernel⟩
theorem side128to130 : RegionTag forest book 8 flagR c0812 128 2 := ⟨by decide +kernel⟩
theorem side130to134 : RegionTag forest book 8 flagR c0812 130 4 := ⟨by decide +kernel⟩
theorem side128to134 : RegionTag forest book 8 flagR c0812 128 6 := tagJoin side128to130 side130to134
theorem side124to134 : RegionTag forest book 8 flagR c0812 124 10 := tagJoin side124to128 side128to134
theorem side114to134 : RegionTag forest book 8 flagR c0812 114 20 := tagJoin side114to124 side124to134
theorem side134to138 : RegionTag forest book 8 flagR c0812 134 4 := ⟨by decide +kernel⟩
theorem side138to140 : RegionTag forest book 8 flagR c0812 138 2 := ⟨by decide +kernel⟩
theorem side140to144 : RegionTag forest book 8 flagR c0812 140 4 := ⟨by decide +kernel⟩
theorem side138to144 : RegionTag forest book 8 flagR c0812 138 6 := tagJoin side138to140 side140to144
theorem side134to144 : RegionTag forest book 8 flagR c0812 134 10 := tagJoin side134to138 side138to144
theorem side144to148 : RegionTag forest book 8 flagR c0812 144 4 := ⟨by decide +kernel⟩
theorem side148to150 : RegionTag forest book 8 flagR c0812 148 2 := ⟨by decide +kernel⟩
theorem side150to154 : RegionTag forest book 8 flagR c0812 150 4 := ⟨by decide +kernel⟩
theorem side148to154 : RegionTag forest book 8 flagR c0812 148 6 := tagJoin side148to150 side150to154
theorem side144to154 : RegionTag forest book 8 flagR c0812 144 10 := tagJoin side144to148 side148to154
theorem side134to154 : RegionTag forest book 8 flagR c0812 134 20 := tagJoin side134to144 side144to154
theorem side114to154 : RegionTag forest book 8 flagR c0812 114 40 := tagJoin side114to134 side134to154
theorem side76to154 : RegionTag forest book 8 flagR c0812 76 78 := tagJoin side76to114 side114to154
theorem side0to154 : RegionTag forest book 8 flagR c0812 0 154 := tagJoin side0to76 side76to154
theorem side154to158 : RegionTag forest book 8 flagR c0812 154 4 := ⟨by decide +kernel⟩
theorem side158to162 : RegionTag forest book 8 flagR c0812 158 4 := ⟨by decide +kernel⟩
theorem side154to162 : RegionTag forest book 8 flagR c0812 154 8 := tagJoin side154to158 side158to162
theorem side162to166 : RegionTag forest book 8 flagR c0812 162 4 := ⟨by decide +kernel⟩
theorem side166to168 : RegionTag forest book 8 flagR c0812 166 2 := ⟨by decide +kernel⟩
theorem side168to172 : RegionTag forest book 8 flagR c0812 168 4 := ⟨by decide +kernel⟩
theorem side166to172 : RegionTag forest book 8 flagR c0812 166 6 := tagJoin side166to168 side168to172
theorem side162to172 : RegionTag forest book 8 flagR c0812 162 10 := tagJoin side162to166 side166to172
theorem side154to172 : RegionTag forest book 8 flagR c0812 154 18 := tagJoin side154to162 side162to172
theorem side172to176 : RegionTag forest book 8 flagR c0812 172 4 := ⟨by decide +kernel⟩
theorem side176to178 : RegionTag forest book 8 flagR c0812 176 2 := ⟨by decide +kernel⟩
theorem side178to182 : RegionTag forest book 8 flagR c0812 178 4 := ⟨by decide +kernel⟩
theorem side176to182 : RegionTag forest book 8 flagR c0812 176 6 := tagJoin side176to178 side178to182
theorem side172to182 : RegionTag forest book 8 flagR c0812 172 10 := tagJoin side172to176 side176to182
theorem side182to186 : RegionTag forest book 8 flagR c0812 182 4 := ⟨by decide +kernel⟩
theorem side186to188 : RegionTag forest book 8 flagR c0812 186 2 := ⟨by decide +kernel⟩
theorem side188to192 : RegionTag forest book 8 flagR c0812 188 4 := ⟨by decide +kernel⟩
theorem side186to192 : RegionTag forest book 8 flagR c0812 186 6 := tagJoin side186to188 side188to192
theorem side182to192 : RegionTag forest book 8 flagR c0812 182 10 := tagJoin side182to186 side186to192
theorem side172to192 : RegionTag forest book 8 flagR c0812 172 20 := tagJoin side172to182 side182to192
theorem side154to192 : RegionTag forest book 8 flagR c0812 154 38 := tagJoin side154to172 side172to192
theorem side192to196 : RegionTag forest book 8 flagR c0812 192 4 := ⟨by decide +kernel⟩
theorem side196to200 : RegionTag forest book 8 flagR c0812 196 4 := ⟨by decide +kernel⟩
theorem side192to200 : RegionTag forest book 8 flagR c0812 192 8 := tagJoin side192to196 side196to200
theorem side200to204 : RegionTag forest book 8 flagR c0812 200 4 := ⟨by decide +kernel⟩
theorem side204to206 : RegionTag forest book 8 flagR c0812 204 2 := ⟨by decide +kernel⟩
theorem side206to210 : RegionTag forest book 8 flagR c0812 206 4 := ⟨by decide +kernel⟩
theorem side204to210 : RegionTag forest book 8 flagR c0812 204 6 := tagJoin side204to206 side206to210
theorem side200to210 : RegionTag forest book 8 flagR c0812 200 10 := tagJoin side200to204 side204to210
theorem side192to210 : RegionTag forest book 8 flagR c0812 192 18 := tagJoin side192to200 side200to210
theorem side210to214 : RegionTag forest book 8 flagR c0812 210 4 := ⟨by decide +kernel⟩
theorem side214to216 : RegionTag forest book 8 flagR c0812 214 2 := ⟨by decide +kernel⟩
theorem side216to220 : RegionTag forest book 8 flagR c0812 216 4 := ⟨by decide +kernel⟩
theorem side214to220 : RegionTag forest book 8 flagR c0812 214 6 := tagJoin side214to216 side216to220
theorem side210to220 : RegionTag forest book 8 flagR c0812 210 10 := tagJoin side210to214 side214to220
theorem side220to224 : RegionTag forest book 8 flagR c0812 220 4 := ⟨by decide +kernel⟩
theorem side224to226 : RegionTag forest book 8 flagR c0812 224 2 := ⟨by decide +kernel⟩
theorem side226to230 : RegionTag forest book 8 flagR c0812 226 4 := ⟨by decide +kernel⟩
theorem side224to230 : RegionTag forest book 8 flagR c0812 224 6 := tagJoin side224to226 side226to230
theorem side220to230 : RegionTag forest book 8 flagR c0812 220 10 := tagJoin side220to224 side224to230
theorem side210to230 : RegionTag forest book 8 flagR c0812 210 20 := tagJoin side210to220 side220to230
theorem side192to230 : RegionTag forest book 8 flagR c0812 192 38 := tagJoin side192to210 side210to230
theorem side154to230 : RegionTag forest book 8 flagR c0812 154 76 := tagJoin side154to192 side192to230
theorem side230to234 : RegionTag forest book 8 flagR c0812 230 4 := ⟨by decide +kernel⟩
theorem side234to238 : RegionTag forest book 8 flagR c0812 234 4 := ⟨by decide +kernel⟩
theorem side230to238 : RegionTag forest book 8 flagR c0812 230 8 := tagJoin side230to234 side234to238
theorem side238to242 : RegionTag forest book 8 flagR c0812 238 4 := ⟨by decide +kernel⟩
theorem side242to244 : RegionTag forest book 8 flagR c0812 242 2 := ⟨by decide +kernel⟩
theorem side244to248 : RegionTag forest book 8 flagR c0812 244 4 := ⟨by decide +kernel⟩
theorem side242to248 : RegionTag forest book 8 flagR c0812 242 6 := tagJoin side242to244 side244to248
theorem side238to248 : RegionTag forest book 8 flagR c0812 238 10 := tagJoin side238to242 side242to248
theorem side230to248 : RegionTag forest book 8 flagR c0812 230 18 := tagJoin side230to238 side238to248
theorem side248to252 : RegionTag forest book 8 flagR c0812 248 4 := ⟨by decide +kernel⟩
theorem side252to254 : RegionTag forest book 8 flagR c0812 252 2 := ⟨by decide +kernel⟩
theorem side254to258 : RegionTag forest book 8 flagR c0812 254 4 := ⟨by decide +kernel⟩
theorem side252to258 : RegionTag forest book 8 flagR c0812 252 6 := tagJoin side252to254 side254to258
theorem side248to258 : RegionTag forest book 8 flagR c0812 248 10 := tagJoin side248to252 side252to258
theorem side258to262 : RegionTag forest book 8 flagR c0812 258 4 := ⟨by decide +kernel⟩
theorem side262to264 : RegionTag forest book 8 flagR c0812 262 2 := ⟨by decide +kernel⟩
theorem side264to268 : RegionTag forest book 8 flagR c0812 264 4 := ⟨by decide +kernel⟩
theorem side262to268 : RegionTag forest book 8 flagR c0812 262 6 := tagJoin side262to264 side264to268
theorem side258to268 : RegionTag forest book 8 flagR c0812 258 10 := tagJoin side258to262 side262to268
theorem side248to268 : RegionTag forest book 8 flagR c0812 248 20 := tagJoin side248to258 side258to268
theorem side230to268 : RegionTag forest book 8 flagR c0812 230 38 := tagJoin side230to248 side248to268
theorem side268to272 : RegionTag forest book 8 flagR c0812 268 4 := ⟨by decide +kernel⟩
theorem side272to274 : RegionTag forest book 8 flagR c0812 272 2 := ⟨by decide +kernel⟩
theorem side274to278 : RegionTag forest book 8 flagR c0812 274 4 := ⟨by decide +kernel⟩
theorem side272to278 : RegionTag forest book 8 flagR c0812 272 6 := tagJoin side272to274 side274to278
theorem side268to278 : RegionTag forest book 8 flagR c0812 268 10 := tagJoin side268to272 side272to278
theorem side278to282 : RegionTag forest book 8 flagR c0812 278 4 := ⟨by decide +kernel⟩
theorem side282to284 : RegionTag forest book 8 flagR c0812 282 2 := ⟨by decide +kernel⟩
theorem side284to288 : RegionTag forest book 8 flagR c0812 284 4 := ⟨by decide +kernel⟩
theorem side282to288 : RegionTag forest book 8 flagR c0812 282 6 := tagJoin side282to284 side284to288
theorem side278to288 : RegionTag forest book 8 flagR c0812 278 10 := tagJoin side278to282 side282to288
theorem side268to288 : RegionTag forest book 8 flagR c0812 268 20 := tagJoin side268to278 side278to288
theorem side288to292 : RegionTag forest book 8 flagR c0812 288 4 := ⟨by decide +kernel⟩
theorem side292to294 : RegionTag forest book 8 flagR c0812 292 2 := ⟨by decide +kernel⟩
theorem side294to298 : RegionTag forest book 8 flagR c0812 294 4 := ⟨by decide +kernel⟩
theorem side292to298 : RegionTag forest book 8 flagR c0812 292 6 := tagJoin side292to294 side294to298
theorem side288to298 : RegionTag forest book 8 flagR c0812 288 10 := tagJoin side288to292 side292to298
theorem side298to302 : RegionTag forest book 8 flagR c0812 298 4 := ⟨by decide +kernel⟩
theorem side302to304 : RegionTag forest book 8 flagR c0812 302 2 := ⟨by decide +kernel⟩
theorem side304to308 : RegionTag forest book 8 flagR c0812 304 4 := ⟨by decide +kernel⟩
theorem side302to308 : RegionTag forest book 8 flagR c0812 302 6 := tagJoin side302to304 side304to308
theorem side298to308 : RegionTag forest book 8 flagR c0812 298 10 := tagJoin side298to302 side302to308
theorem side288to308 : RegionTag forest book 8 flagR c0812 288 20 := tagJoin side288to298 side298to308
theorem side268to308 : RegionTag forest book 8 flagR c0812 268 40 := tagJoin side268to288 side288to308
theorem side230to308 : RegionTag forest book 8 flagR c0812 230 78 := tagJoin side230to268 side268to308
theorem side154to308 : RegionTag forest book 8 flagR c0812 154 154 := tagJoin side154to230 side230to308
theorem side0to308 : RegionTag forest book 8 flagR c0812 0 308 := tagJoin side0to154 side154to308

theorem complete : Complete forest book 8 paymentL paymentR flagL flagR c0812 :=
  tagFinish colsCount clean funds okforest side0to308

end EdenSeven.R08120
#print axioms EdenSeven.R08120.complete
