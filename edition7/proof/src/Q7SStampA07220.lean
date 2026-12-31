import Q7STag
import Q7SForest07220
import Q7SRaw0722

namespace EdenSeven.R07220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

theorem colsCount : c0722.length = 304 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel

private theorem leafOk {p : Cut → Bool} {r : Cut} {n w : Nat} (v : p r = true) :
    LeftTag p (.piece n w r) := ⟨v⟩

private theorem firstBool {x y : Bool} : (x && y) = true → x = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.1
private theorem sndBool {x y : Bool} : (x && y) = true → y = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.2
private theorem train0 : ((leftPass book paymentL 7 flagL) item0 && ((leftPass book paymentL 7 flagL) item1 && ((leftPass book paymentL 7 flagL) item2 && ((leftPass book paymentL 7 flagL) item3 && ((leftPass book paymentL 7 flagL) item4 && ((leftPass book paymentL 7 flagL) item5 && ((leftPass book paymentL 7 flagL) item6 && ((leftPass book paymentL 7 flagL) item7 && ((leftPass book paymentL 7 flagL) item8 && ((leftPass book paymentL 7 flagL) item9)))))))))) = true := by decide +kernel
private theorem itemOk0 : (leftPass book paymentL 7 flagL) item0 = true := firstBool train0
private theorem itemOk1 : (leftPass book paymentL 7 flagL) item1 = true := firstBool (sndBool train0)
private theorem itemOk2 : (leftPass book paymentL 7 flagL) item2 = true := firstBool (sndBool (sndBool train0))
private theorem itemOk3 : (leftPass book paymentL 7 flagL) item3 = true := firstBool (sndBool (sndBool (sndBool train0)))
private theorem itemOk4 : (leftPass book paymentL 7 flagL) item4 = true := firstBool (sndBool (sndBool (sndBool (sndBool train0))))
private theorem itemOk5 : (leftPass book paymentL 7 flagL) item5 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))
private theorem itemOk6 : (leftPass book paymentL 7 flagL) item6 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))
private theorem itemOk7 : (leftPass book paymentL 7 flagL) item7 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))
private theorem itemOk8 : (leftPass book paymentL 7 flagL) item8 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))))
private theorem itemOk9 : (leftPass book paymentL 7 flagL) item9 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))))
private theorem train10 : ((leftPass book paymentL 7 flagL) item10 && ((leftPass book paymentL 7 flagL) item11 && ((leftPass book paymentL 7 flagL) item12 && ((leftPass book paymentL 7 flagL) item13 && ((leftPass book paymentL 7 flagL) item14 && ((leftPass book paymentL 7 flagL) item15 && ((leftPass book paymentL 7 flagL) item16 && ((leftPass book paymentL 7 flagL) item17 && ((leftPass book paymentL 7 flagL) item18 && ((leftPass book paymentL 7 flagL) item19)))))))))) = true := by decide +kernel
private theorem itemOk10 : (leftPass book paymentL 7 flagL) item10 = true := firstBool train10
private theorem itemOk11 : (leftPass book paymentL 7 flagL) item11 = true := firstBool (sndBool train10)
private theorem itemOk12 : (leftPass book paymentL 7 flagL) item12 = true := firstBool (sndBool (sndBool train10))
private theorem itemOk13 : (leftPass book paymentL 7 flagL) item13 = true := firstBool (sndBool (sndBool (sndBool train10)))
private theorem itemOk14 : (leftPass book paymentL 7 flagL) item14 = true := firstBool (sndBool (sndBool (sndBool (sndBool train10))))
private theorem itemOk15 : (leftPass book paymentL 7 flagL) item15 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))
private theorem itemOk16 : (leftPass book paymentL 7 flagL) item16 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))
private theorem itemOk17 : (leftPass book paymentL 7 flagL) item17 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))
private theorem itemOk18 : (leftPass book paymentL 7 flagL) item18 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))))
private theorem itemOk19 : (leftPass book paymentL 7 flagL) item19 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))))
private theorem train20 : ((leftPass book paymentL 7 flagL) item20 && ((leftPass book paymentL 7 flagL) item21 && ((leftPass book paymentL 7 flagL) item22 && ((leftPass book paymentL 7 flagL) item23 && ((leftPass book paymentL 7 flagL) item24 && ((leftPass book paymentL 7 flagL) item25 && ((leftPass book paymentL 7 flagL) item26 && ((leftPass book paymentL 7 flagL) item27 && ((leftPass book paymentL 7 flagL) item28 && ((leftPass book paymentL 7 flagL) item29)))))))))) = true := by decide +kernel
private theorem itemOk20 : (leftPass book paymentL 7 flagL) item20 = true := firstBool train20
private theorem itemOk21 : (leftPass book paymentL 7 flagL) item21 = true := firstBool (sndBool train20)
private theorem itemOk22 : (leftPass book paymentL 7 flagL) item22 = true := firstBool (sndBool (sndBool train20))
private theorem itemOk23 : (leftPass book paymentL 7 flagL) item23 = true := firstBool (sndBool (sndBool (sndBool train20)))
private theorem itemOk24 : (leftPass book paymentL 7 flagL) item24 = true := firstBool (sndBool (sndBool (sndBool (sndBool train20))))
private theorem itemOk25 : (leftPass book paymentL 7 flagL) item25 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))
private theorem itemOk26 : (leftPass book paymentL 7 flagL) item26 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))
private theorem itemOk27 : (leftPass book paymentL 7 flagL) item27 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))
private theorem itemOk28 : (leftPass book paymentL 7 flagL) item28 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))))
private theorem itemOk29 : (leftPass book paymentL 7 flagL) item29 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))))
private theorem train30 : ((leftPass book paymentL 7 flagL) item30 && ((leftPass book paymentL 7 flagL) item31 && ((leftPass book paymentL 7 flagL) item32 && ((leftPass book paymentL 7 flagL) item33 && ((leftPass book paymentL 7 flagL) item34 && ((leftPass book paymentL 7 flagL) item35 && ((leftPass book paymentL 7 flagL) item36 && ((leftPass book paymentL 7 flagL) item37 && ((leftPass book paymentL 7 flagL) item38 && ((leftPass book paymentL 7 flagL) item39)))))))))) = true := by decide +kernel
private theorem itemOk30 : (leftPass book paymentL 7 flagL) item30 = true := firstBool train30
private theorem itemOk31 : (leftPass book paymentL 7 flagL) item31 = true := firstBool (sndBool train30)
private theorem itemOk32 : (leftPass book paymentL 7 flagL) item32 = true := firstBool (sndBool (sndBool train30))
private theorem itemOk33 : (leftPass book paymentL 7 flagL) item33 = true := firstBool (sndBool (sndBool (sndBool train30)))
private theorem itemOk34 : (leftPass book paymentL 7 flagL) item34 = true := firstBool (sndBool (sndBool (sndBool (sndBool train30))))
private theorem itemOk35 : (leftPass book paymentL 7 flagL) item35 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))
private theorem itemOk36 : (leftPass book paymentL 7 flagL) item36 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))
private theorem itemOk37 : (leftPass book paymentL 7 flagL) item37 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))
private theorem itemOk38 : (leftPass book paymentL 7 flagL) item38 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))))
private theorem itemOk39 : (leftPass book paymentL 7 flagL) item39 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))))
private theorem train40 : ((leftPass book paymentL 7 flagL) item40 && ((leftPass book paymentL 7 flagL) item41 && ((leftPass book paymentL 7 flagL) item42 && ((leftPass book paymentL 7 flagL) item43 && ((leftPass book paymentL 7 flagL) item44 && ((leftPass book paymentL 7 flagL) item45 && ((leftPass book paymentL 7 flagL) item46 && ((leftPass book paymentL 7 flagL) item47 && ((leftPass book paymentL 7 flagL) item48 && ((leftPass book paymentL 7 flagL) item49)))))))))) = true := by decide +kernel
private theorem itemOk40 : (leftPass book paymentL 7 flagL) item40 = true := firstBool train40
private theorem itemOk41 : (leftPass book paymentL 7 flagL) item41 = true := firstBool (sndBool train40)
private theorem itemOk42 : (leftPass book paymentL 7 flagL) item42 = true := firstBool (sndBool (sndBool train40))
private theorem itemOk43 : (leftPass book paymentL 7 flagL) item43 = true := firstBool (sndBool (sndBool (sndBool train40)))
private theorem itemOk44 : (leftPass book paymentL 7 flagL) item44 = true := firstBool (sndBool (sndBool (sndBool (sndBool train40))))
private theorem itemOk45 : (leftPass book paymentL 7 flagL) item45 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))
private theorem itemOk46 : (leftPass book paymentL 7 flagL) item46 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))
private theorem itemOk47 : (leftPass book paymentL 7 flagL) item47 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))
private theorem itemOk48 : (leftPass book paymentL 7 flagL) item48 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))))
private theorem itemOk49 : (leftPass book paymentL 7 flagL) item49 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))))
private theorem train50 : ((leftPass book paymentL 7 flagL) item50 && ((leftPass book paymentL 7 flagL) item51 && ((leftPass book paymentL 7 flagL) item52 && ((leftPass book paymentL 7 flagL) item53 && ((leftPass book paymentL 7 flagL) item54 && ((leftPass book paymentL 7 flagL) item55 && ((leftPass book paymentL 7 flagL) item56 && ((leftPass book paymentL 7 flagL) item57 && ((leftPass book paymentL 7 flagL) item58 && ((leftPass book paymentL 7 flagL) item59)))))))))) = true := by decide +kernel
private theorem itemOk50 : (leftPass book paymentL 7 flagL) item50 = true := firstBool train50
private theorem itemOk51 : (leftPass book paymentL 7 flagL) item51 = true := firstBool (sndBool train50)
private theorem itemOk52 : (leftPass book paymentL 7 flagL) item52 = true := firstBool (sndBool (sndBool train50))
private theorem itemOk53 : (leftPass book paymentL 7 flagL) item53 = true := firstBool (sndBool (sndBool (sndBool train50)))
private theorem itemOk54 : (leftPass book paymentL 7 flagL) item54 = true := firstBool (sndBool (sndBool (sndBool (sndBool train50))))
private theorem itemOk55 : (leftPass book paymentL 7 flagL) item55 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))
private theorem itemOk56 : (leftPass book paymentL 7 flagL) item56 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))
private theorem itemOk57 : (leftPass book paymentL 7 flagL) item57 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))
private theorem itemOk58 : (leftPass book paymentL 7 flagL) item58 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))))
private theorem itemOk59 : (leftPass book paymentL 7 flagL) item59 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))))
private theorem train60 : ((leftPass book paymentL 7 flagL) item60 && ((leftPass book paymentL 7 flagL) item61 && ((leftPass book paymentL 7 flagL) item62 && ((leftPass book paymentL 7 flagL) item63 && ((leftPass book paymentL 7 flagL) item64 && ((leftPass book paymentL 7 flagL) item65 && ((leftPass book paymentL 7 flagL) item66 && ((leftPass book paymentL 7 flagL) item67 && ((leftPass book paymentL 7 flagL) item68 && ((leftPass book paymentL 7 flagL) item69)))))))))) = true := by decide +kernel
private theorem itemOk60 : (leftPass book paymentL 7 flagL) item60 = true := firstBool train60
private theorem itemOk61 : (leftPass book paymentL 7 flagL) item61 = true := firstBool (sndBool train60)
private theorem itemOk62 : (leftPass book paymentL 7 flagL) item62 = true := firstBool (sndBool (sndBool train60))
private theorem itemOk63 : (leftPass book paymentL 7 flagL) item63 = true := firstBool (sndBool (sndBool (sndBool train60)))
private theorem itemOk64 : (leftPass book paymentL 7 flagL) item64 = true := firstBool (sndBool (sndBool (sndBool (sndBool train60))))
private theorem itemOk65 : (leftPass book paymentL 7 flagL) item65 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))
private theorem itemOk66 : (leftPass book paymentL 7 flagL) item66 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))
private theorem itemOk67 : (leftPass book paymentL 7 flagL) item67 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))
private theorem itemOk68 : (leftPass book paymentL 7 flagL) item68 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))))
private theorem itemOk69 : (leftPass book paymentL 7 flagL) item69 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))))
private theorem train70 : ((leftPass book paymentL 7 flagL) item70 && ((leftPass book paymentL 7 flagL) item71 && ((leftPass book paymentL 7 flagL) item72 && ((leftPass book paymentL 7 flagL) item73 && ((leftPass book paymentL 7 flagL) item74 && ((leftPass book paymentL 7 flagL) item75 && ((leftPass book paymentL 7 flagL) item76 && ((leftPass book paymentL 7 flagL) item77 && ((leftPass book paymentL 7 flagL) item78 && ((leftPass book paymentL 7 flagL) item79)))))))))) = true := by decide +kernel
private theorem itemOk70 : (leftPass book paymentL 7 flagL) item70 = true := firstBool train70
private theorem itemOk71 : (leftPass book paymentL 7 flagL) item71 = true := firstBool (sndBool train70)
private theorem itemOk72 : (leftPass book paymentL 7 flagL) item72 = true := firstBool (sndBool (sndBool train70))
private theorem itemOk73 : (leftPass book paymentL 7 flagL) item73 = true := firstBool (sndBool (sndBool (sndBool train70)))
private theorem itemOk74 : (leftPass book paymentL 7 flagL) item74 = true := firstBool (sndBool (sndBool (sndBool (sndBool train70))))
private theorem itemOk75 : (leftPass book paymentL 7 flagL) item75 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))
private theorem itemOk76 : (leftPass book paymentL 7 flagL) item76 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))
private theorem itemOk77 : (leftPass book paymentL 7 flagL) item77 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))
private theorem itemOk78 : (leftPass book paymentL 7 flagL) item78 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))))
private theorem itemOk79 : (leftPass book paymentL 7 flagL) item79 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))))
private theorem train80 : ((leftPass book paymentL 7 flagL) item80 && ((leftPass book paymentL 7 flagL) item81 && ((leftPass book paymentL 7 flagL) item82 && ((leftPass book paymentL 7 flagL) item83 && ((leftPass book paymentL 7 flagL) item84 && ((leftPass book paymentL 7 flagL) item85 && ((leftPass book paymentL 7 flagL) item86 && ((leftPass book paymentL 7 flagL) item87 && ((leftPass book paymentL 7 flagL) item88 && ((leftPass book paymentL 7 flagL) item89)))))))))) = true := by decide +kernel
private theorem itemOk80 : (leftPass book paymentL 7 flagL) item80 = true := firstBool train80
private theorem itemOk81 : (leftPass book paymentL 7 flagL) item81 = true := firstBool (sndBool train80)
private theorem itemOk82 : (leftPass book paymentL 7 flagL) item82 = true := firstBool (sndBool (sndBool train80))
private theorem itemOk83 : (leftPass book paymentL 7 flagL) item83 = true := firstBool (sndBool (sndBool (sndBool train80)))
private theorem itemOk84 : (leftPass book paymentL 7 flagL) item84 = true := firstBool (sndBool (sndBool (sndBool (sndBool train80))))
private theorem itemOk85 : (leftPass book paymentL 7 flagL) item85 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))
private theorem itemOk86 : (leftPass book paymentL 7 flagL) item86 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))
private theorem itemOk87 : (leftPass book paymentL 7 flagL) item87 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))
private theorem itemOk88 : (leftPass book paymentL 7 flagL) item88 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))))
private theorem itemOk89 : (leftPass book paymentL 7 flagL) item89 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))))
private theorem train90 : ((leftPass book paymentL 7 flagL) item90 && ((leftPass book paymentL 7 flagL) item91 && ((leftPass book paymentL 7 flagL) item92 && ((leftPass book paymentL 7 flagL) item93)))) = true := by decide +kernel
private theorem itemOk90 : (leftPass book paymentL 7 flagL) item90 = true := firstBool train90
private theorem itemOk91 : (leftPass book paymentL 7 flagL) item91 = true := firstBool (sndBool train90)
private theorem itemOk92 : (leftPass book paymentL 7 flagL) item92 = true := firstBool (sndBool (sndBool train90))
private theorem itemOk93 : (leftPass book paymentL 7 flagL) item93 = true := (sndBool (sndBool (sndBool train90)))
theorem okbranch57 : LeftTag (leftPass book paymentL 7 flagL) branch57 := (tagTree (k:=5) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item90 7239 p5 itemOk90) (@leafOk (leftPass book paymentL 7 flagL) item91 6623 p9 itemOk91)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item82 7239 p5 itemOk82) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item79 6007 p12 itemOk79) (@leafOk (leftPass book paymentL 7 flagL) item78 7239 p5 itemOk78)))) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item63 7860 p40 itemOk63) (@leafOk (leftPass book paymentL 7 flagL) item6 6623 p9 itemOk6)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item66 8479 p53 itemOk66) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item48 6623 p9 itemOk48) (@leafOk (leftPass book paymentL 7 flagL) item57 5391 p56 itemOk57)))))
theorem okbranch189 : LeftTag (leftPass book paymentL 7 flagL) branch189 := (tagTree (k:=8) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item75 7239 p5 itemOk75) (@leafOk (leftPass book paymentL 7 flagL) item61 5391 p56 itemOk61)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item77 6777 p58 itemOk77) (tagTree (k:=4) (@leafOk (leftPass book paymentL 7 flagL) item76 7239 p63 itemOk76) (@leafOk (leftPass book paymentL 7 flagL) item52 6323 p79 itemOk52)))) (tagTree (k:=3708) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item62 6623 p100 itemOk62) (tagTree (k:=8) (@leafOk (leftPass book paymentL 7 flagL) item67 6627 p127 itemOk67) (@leafOk (leftPass book paymentL 7 flagL) item39 4161 p163 itemOk39))) (tagTree (k:=1827) (@leafOk (leftPass book paymentL 7 flagL) item38 2924 p178 itemOk38) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item58 1079 p179 itemOk58) (@leafOk (leftPass book paymentL 7 flagL) item65 2928 p187 itemOk65)))))
theorem okbranch190 : LeftTag (leftPass book paymentL 7 flagL) branch190 := (tagTree (k:=11) okbranch57 okbranch189)
theorem okbranch264 : LeftTag (leftPass book paymentL 7 flagL) branch264 := (tagTree (k:=623) (tagTree (k:=26) (tagTree (k:=23) (@leafOk (leftPass book paymentL 7 flagL) item81 1695 p3 itemOk81) (@leafOk (leftPass book paymentL 7 flagL) item51 1677 p192 itemOk51)) (tagTree (k:=143) (@leafOk (leftPass book paymentL 7 flagL) item19 3549 p222 itemOk19) (tagTree (k:=445) (@leafOk (leftPass book paymentL 7 flagL) item53 3385 p245 itemOk53) (@leafOk (leftPass book paymentL 7 flagL) item93 1695 p248 itemOk93)))) (tagTree (k:=610) (tagTree (k:=154) (@leafOk (leftPass book paymentL 7 flagL) item61 2160 p252 itemOk61) (tagTree (k:=454) (@leafOk (leftPass book paymentL 7 flagL) item60 1 1 itemOk60) (@leafOk (leftPass book paymentL 7 flagL) item89 1079 p179 itemOk89))) (tagTree (k:=7) (@leafOk (leftPass book paymentL 7 flagL) item71 1080 p253 itemOk71) (tagTree (k:=608) (@leafOk (leftPass book paymentL 7 flagL) item74 1080 p260 itemOk74) (@leafOk (leftPass book paymentL 7 flagL) item80 463 p41 itemOk80)))))
theorem okbranch288 : LeftTag (leftPass book paymentL 7 flagL) branch288 := (tagTree (k:=615) (tagTree (k:=5) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item73 463 p41 itemOk73) (@leafOk (leftPass book paymentL 7 flagL) item60 463 p41 itemOk60)) (tagTree (k:=311) (@leafOk (leftPass book paymentL 7 flagL) item50 1703 p274 itemOk50) (tagTree (k:=298) (@leafOk (leftPass book paymentL 7 flagL) item72 763 p276 itemOk72) (@leafOk (leftPass book paymentL 7 flagL) item92 463 p41 itemOk92)))) (tagTree (k:=154) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item85 463 p277 itemOk85) (tagTree (k:=5) (@leafOk (leftPass book paymentL 7 flagL) item56 463 p41 itemOk56) (@leafOk (leftPass book paymentL 7 flagL) item47 1080 p283 itemOk47))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item84 1 1 itemOk84) (tagTree (k:=151) (@leafOk (leftPass book paymentL 7 flagL) item59 309 p1 itemOk59) (@leafOk (leftPass book paymentL 7 flagL) item83 1 1 itemOk83)))))
theorem okbranch289 : LeftTag (leftPass book paymentL 7 flagL) branch289 := (tagTree (k:=1849) okbranch264 okbranch288)
theorem okbranch290 : LeftTag (leftPass book paymentL 7 flagL) branch290 := (tagTree (k:=6163) okbranch190 okbranch289)
theorem okbranch303 : LeftTag (leftPass book paymentL 7 flagL) branch303 := (tagTree (k:=9) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item88 463 p188 itemOk88) (@leafOk (leftPass book paymentL 7 flagL) item64 1079 p179 itemOk64)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item55 463 p41 itemOk55) (tagTree (k:=5) (@leafOk (leftPass book paymentL 7 flagL) item2 463 p41 itemOk2) (@leafOk (leftPass book paymentL 7 flagL) item43 1089 p292 itemOk43)))) (tagTree (k:=610) (tagTree (k:=145) (@leafOk (leftPass book paymentL 7 flagL) item49 459 p293 itemOk49) (tagTree (k:=464) (@leafOk (leftPass book paymentL 7 flagL) item87 1 1 itemOk87) (@leafOk (leftPass book paymentL 7 flagL) item54 1079 p179 itemOk54))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item1 463 p41 itemOk1) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item5 463 p41 itemOk5) (@leafOk (leftPass book paymentL 7 flagL) item45 465 p295 itemOk45)))))
theorem okbranch448 : LeftTag (leftPass book paymentL 7 flagL) branch448 := (tagTree (k:=23) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item40 1089 p303 itemOk40) (@leafOk (leftPass book paymentL 7 flagL) item44 466 p304 itemOk44)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item37 1081 p310 itemOk37) (tagTree (k:=17) (@leafOk (leftPass book paymentL 7 flagL) item46 467 p313 itemOk46) (@leafOk (leftPass book paymentL 7 flagL) item18 2304 p328 itemOk18)))) (tagTree (k:=591) (tagTree (k:=131) (@leafOk (leftPass book paymentL 7 flagL) item17 5397 p430 itemOk17) (tagTree (k:=459) (@leafOk (leftPass book paymentL 7 flagL) item42 771 p431 itemOk42) (@leafOk (leftPass book paymentL 7 flagL) item0 1079 p179 itemOk0))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item4 463 p41 itemOk4) (tagTree (k:=4) (@leafOk (leftPass book paymentL 7 flagL) item10 463 p41 itemOk10) (@leafOk (leftPass book paymentL 7 flagL) item30 1694 p439 itemOk30)))))
theorem okbranch449 : LeftTag (leftPass book paymentL 7 flagL) branch449 := (tagTree (k:=622) okbranch303 okbranch448)
theorem okbranch487 : LeftTag (leftPass book paymentL 7 flagL) branch487 := (tagTree (k:=158) (tagTree (k:=153) (tagTree (k:=152) (@leafOk (leftPass book paymentL 7 flagL) item41 1 1 itemOk41) (@leafOk (leftPass book paymentL 7 flagL) item3 1079 p179 itemOk3)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item8 1695 p442 itemOk8) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item13 2157 p445 itemOk13) (@leafOk (leftPass book paymentL 7 flagL) item32 463 p277 itemOk32)))) (tagTree (k:=151) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item27 1079 p448 itemOk27) (tagTree (k:=146) (@leafOk (leftPass book paymentL 7 flagL) item23 4777 p473 itemOk23) (@leafOk (leftPass book paymentL 7 flagL) item9 309 p73 itemOk9))) (tagTree (k:=462) (@leafOk (leftPass book paymentL 7 flagL) item36 155 p0 itemOk36) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item33 1849 p476 itemOk33) (@leafOk (leftPass book paymentL 7 flagL) item28 3543 p4 itemOk28)))))
theorem okbranch495 : LeftTag (leftPass book paymentL 7 flagL) branch495 := (tagTree (k:=611) (tagTree (k:=25) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item25 4160 p481 itemOk25) (@leafOk (leftPass book paymentL 7 flagL) item21 4159 p44 itemOk21)) (tagTree (k:=125) (@leafOk (leftPass book paymentL 7 flagL) item16 3543 p4 itemOk16) (tagTree (k:=152) (@leafOk (leftPass book paymentL 7 flagL) item35 771 p482 itemOk35) (@leafOk (leftPass book paymentL 7 flagL) item7 617 p474 itemOk7)))) (tagTree (k:=8) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item12 617 p474 itemOk12) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item29 2311 p483 itemOk29) (@leafOk (leftPass book paymentL 7 flagL) item24 1079 p179 itemOk24))) (tagTree (k:=23) (@leafOk (leftPass book paymentL 7 flagL) item20 3543 p4 itemOk20) (tagTree (k:=431) (@leafOk (leftPass book paymentL 7 flagL) item15 2311 p483 itemOk15) (@leafOk (leftPass book paymentL 7 flagL) item11 617 p474 itemOk11)))))
theorem okbranch496 : LeftTag (leftPass book paymentL 7 flagL) branch496 := (tagTree (k:=775) okbranch487 okbranch495)
theorem okbranch497 : LeftTag (leftPass book paymentL 7 flagL) branch497 := (tagTree (k:=1700) okbranch449 okbranch496)
theorem okbranch498 : LeftTag (leftPass book paymentL 7 flagL) branch498 := (tagTree (k:=9243) okbranch290 okbranch497)
theorem okbranch513 : LeftTag (leftPass book paymentL 7 flagL) branch513 := (tagTree (k:=9384) (tagTree (k:=773) (tagTree (k:=308) (@leafOk (leftPass book paymentL 7 flagL) item31 1233 p475 itemOk31) (@leafOk (leftPass book paymentL 7 flagL) item34 771 p482 itemOk34)) (tagTree (k:=1854) (@leafOk (leftPass book paymentL 7 flagL) item26 2311 p483 itemOk26) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item22 465 p219 itemOk22) (@leafOk (leftPass book paymentL 7 flagL) item14 479 p488 itemOk14)))) (tagTree (k:=3) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item90 1079 p179 itemOk90) (@leafOk (leftPass book paymentL 7 flagL) item89 1695 p3 itemOk89)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item81 1695 p3 itemOk81) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item78 1079 p179 itemOk78) (@leafOk (leftPass book paymentL 7 flagL) item63 2317 p497 itemOk63)))))
theorem okbranch601 : LeftTag (leftPass book paymentL 7 flagL) branch601 := (tagTree (k:=6) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item51 1697 p506 itemOk51) (@leafOk (leftPass book paymentL 7 flagL) item66 2319 p516 itemOk66)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item48 2330 p519 itemOk48) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item58 1088 p521 itemOk58) (@leafOk (leftPass book paymentL 7 flagL) item75 617 p523 itemOk75)))) (tagTree (k:=7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item65 2312 p528 itemOk65) (tagTree (k:=5) (@leafOk (leftPass book paymentL 7 flagL) item76 463 p41 itemOk76) (@leafOk (leftPass book paymentL 7 flagL) item53 3532 p548 itemOk53))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item62 1378 p558 itemOk62) (tagTree (k:=8) (@leafOk (leftPass book paymentL 7 flagL) item67 309 p73 itemOk67) (@leafOk (leftPass book paymentL 7 flagL) item19 3550 p584 itemOk19)))))
theorem okbranch602 : LeftTag (leftPass book paymentL 7 flagL) branch602 := (tagTree (k:=9390) okbranch513 okbranch601)
theorem okbranch625 : LeftTag (leftPass book paymentL 7 flagL) branch625 := (tagTree (k:=1072) (tagTree (k:=457) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item52 625 p586 itemOk52) (@leafOk (leftPass book paymentL 7 flagL) item61 2620 p600 itemOk61)) (tagTree (k:=155) (@leafOk (leftPass book paymentL 7 flagL) item60 1079 p604 itemOk60) (tagTree (k:=456) (@leafOk (leftPass book paymentL 7 flagL) item6 1 1 itemOk6) (@leafOk (leftPass book paymentL 7 flagL) item93 1080 p253 itemOk93)))) (tagTree (k:=22) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item68 309 p1 itemOk68) (tagTree (k:=6) (@leafOk (leftPass book paymentL 7 flagL) item56 1 1 itemOk56) (@leafOk (leftPass book paymentL 7 flagL) item74 1080 p606 itemOk74))) (tagTree (k:=440) (@leafOk (leftPass book paymentL 7 flagL) item49 309 p73 itemOk49) (tagTree (k:=153) (@leafOk (leftPass book paymentL 7 flagL) item69 1 1 itemOk69) (@leafOk (leftPass book paymentL 7 flagL) item86 309 p73 itemOk86)))))
theorem okbranch653 : LeftTag (leftPass book paymentL 7 flagL) branch653 := (tagTree (k:=614) (tagTree (k:=5) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item73 309 p73 itemOk73) (@leafOk (leftPass book paymentL 7 flagL) item70 463 p41 itemOk70)) (tagTree (k:=148) (@leafOk (leftPass book paymentL 7 flagL) item50 1703 p615 itemOk50) (tagTree (k:=9) (@leafOk (leftPass book paymentL 7 flagL) item80 309 p73 itemOk80) (@leafOk (leftPass book paymentL 7 flagL) item72 917 p617 itemOk72)))) (tagTree (k:=8) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item92 463 p41 itemOk92) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item56 463 p41 itemOk56) (@leafOk (leftPass book paymentL 7 flagL) item59 463 p41 itemOk59))) (tagTree (k:=18) (@leafOk (leftPass book paymentL 7 flagL) item47 1080 p623 itemOk47) (tagTree (k:=591) (@leafOk (leftPass book paymentL 7 flagL) item40 2302 p633 itemOk40) (@leafOk (leftPass book paymentL 7 flagL) item88 463 p277 itemOk88)))))
theorem okbranch654 : LeftTag (leftPass book paymentL 7 flagL) branch654 := (tagTree (k:=1688) okbranch625 okbranch653)
theorem okbranch655 : LeftTag (leftPass book paymentL 7 flagL) branch655 := (tagTree (k:=9548) okbranch602 okbranch654)
theorem okbranch668 : LeftTag (leftPass book paymentL 7 flagL) branch668 := (tagTree (k:=615) (tagTree (k:=6) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item55 463 p41 itemOk55) (@leafOk (leftPass book paymentL 7 flagL) item2 463 p41 itemOk2)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item43 1094 p640 itemOk43) (tagTree (k:=145) (@leafOk (leftPass book paymentL 7 flagL) item49 309 p1 itemOk49) (@leafOk (leftPass book paymentL 7 flagL) item87 155 p0 itemOk87)))) (tagTree (k:=4) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item64 463 p41 itemOk64) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item1 463 p41 itemOk1) (@leafOk (leftPass book paymentL 7 flagL) item5 463 p41 itemOk5))) (tagTree (k:=5) (@leafOk (leftPass book paymentL 7 flagL) item45 463 p641 itemOk45) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item44 463 p41 itemOk44) (@leafOk (leftPass book paymentL 7 flagL) item46 467 p645 itemOk46)))))
theorem okbranch778 : LeftTag (leftPass book paymentL 7 flagL) branch778 := (tagTree (k:=600) (tagTree (k:=140) (tagTree (k:=8) (@leafOk (leftPass book paymentL 7 flagL) item18 2311 p662 itemOk18) (@leafOk (leftPass book paymentL 7 flagL) item17 5398 p745 itemOk17)) (tagTree (k:=157) (@leafOk (leftPass book paymentL 7 flagL) item42 771 p431 itemOk42) (tagTree (k:=301) (@leafOk (leftPass book paymentL 7 flagL) item37 770 p747 itemOk37) (@leafOk (leftPass book paymentL 7 flagL) item54 463 p41 itemOk54)))) (tagTree (k:=464) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item4 463 p41 itemOk4) (tagTree (k:=4) (@leafOk (leftPass book paymentL 7 flagL) item10 463 p41 itemOk10) (@leafOk (leftPass book paymentL 7 flagL) item30 1694 p754 itemOk30))) (tagTree (k:=151) (@leafOk (leftPass book paymentL 7 flagL) item41 1 1 itemOk41) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item0 463 p41 itemOk0) (@leafOk (leftPass book paymentL 7 flagL) item8 1 1 itemOk8)))))
theorem okbranch779 : LeftTag (leftPass book paymentL 7 flagL) branch779 := (tagTree (k:=634) okbranch668 okbranch778)
theorem okbranch813 : LeftTag (leftPass book paymentL 7 flagL) branch813 := (tagTree (k:=463) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item13 2157 p757 itemOk13) (@leafOk (leftPass book paymentL 7 flagL) item36 309 p1 itemOk36)) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item27 1079 p758 itemOk27) (tagTree (k:=146) (@leafOk (leftPass book paymentL 7 flagL) item23 4777 p772 itemOk23) (@leafOk (leftPass book paymentL 7 flagL) item9 309 p1 itemOk9)))) (tagTree (k:=156) (tagTree (k:=151) (@leafOk (leftPass book paymentL 7 flagL) item32 1 1 itemOk32) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item3 463 p41 itemOk3) (@leafOk (leftPass book paymentL 7 flagL) item33 617 p443 itemOk33))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item28 3543 p776 itemOk28) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item25 4160 p784 itemOk25) (@leafOk (leftPass book paymentL 7 flagL) item21 4159 p787 itemOk21)))))
theorem okbranch824 : LeftTag (leftPass book paymentL 7 flagL) branch824 := (tagTree (k:=594) (tagTree (k:=585) (tagTree (k:=125) (@leafOk (leftPass book paymentL 7 flagL) item16 3543 p791 itemOk16) (@leafOk (leftPass book paymentL 7 flagL) item35 771 p482 itemOk35)) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item8 463 p257 itemOk8) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item29 2311 p794 itemOk29) (@leafOk (leftPass book paymentL 7 flagL) item24 1079 p179 itemOk24)))) (tagTree (k:=455) (tagTree (k:=20) (@leafOk (leftPass book paymentL 7 flagL) item20 3543 p4 itemOk20) (tagTree (k:=279) (@leafOk (leftPass book paymentL 7 flagL) item14 465 p797 itemOk14) (@leafOk (leftPass book paymentL 7 flagL) item7 1 1 itemOk7))) (tagTree (k:=153) (@leafOk (leftPass book paymentL 7 flagL) item31 1 1 itemOk31) (tagTree (k:=31) (@leafOk (leftPass book paymentL 7 flagL) item12 1 1 itemOk12) (@leafOk (leftPass book paymentL 7 flagL) item15 2311 p483 itemOk15)))))
theorem okbranch825 : LeftTag (leftPass book paymentL 7 flagL) branch825 := (tagTree (k:=646) okbranch813 okbranch824)
theorem okbranch826 : LeftTag (leftPass book paymentL 7 flagL) branch826 := (tagTree (k:=1852) okbranch779 okbranch825)
theorem okbranch827 : LeftTag (leftPass book paymentL 7 flagL) branch827 := (tagTree (k:=12469) okbranch655 okbranch826)
theorem okbranch828 : LeftTag (leftPass book paymentL 7 flagL) branch828 := (tagTree (k:=12792) okbranch498 okbranch827)
theorem okbranch829 : LeftTag (leftPass book paymentL 7 flagL) branch829 := (tagTree (k:=2012) (tagTree (k:=158) (tagTree (k:=155) (@leafOk (leftPass book paymentL 7 flagL) item11 1 1 itemOk11) (@leafOk (leftPass book paymentL 7 flagL) item33 1 1 itemOk33)) (tagTree (k:=151) (@leafOk (leftPass book paymentL 7 flagL) item26 2311 p794 itemOk26) (tagTree (k:=308) (@leafOk (leftPass book paymentL 7 flagL) item34 155 p0 itemOk34) (@leafOk (leftPass book paymentL 7 flagL) item31 1 1 itemOk31)))) (tagTree (k:=6757) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item22 465 p219 itemOk22) (@leafOk (leftPass book paymentL 7 flagL) item14 479 p488 itemOk14)) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item90 1079 p179 itemOk90) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item81 1695 p3 itemOk81) (@leafOk (leftPass book paymentL 7 flagL) item78 1079 p179 itemOk78)))))
theorem okbranch863 : LeftTag (leftPass book paymentL 7 flagL) branch863 := (tagTree (k:=6) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item63 2317 p803 itemOk63) (@leafOk (leftPass book paymentL 7 flagL) item51 1697 p506 itemOk51)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item66 2319 p806 itemOk66) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item48 2330 p519 itemOk48) (@leafOk (leftPass book paymentL 7 flagL) item58 1088 p521 itemOk58)))) (tagTree (k:=7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item75 617 p523 itemOk75) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item65 2312 p528 itemOk65) (@leafOk (leftPass book paymentL 7 flagL) item76 463 p41 itemOk76))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item53 3532 p820 itemOk53) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item62 1532 p830 itemOk62) (@leafOk (leftPass book paymentL 7 flagL) item67 463 p41 itemOk67)))))
theorem okbranch864 : LeftTag (leftPass book paymentL 7 flagL) branch864 := (tagTree (k:=8774) okbranch829 okbranch863)
theorem okbranch891 : LeftTag (leftPass book paymentL 7 flagL) branch891 := (tagTree (k:=1202) (tagTree (k:=136) (tagTree (k:=134) (@leafOk (leftPass book paymentL 7 flagL) item19 3548 p846 itemOk19) (@leafOk (leftPass book paymentL 7 flagL) item52 625 p586 itemOk52)) (tagTree (k:=455) (@leafOk (leftPass book paymentL 7 flagL) item61 2312 p856 itemOk61) (tagTree (k:=155) (@leafOk (leftPass book paymentL 7 flagL) item60 1079 p604 itemOk60) (@leafOk (leftPass book paymentL 7 flagL) item6 1 1 itemOk6)))) (tagTree (k:=11) (tagTree (k:=4) (@leafOk (leftPass book paymentL 7 flagL) item93 1080 p253 itemOk93) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item68 309 p1 itemOk68) (@leafOk (leftPass book paymentL 7 flagL) item56 1 1 itemOk56))) (tagTree (k:=15) (@leafOk (leftPass book paymentL 7 flagL) item74 1080 p606 itemOk74) (tagTree (k:=440) (@leafOk (leftPass book paymentL 7 flagL) item49 1 1 itemOk49) (@leafOk (leftPass book paymentL 7 flagL) item69 1 1 itemOk69)))))
theorem okbranch896 : LeftTag (leftPass book paymentL 7 flagL) branch896 := (tagTree (k:=617) (tagTree (k:=5) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item73 309 p1 itemOk73) (@leafOk (leftPass book paymentL 7 flagL) item70 463 p41 itemOk70)) (tagTree (k:=157) (@leafOk (leftPass book paymentL 7 flagL) item50 1703 p615 itemOk50) (tagTree (k:=452) (@leafOk (leftPass book paymentL 7 flagL) item72 155 p0 itemOk72) (@leafOk (leftPass book paymentL 7 flagL) item92 463 p41 itemOk92)))) (tagTree (k:=23) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item56 463 p41 itemOk56) (tagTree (k:=4) (@leafOk (leftPass book paymentL 7 flagL) item59 463 p41 itemOk59) (@leafOk (leftPass book paymentL 7 flagL) item47 1080 p623 itemOk47))) (tagTree (k:=591) (@leafOk (leftPass book paymentL 7 flagL) item40 2302 p860 itemOk40) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item88 463 p277 itemOk88) (@leafOk (leftPass book paymentL 7 flagL) item2 463 p41 itemOk2)))))
theorem okbranch897 : LeftTag (leftPass book paymentL 7 flagL) branch897 := (tagTree (k:=1822) okbranch891 okbranch896)
theorem okbranch898 : LeftTag (leftPass book paymentL 7 flagL) branch898 := (tagTree (k:=8799) okbranch864 okbranch897)
theorem okbranch982 : LeftTag (leftPass book paymentL 7 flagL) branch982 := (tagTree (k:=613) (tagTree (k:=146) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item43 1094 p640 itemOk43) (@leafOk (leftPass book paymentL 7 flagL) item49 309 p1 itemOk49)) (tagTree (k:=463) (@leafOk (leftPass book paymentL 7 flagL) item87 155 p0 itemOk87) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item64 463 p41 itemOk64) (@leafOk (leftPass book paymentL 7 flagL) item5 463 p41 itemOk5)))) (tagTree (k:=15) (tagTree (k:=5) (@leafOk (leftPass book paymentL 7 flagL) item45 463 p862 itemOk45) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item44 463 p41 itemOk44) (@leafOk (leftPass book paymentL 7 flagL) item46 467 p863 itemOk46))) (tagTree (k:=9) (@leafOk (leftPass book paymentL 7 flagL) item18 2311 p874 itemOk18) (tagTree (k:=288) (@leafOk (leftPass book paymentL 7 flagL) item17 5397 p943 itemOk17) (@leafOk (leftPass book paymentL 7 flagL) item37 770 p747 itemOk37)))))
theorem okbranch985 : LeftTag (leftPass book paymentL 7 flagL) branch985 := (tagTree (k:=767) (tagTree (k:=153) (tagTree (k:=150) (@leafOk (leftPass book paymentL 7 flagL) item42 463 p41 itemOk42) (@leafOk (leftPass book paymentL 7 flagL) item54 463 p41 itemOk54)) (tagTree (k:=4) (@leafOk (leftPass book paymentL 7 flagL) item10 463 p41 itemOk10) (tagTree (k:=459) (@leafOk (leftPass book paymentL 7 flagL) item30 1694 p754 itemOk30) (@leafOk (leftPass book paymentL 7 flagL) item41 1 1 itemOk41)))) (tagTree (k:=7) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item0 463 p41 itemOk0) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item13 463 p41 itemOk13) (@leafOk (leftPass book paymentL 7 flagL) item36 309 p1 itemOk36))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item27 1079 p758 itemOk27) (tagTree (k:=456) (@leafOk (leftPass book paymentL 7 flagL) item23 4777 p945 itemOk23) (@leafOk (leftPass book paymentL 7 flagL) item32 1 1 itemOk32)))))
theorem okbranch986 : LeftTag (leftPass book paymentL 7 flagL) branch986 := (tagTree (k:=1076) okbranch982 okbranch985)
theorem okbranch998 : LeftTag (leftPass book paymentL 7 flagL) branch998 := (tagTree (k:=32) (tagTree (k:=5) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item3 463 p41 itemOk3) (@leafOk (leftPass book paymentL 7 flagL) item33 463 p277 itemOk33)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item28 1695 p3 itemOk28) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item25 3544 p953 itemOk25) (@leafOk (leftPass book paymentL 7 flagL) item21 4159 p44 itemOk21)))) (tagTree (k:=588) (tagTree (k:=125) (@leafOk (leftPass book paymentL 7 flagL) item16 3543 p956 itemOk16) (tagTree (k:=460) (@leafOk (leftPass book paymentL 7 flagL) item35 155 p0 itemOk35) (@leafOk (leftPass book paymentL 7 flagL) item8 463 p257 itemOk8))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item29 463 p41 itemOk29) (tagTree (k:=4) (@leafOk (leftPass book paymentL 7 flagL) item24 1079 p179 itemOk24) (@leafOk (leftPass book paymentL 7 flagL) item20 3543 p4 itemOk20)))))
theorem okbranch1002 : LeftTag (leftPass book paymentL 7 flagL) branch1002 := (tagTree (k:=1065) (tagTree (k:=603) (tagTree (k:=294) (@leafOk (leftPass book paymentL 7 flagL) item14 480 p959 itemOk14) (@leafOk (leftPass book paymentL 7 flagL) item7 1 1 itemOk7)) (tagTree (k:=31) (@leafOk (leftPass book paymentL 7 flagL) item12 1 1 itemOk12) (tagTree (k:=123) (@leafOk (leftPass book paymentL 7 flagL) item15 2311 p483 itemOk15) (@leafOk (leftPass book paymentL 7 flagL) item13 155 p0 itemOk13)))) (tagTree (k:=309) (tagTree (k:=155) (@leafOk (leftPass book paymentL 7 flagL) item11 1 1 itemOk11) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item33 1 1 itemOk33) (@leafOk (leftPass book paymentL 7 flagL) item26 463 p41 itemOk26))) (tagTree (k:=308) (@leafOk (leftPass book paymentL 7 flagL) item34 155 p0 itemOk34) (tagTree (k:=155) (@leafOk (leftPass book paymentL 7 flagL) item31 1 1 itemOk31) (@leafOk (leftPass book paymentL 7 flagL) item29 463 p41 itemOk29)))))
theorem okbranch1003 : LeftTag (leftPass book paymentL 7 flagL) branch1003 := (tagTree (k:=631) okbranch998 okbranch1002)
theorem okbranch1004 : LeftTag (leftPass book paymentL 7 flagL) branch1004 := (tagTree (k:=2460) okbranch986 okbranch1003)
theorem okbranch1005 : LeftTag (leftPass book paymentL 7 flagL) branch1005 := (tagTree (k:=11860) okbranch898 okbranch1004)
theorem okbranch1018 : LeftTag (leftPass book paymentL 7 flagL) branch1018 := (tagTree (k:=6765) (tagTree (k:=623) (tagTree (k:=617) (@leafOk (leftPass book paymentL 7 flagL) item28 463 p41 itemOk28) (@leafOk (leftPass book paymentL 7 flagL) item26 463 p41 itemOk26)) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item22 465 p219 itemOk22) (tagTree (k:=6138) (@leafOk (leftPass book paymentL 7 flagL) item14 479 p488 itemOk14) (@leafOk (leftPass book paymentL 7 flagL) item90 1695 p3 itemOk90)))) (tagTree (k:=3) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item91 1079 p179 itemOk91) (@leafOk (leftPass book paymentL 7 flagL) item79 463 p41 itemOk79)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item78 1695 p3 itemOk78) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item63 2316 p971 itemOk63) (@leafOk (leftPass book paymentL 7 flagL) item6 1079 p179 itemOk6)))))
theorem okbranch1034 : LeftTag (leftPass book paymentL 7 flagL) branch1034 := (tagTree (k:=6) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item66 2935 p974 itemOk66) (@leafOk (leftPass book paymentL 7 flagL) item48 1079 p179 itemOk48)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item58 1079 p179 itemOk58) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item75 1695 p977 itemOk75) (@leafOk (leftPass book paymentL 7 flagL) item65 2928 p187 itemOk65)))) (tagTree (k:=6) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item77 1233 p54 itemOk77) (tagTree (k:=4) (@leafOk (leftPass book paymentL 7 flagL) item76 1695 p980 itemOk76) (@leafOk (leftPass book paymentL 7 flagL) item52 933 p982 itemOk52))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item62 1079 p97 itemOk62) (tagTree (k:=8) (@leafOk (leftPass book paymentL 7 flagL) item67 1083 p124 itemOk67) (@leafOk (leftPass book paymentL 7 flagL) item38 1079 p986 itemOk38)))))
theorem okbranch1035 : LeftTag (leftPass book paymentL 7 flagL) branch1035 := (tagTree (k:=6771) okbranch1018 okbranch1034)
theorem okbranch1072 : LeftTag (leftPass book paymentL 7 flagL) branch1072 := (tagTree (k:=623) (tagTree (k:=26) (tagTree (k:=23) (@leafOk (leftPass book paymentL 7 flagL) item81 1695 p3 itemOk81) (@leafOk (leftPass book paymentL 7 flagL) item51 1677 p990 itemOk51)) (tagTree (k:=143) (@leafOk (leftPass book paymentL 7 flagL) item19 3549 p1008 itemOk19) (tagTree (k:=445) (@leafOk (leftPass book paymentL 7 flagL) item53 3385 p1019 itemOk53) (@leafOk (leftPass book paymentL 7 flagL) item93 1695 p248 itemOk93)))) (tagTree (k:=617) (tagTree (k:=154) (@leafOk (leftPass book paymentL 7 flagL) item61 2160 p1022 itemOk61) (tagTree (k:=456) (@leafOk (leftPass book paymentL 7 flagL) item60 1 1 itemOk60) (@leafOk (leftPass book paymentL 7 flagL) item71 1080 p253 itemOk71))) (tagTree (k:=607) (@leafOk (leftPass book paymentL 7 flagL) item74 1080 p260 itemOk74) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item89 463 p41 itemOk89) (@leafOk (leftPass book paymentL 7 flagL) item73 463 p41 itemOk73)))))
theorem okbranch1076 : LeftTag (leftPass book paymentL 7 flagL) branch1076 := (tagTree (k:=615) (tagTree (k:=314) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item60 463 p41 itemOk60) (@leafOk (leftPass book paymentL 7 flagL) item50 1703 p274 itemOk50)) (tagTree (k:=298) (@leafOk (leftPass book paymentL 7 flagL) item72 1 1 itemOk72) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item92 463 p41 itemOk92) (@leafOk (leftPass book paymentL 7 flagL) item85 463 p277 itemOk85)))) (tagTree (k:=152) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item56 463 p41 itemOk56) (tagTree (k:=4) (@leafOk (leftPass book paymentL 7 flagL) item59 463 p41 itemOk59) (@leafOk (leftPass book paymentL 7 flagL) item47 1080 p1025 itemOk47))) (tagTree (k:=154) (@leafOk (leftPass book paymentL 7 flagL) item84 1 1 itemOk84) (tagTree (k:=308) (@leafOk (leftPass book paymentL 7 flagL) item83 1 1 itemOk83) (@leafOk (leftPass book paymentL 7 flagL) item88 463 p188 itemOk88)))))
theorem okbranch1077 : LeftTag (leftPass book paymentL 7 flagL) branch1077 := (tagTree (k:=1851) okbranch1072 okbranch1076)
theorem okbranch1078 : LeftTag (leftPass book paymentL 7 flagL) branch1078 := (tagTree (k:=7383) okbranch1035 okbranch1077)
theorem okbranch1081 : LeftTag (leftPass book paymentL 7 flagL) branch1081 := (tagTree (k:=617) (tagTree (k:=7) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item64 1079 p179 itemOk64) (@leafOk (leftPass book paymentL 7 flagL) item2 463 p41 itemOk2)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item43 1089 p292 itemOk43) (tagTree (k:=145) (@leafOk (leftPass book paymentL 7 flagL) item49 459 p293 itemOk49) (@leafOk (leftPass book paymentL 7 flagL) item87 1 1 itemOk87)))) (tagTree (k:=4) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item54 1079 p179 itemOk54) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item5 463 p41 itemOk5) (@leafOk (leftPass book paymentL 7 flagL) item45 465 p295 itemOk45))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item40 1089 p303 itemOk40) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item44 466 p304 itemOk44) (@leafOk (leftPass book paymentL 7 flagL) item37 1081 p1027 itemOk37)))))
theorem okbranch1164 : LeftTag (leftPass book paymentL 7 flagL) branch1164 := (tagTree (k:=610) (tagTree (k:=18) (tagTree (k:=17) (@leafOk (leftPass book paymentL 7 flagL) item46 467 p1028 itemOk46) (@leafOk (leftPass book paymentL 7 flagL) item18 2304 p1039 itemOk18)) (tagTree (k:=131) (@leafOk (leftPass book paymentL 7 flagL) item17 5396 p1108 itemOk17) (tagTree (k:=459) (@leafOk (leftPass book paymentL 7 flagL) item42 771 p431 itemOk42) (@leafOk (leftPass book paymentL 7 flagL) item0 1079 p179 itemOk0)))) (tagTree (k:=615) (tagTree (k:=4) (@leafOk (leftPass book paymentL 7 flagL) item10 463 p41 itemOk10) (tagTree (k:=459) (@leafOk (leftPass book paymentL 7 flagL) item30 1694 p439 itemOk30) (@leafOk (leftPass book paymentL 7 flagL) item41 1 1 itemOk41))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item3 1079 p179 itemOk3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 7 flagL) item13 2157 p1109 itemOk13) (@leafOk (leftPass book paymentL 7 flagL) item32 463 p277 itemOk32)))))
theorem okbranch1165 : LeftTag (leftPass book paymentL 7 flagL) branch1165 := (tagTree (k:=626) okbranch1081 okbranch1164)
theorem okbranch1178 : LeftTag (leftPass book paymentL 7 flagL) branch1178 := (tagTree (k:=615) (tagTree (k:=151) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item27 1079 p448 itemOk27) (@leafOk (leftPass book paymentL 7 flagL) item23 4777 p473 itemOk23)) (tagTree (k:=460) (@leafOk (leftPass book paymentL 7 flagL) item36 155 p0 itemOk36) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item8 1079 p1110 itemOk8) (@leafOk (leftPass book paymentL 7 flagL) item33 1849 p1111 itemOk33)))) (tagTree (k:=27) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item28 3543 p1114 itemOk28) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item25 4159 p1121 itemOk25) (@leafOk (leftPass book paymentL 7 flagL) item21 4159 p44 itemOk21))) (tagTree (k:=125) (@leafOk (leftPass book paymentL 7 flagL) item16 3543 p1114 itemOk16) (tagTree (k:=152) (@leafOk (leftPass book paymentL 7 flagL) item35 155 p0 itemOk35) (@leafOk (leftPass book paymentL 7 flagL) item7 617 p474 itemOk7)))))
theorem okbranch1182 : LeftTag (leftPass book paymentL 7 flagL) branch1182 := (tagTree (k:=462) (tagTree (k:=4) (tagTree (k:=2) (@leafOk (leftPass book paymentL 7 flagL) item12 617 p474 itemOk12) (@leafOk (leftPass book paymentL 7 flagL) item29 2311 p1124 itemOk29)) (tagTree (k:=4) (@leafOk (leftPass book paymentL 7 flagL) item24 1079 p179 itemOk24) (tagTree (k:=23) (@leafOk (leftPass book paymentL 7 flagL) item20 3543 p4 itemOk20) (@leafOk (leftPass book paymentL 7 flagL) item15 1695 p3 itemOk15)))) (tagTree (k:=774) (tagTree (k:=309) (@leafOk (leftPass book paymentL 7 flagL) item11 617 p474 itemOk11) (tagTree (k:=308) (@leafOk (leftPass book paymentL 7 flagL) item34 771 p482 itemOk34) (@leafOk (leftPass book paymentL 7 flagL) item31 617 p474 itemOk31))) (tagTree (k:=1854) (@leafOk (leftPass book paymentL 7 flagL) item26 2311 p1124 itemOk26) (tagTree (k:=3) (@leafOk (leftPass book paymentL 7 flagL) item22 465 p219 itemOk22) (@leafOk (leftPass book paymentL 7 flagL) item14 479 p488 itemOk14)))))
theorem okbranch1183 : LeftTag (leftPass book paymentL 7 flagL) branch1183 := (tagTree (k:=1228) okbranch1178 okbranch1182)
theorem okbranch1184 : LeftTag (leftPass book paymentL 7 flagL) branch1184 := (tagTree (k:=1857) okbranch1165 okbranch1183)
theorem okbranch1185 : LeftTag (leftPass book paymentL 7 flagL) branch1185 := (tagTree (k:=10464) okbranch1078 okbranch1184)
theorem okbranch1186 : LeftTag (leftPass book paymentL 7 flagL) branch1186 := (tagTree (k:=17405) okbranch1005 okbranch1185)
theorem okbranch1187 : LeftTag (leftPass book paymentL 7 flagL) branch1187 := (tagTree (k:=29423) okbranch828 okbranch1186)
theorem okforest : LeftTag (leftPass book paymentL 7 flagL) forest := (tagShift (k:=77) okbranch1187)
theorem side0to4 : RegionTag forest book 7 flagR c0722 0 4 := ⟨by decide +kernel⟩
theorem side4to8 : RegionTag forest book 7 flagR c0722 4 4 := ⟨by decide +kernel⟩
theorem side0to8 : RegionTag forest book 7 flagR c0722 0 8 := tagJoin side0to4 side4to8
theorem side8to12 : RegionTag forest book 7 flagR c0722 8 4 := ⟨by decide +kernel⟩
theorem side12to14 : RegionTag forest book 7 flagR c0722 12 2 := ⟨by decide +kernel⟩
theorem side14to18 : RegionTag forest book 7 flagR c0722 14 4 := ⟨by decide +kernel⟩
theorem side12to18 : RegionTag forest book 7 flagR c0722 12 6 := tagJoin side12to14 side14to18
theorem side8to18 : RegionTag forest book 7 flagR c0722 8 10 := tagJoin side8to12 side12to18
theorem side0to18 : RegionTag forest book 7 flagR c0722 0 18 := tagJoin side0to8 side8to18
theorem side18to22 : RegionTag forest book 7 flagR c0722 18 4 := ⟨by decide +kernel⟩
theorem side22to24 : RegionTag forest book 7 flagR c0722 22 2 := ⟨by decide +kernel⟩
theorem side24to28 : RegionTag forest book 7 flagR c0722 24 4 := ⟨by decide +kernel⟩
theorem side22to28 : RegionTag forest book 7 flagR c0722 22 6 := tagJoin side22to24 side24to28
theorem side18to28 : RegionTag forest book 7 flagR c0722 18 10 := tagJoin side18to22 side22to28
theorem side28to32 : RegionTag forest book 7 flagR c0722 28 4 := ⟨by decide +kernel⟩
theorem side32to34 : RegionTag forest book 7 flagR c0722 32 2 := ⟨by decide +kernel⟩
theorem side34to38 : RegionTag forest book 7 flagR c0722 34 4 := ⟨by decide +kernel⟩
theorem side32to38 : RegionTag forest book 7 flagR c0722 32 6 := tagJoin side32to34 side34to38
theorem side28to38 : RegionTag forest book 7 flagR c0722 28 10 := tagJoin side28to32 side32to38
theorem side18to38 : RegionTag forest book 7 flagR c0722 18 20 := tagJoin side18to28 side28to38
theorem side0to38 : RegionTag forest book 7 flagR c0722 0 38 := tagJoin side0to18 side18to38
theorem side38to42 : RegionTag forest book 7 flagR c0722 38 4 := ⟨by decide +kernel⟩
theorem side42to46 : RegionTag forest book 7 flagR c0722 42 4 := ⟨by decide +kernel⟩
theorem side38to46 : RegionTag forest book 7 flagR c0722 38 8 := tagJoin side38to42 side42to46
theorem side46to50 : RegionTag forest book 7 flagR c0722 46 4 := ⟨by decide +kernel⟩
theorem side50to52 : RegionTag forest book 7 flagR c0722 50 2 := ⟨by decide +kernel⟩
theorem side52to56 : RegionTag forest book 7 flagR c0722 52 4 := ⟨by decide +kernel⟩
theorem side50to56 : RegionTag forest book 7 flagR c0722 50 6 := tagJoin side50to52 side52to56
theorem side46to56 : RegionTag forest book 7 flagR c0722 46 10 := tagJoin side46to50 side50to56
theorem side38to56 : RegionTag forest book 7 flagR c0722 38 18 := tagJoin side38to46 side46to56
theorem side56to60 : RegionTag forest book 7 flagR c0722 56 4 := ⟨by decide +kernel⟩
theorem side60to62 : RegionTag forest book 7 flagR c0722 60 2 := ⟨by decide +kernel⟩
theorem side62to66 : RegionTag forest book 7 flagR c0722 62 4 := ⟨by decide +kernel⟩
theorem side60to66 : RegionTag forest book 7 flagR c0722 60 6 := tagJoin side60to62 side62to66
theorem side56to66 : RegionTag forest book 7 flagR c0722 56 10 := tagJoin side56to60 side60to66
theorem side66to70 : RegionTag forest book 7 flagR c0722 66 4 := ⟨by decide +kernel⟩
theorem side70to72 : RegionTag forest book 7 flagR c0722 70 2 := ⟨by decide +kernel⟩
theorem side72to76 : RegionTag forest book 7 flagR c0722 72 4 := ⟨by decide +kernel⟩
theorem side70to76 : RegionTag forest book 7 flagR c0722 70 6 := tagJoin side70to72 side72to76
theorem side66to76 : RegionTag forest book 7 flagR c0722 66 10 := tagJoin side66to70 side70to76
theorem side56to76 : RegionTag forest book 7 flagR c0722 56 20 := tagJoin side56to66 side66to76
theorem side38to76 : RegionTag forest book 7 flagR c0722 38 38 := tagJoin side38to56 side56to76
theorem side0to76 : RegionTag forest book 7 flagR c0722 0 76 := tagJoin side0to38 side38to76
theorem side76to80 : RegionTag forest book 7 flagR c0722 76 4 := ⟨by decide +kernel⟩
theorem side80to84 : RegionTag forest book 7 flagR c0722 80 4 := ⟨by decide +kernel⟩
theorem side76to84 : RegionTag forest book 7 flagR c0722 76 8 := tagJoin side76to80 side80to84
theorem side84to88 : RegionTag forest book 7 flagR c0722 84 4 := ⟨by decide +kernel⟩
theorem side88to90 : RegionTag forest book 7 flagR c0722 88 2 := ⟨by decide +kernel⟩
theorem side90to94 : RegionTag forest book 7 flagR c0722 90 4 := ⟨by decide +kernel⟩
theorem side88to94 : RegionTag forest book 7 flagR c0722 88 6 := tagJoin side88to90 side90to94
theorem side84to94 : RegionTag forest book 7 flagR c0722 84 10 := tagJoin side84to88 side88to94
theorem side76to94 : RegionTag forest book 7 flagR c0722 76 18 := tagJoin side76to84 side84to94
theorem side94to98 : RegionTag forest book 7 flagR c0722 94 4 := ⟨by decide +kernel⟩
theorem side98to100 : RegionTag forest book 7 flagR c0722 98 2 := ⟨by decide +kernel⟩
theorem side100to104 : RegionTag forest book 7 flagR c0722 100 4 := ⟨by decide +kernel⟩
theorem side98to104 : RegionTag forest book 7 flagR c0722 98 6 := tagJoin side98to100 side100to104
theorem side94to104 : RegionTag forest book 7 flagR c0722 94 10 := tagJoin side94to98 side98to104
theorem side104to108 : RegionTag forest book 7 flagR c0722 104 4 := ⟨by decide +kernel⟩
theorem side108to110 : RegionTag forest book 7 flagR c0722 108 2 := ⟨by decide +kernel⟩
theorem side110to114 : RegionTag forest book 7 flagR c0722 110 4 := ⟨by decide +kernel⟩
theorem side108to114 : RegionTag forest book 7 flagR c0722 108 6 := tagJoin side108to110 side110to114
theorem side104to114 : RegionTag forest book 7 flagR c0722 104 10 := tagJoin side104to108 side108to114
theorem side94to114 : RegionTag forest book 7 flagR c0722 94 20 := tagJoin side94to104 side104to114
theorem side76to114 : RegionTag forest book 7 flagR c0722 76 38 := tagJoin side76to94 side94to114
theorem side114to118 : RegionTag forest book 7 flagR c0722 114 4 := ⟨by decide +kernel⟩
theorem side118to122 : RegionTag forest book 7 flagR c0722 118 4 := ⟨by decide +kernel⟩
theorem side114to122 : RegionTag forest book 7 flagR c0722 114 8 := tagJoin side114to118 side118to122
theorem side122to126 : RegionTag forest book 7 flagR c0722 122 4 := ⟨by decide +kernel⟩
theorem side126to128 : RegionTag forest book 7 flagR c0722 126 2 := ⟨by decide +kernel⟩
theorem side128to132 : RegionTag forest book 7 flagR c0722 128 4 := ⟨by decide +kernel⟩
theorem side126to132 : RegionTag forest book 7 flagR c0722 126 6 := tagJoin side126to128 side128to132
theorem side122to132 : RegionTag forest book 7 flagR c0722 122 10 := tagJoin side122to126 side126to132
theorem side114to132 : RegionTag forest book 7 flagR c0722 114 18 := tagJoin side114to122 side122to132
theorem side132to136 : RegionTag forest book 7 flagR c0722 132 4 := ⟨by decide +kernel⟩
theorem side136to138 : RegionTag forest book 7 flagR c0722 136 2 := ⟨by decide +kernel⟩
theorem side138to142 : RegionTag forest book 7 flagR c0722 138 4 := ⟨by decide +kernel⟩
theorem side136to142 : RegionTag forest book 7 flagR c0722 136 6 := tagJoin side136to138 side138to142
theorem side132to142 : RegionTag forest book 7 flagR c0722 132 10 := tagJoin side132to136 side136to142
theorem side142to146 : RegionTag forest book 7 flagR c0722 142 4 := ⟨by decide +kernel⟩
theorem side146to148 : RegionTag forest book 7 flagR c0722 146 2 := ⟨by decide +kernel⟩
theorem side148to152 : RegionTag forest book 7 flagR c0722 148 4 := ⟨by decide +kernel⟩
theorem side146to152 : RegionTag forest book 7 flagR c0722 146 6 := tagJoin side146to148 side148to152
theorem side142to152 : RegionTag forest book 7 flagR c0722 142 10 := tagJoin side142to146 side146to152
theorem side132to152 : RegionTag forest book 7 flagR c0722 132 20 := tagJoin side132to142 side142to152
theorem side114to152 : RegionTag forest book 7 flagR c0722 114 38 := tagJoin side114to132 side132to152
theorem side76to152 : RegionTag forest book 7 flagR c0722 76 76 := tagJoin side76to114 side114to152
theorem side0to152 : RegionTag forest book 7 flagR c0722 0 152 := tagJoin side0to76 side76to152
theorem side152to156 : RegionTag forest book 7 flagR c0722 152 4 := ⟨by decide +kernel⟩
theorem side156to160 : RegionTag forest book 7 flagR c0722 156 4 := ⟨by decide +kernel⟩
theorem side152to160 : RegionTag forest book 7 flagR c0722 152 8 := tagJoin side152to156 side156to160
theorem side160to164 : RegionTag forest book 7 flagR c0722 160 4 := ⟨by decide +kernel⟩
theorem side164to166 : RegionTag forest book 7 flagR c0722 164 2 := ⟨by decide +kernel⟩
theorem side166to170 : RegionTag forest book 7 flagR c0722 166 4 := ⟨by decide +kernel⟩
theorem side164to170 : RegionTag forest book 7 flagR c0722 164 6 := tagJoin side164to166 side166to170
theorem side160to170 : RegionTag forest book 7 flagR c0722 160 10 := tagJoin side160to164 side164to170
theorem side152to170 : RegionTag forest book 7 flagR c0722 152 18 := tagJoin side152to160 side160to170
theorem side170to174 : RegionTag forest book 7 flagR c0722 170 4 := ⟨by decide +kernel⟩
theorem side174to176 : RegionTag forest book 7 flagR c0722 174 2 := ⟨by decide +kernel⟩
theorem side176to180 : RegionTag forest book 7 flagR c0722 176 4 := ⟨by decide +kernel⟩
theorem side174to180 : RegionTag forest book 7 flagR c0722 174 6 := tagJoin side174to176 side176to180
theorem side170to180 : RegionTag forest book 7 flagR c0722 170 10 := tagJoin side170to174 side174to180
theorem side180to184 : RegionTag forest book 7 flagR c0722 180 4 := ⟨by decide +kernel⟩
theorem side184to186 : RegionTag forest book 7 flagR c0722 184 2 := ⟨by decide +kernel⟩
theorem side186to190 : RegionTag forest book 7 flagR c0722 186 4 := ⟨by decide +kernel⟩
theorem side184to190 : RegionTag forest book 7 flagR c0722 184 6 := tagJoin side184to186 side186to190
theorem side180to190 : RegionTag forest book 7 flagR c0722 180 10 := tagJoin side180to184 side184to190
theorem side170to190 : RegionTag forest book 7 flagR c0722 170 20 := tagJoin side170to180 side180to190
theorem side152to190 : RegionTag forest book 7 flagR c0722 152 38 := tagJoin side152to170 side170to190
theorem side190to194 : RegionTag forest book 7 flagR c0722 190 4 := ⟨by decide +kernel⟩
theorem side194to198 : RegionTag forest book 7 flagR c0722 194 4 := ⟨by decide +kernel⟩
theorem side190to198 : RegionTag forest book 7 flagR c0722 190 8 := tagJoin side190to194 side194to198
theorem side198to202 : RegionTag forest book 7 flagR c0722 198 4 := ⟨by decide +kernel⟩
theorem side202to204 : RegionTag forest book 7 flagR c0722 202 2 := ⟨by decide +kernel⟩
theorem side204to208 : RegionTag forest book 7 flagR c0722 204 4 := ⟨by decide +kernel⟩
theorem side202to208 : RegionTag forest book 7 flagR c0722 202 6 := tagJoin side202to204 side204to208
theorem side198to208 : RegionTag forest book 7 flagR c0722 198 10 := tagJoin side198to202 side202to208
theorem side190to208 : RegionTag forest book 7 flagR c0722 190 18 := tagJoin side190to198 side198to208
theorem side208to212 : RegionTag forest book 7 flagR c0722 208 4 := ⟨by decide +kernel⟩
theorem side212to214 : RegionTag forest book 7 flagR c0722 212 2 := ⟨by decide +kernel⟩
theorem side214to218 : RegionTag forest book 7 flagR c0722 214 4 := ⟨by decide +kernel⟩
theorem side212to218 : RegionTag forest book 7 flagR c0722 212 6 := tagJoin side212to214 side214to218
theorem side208to218 : RegionTag forest book 7 flagR c0722 208 10 := tagJoin side208to212 side212to218
theorem side218to222 : RegionTag forest book 7 flagR c0722 218 4 := ⟨by decide +kernel⟩
theorem side222to224 : RegionTag forest book 7 flagR c0722 222 2 := ⟨by decide +kernel⟩
theorem side224to228 : RegionTag forest book 7 flagR c0722 224 4 := ⟨by decide +kernel⟩
theorem side222to228 : RegionTag forest book 7 flagR c0722 222 6 := tagJoin side222to224 side224to228
theorem side218to228 : RegionTag forest book 7 flagR c0722 218 10 := tagJoin side218to222 side222to228
theorem side208to228 : RegionTag forest book 7 flagR c0722 208 20 := tagJoin side208to218 side218to228
theorem side190to228 : RegionTag forest book 7 flagR c0722 190 38 := tagJoin side190to208 side208to228
theorem side152to228 : RegionTag forest book 7 flagR c0722 152 76 := tagJoin side152to190 side190to228
theorem side228to232 : RegionTag forest book 7 flagR c0722 228 4 := ⟨by decide +kernel⟩
theorem side232to236 : RegionTag forest book 7 flagR c0722 232 4 := ⟨by decide +kernel⟩
theorem side228to236 : RegionTag forest book 7 flagR c0722 228 8 := tagJoin side228to232 side232to236
theorem side236to240 : RegionTag forest book 7 flagR c0722 236 4 := ⟨by decide +kernel⟩
theorem side240to242 : RegionTag forest book 7 flagR c0722 240 2 := ⟨by decide +kernel⟩
theorem side242to246 : RegionTag forest book 7 flagR c0722 242 4 := ⟨by decide +kernel⟩
theorem side240to246 : RegionTag forest book 7 flagR c0722 240 6 := tagJoin side240to242 side242to246
theorem side236to246 : RegionTag forest book 7 flagR c0722 236 10 := tagJoin side236to240 side240to246
theorem side228to246 : RegionTag forest book 7 flagR c0722 228 18 := tagJoin side228to236 side236to246
theorem side246to250 : RegionTag forest book 7 flagR c0722 246 4 := ⟨by decide +kernel⟩
theorem side250to252 : RegionTag forest book 7 flagR c0722 250 2 := ⟨by decide +kernel⟩
theorem side252to256 : RegionTag forest book 7 flagR c0722 252 4 := ⟨by decide +kernel⟩
theorem side250to256 : RegionTag forest book 7 flagR c0722 250 6 := tagJoin side250to252 side252to256
theorem side246to256 : RegionTag forest book 7 flagR c0722 246 10 := tagJoin side246to250 side250to256
theorem side256to260 : RegionTag forest book 7 flagR c0722 256 4 := ⟨by decide +kernel⟩
theorem side260to262 : RegionTag forest book 7 flagR c0722 260 2 := ⟨by decide +kernel⟩
theorem side262to266 : RegionTag forest book 7 flagR c0722 262 4 := ⟨by decide +kernel⟩
theorem side260to266 : RegionTag forest book 7 flagR c0722 260 6 := tagJoin side260to262 side262to266
theorem side256to266 : RegionTag forest book 7 flagR c0722 256 10 := tagJoin side256to260 side260to266
theorem side246to266 : RegionTag forest book 7 flagR c0722 246 20 := tagJoin side246to256 side256to266
theorem side228to266 : RegionTag forest book 7 flagR c0722 228 38 := tagJoin side228to246 side246to266
theorem side266to270 : RegionTag forest book 7 flagR c0722 266 4 := ⟨by decide +kernel⟩
theorem side270to274 : RegionTag forest book 7 flagR c0722 270 4 := ⟨by decide +kernel⟩
theorem side266to274 : RegionTag forest book 7 flagR c0722 266 8 := tagJoin side266to270 side270to274
theorem side274to278 : RegionTag forest book 7 flagR c0722 274 4 := ⟨by decide +kernel⟩
theorem side278to280 : RegionTag forest book 7 flagR c0722 278 2 := ⟨by decide +kernel⟩
theorem side280to284 : RegionTag forest book 7 flagR c0722 280 4 := ⟨by decide +kernel⟩
theorem side278to284 : RegionTag forest book 7 flagR c0722 278 6 := tagJoin side278to280 side280to284
theorem side274to284 : RegionTag forest book 7 flagR c0722 274 10 := tagJoin side274to278 side278to284
theorem side266to284 : RegionTag forest book 7 flagR c0722 266 18 := tagJoin side266to274 side274to284
theorem side284to288 : RegionTag forest book 7 flagR c0722 284 4 := ⟨by decide +kernel⟩
theorem side288to290 : RegionTag forest book 7 flagR c0722 288 2 := ⟨by decide +kernel⟩
theorem side290to294 : RegionTag forest book 7 flagR c0722 290 4 := ⟨by decide +kernel⟩
theorem side288to294 : RegionTag forest book 7 flagR c0722 288 6 := tagJoin side288to290 side290to294
theorem side284to294 : RegionTag forest book 7 flagR c0722 284 10 := tagJoin side284to288 side288to294
theorem side294to298 : RegionTag forest book 7 flagR c0722 294 4 := ⟨by decide +kernel⟩
theorem side298to300 : RegionTag forest book 7 flagR c0722 298 2 := ⟨by decide +kernel⟩
theorem side300to304 : RegionTag forest book 7 flagR c0722 300 4 := ⟨by decide +kernel⟩
theorem side298to304 : RegionTag forest book 7 flagR c0722 298 6 := tagJoin side298to300 side300to304
theorem side294to304 : RegionTag forest book 7 flagR c0722 294 10 := tagJoin side294to298 side298to304
theorem side284to304 : RegionTag forest book 7 flagR c0722 284 20 := tagJoin side284to294 side294to304
theorem side266to304 : RegionTag forest book 7 flagR c0722 266 38 := tagJoin side266to284 side284to304
theorem side228to304 : RegionTag forest book 7 flagR c0722 228 76 := tagJoin side228to266 side266to304
theorem side152to304 : RegionTag forest book 7 flagR c0722 152 152 := tagJoin side152to228 side228to304
theorem side0to304 : RegionTag forest book 7 flagR c0722 0 304 := tagJoin side0to152 side152to304

theorem complete : Complete forest book 7 paymentL paymentR flagL flagR c0722 :=
  tagFinish colsCount clean funds okforest side0to304

end EdenSeven.R07220
#print axioms EdenSeven.R07220.complete
