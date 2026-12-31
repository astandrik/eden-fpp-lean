import Q7STag
import Q7SForest12330
import Q7SRaw1233

namespace EdenSeven.R12330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

theorem colsCount : c1233.length = 324 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel

private theorem leafOk {p : Cut → Bool} {r : Cut} {n w : Nat} (v : p r = true) :
    LeftTag p (.piece n w r) := ⟨v⟩

private theorem firstBool {x y : Bool} : (x && y) = true → x = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.1
private theorem sndBool {x y : Bool} : (x && y) = true → y = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.2
private theorem train0 : ((leftPass book paymentL 12 flagL) item0 && ((leftPass book paymentL 12 flagL) item1 && ((leftPass book paymentL 12 flagL) item2 && ((leftPass book paymentL 12 flagL) item3 && ((leftPass book paymentL 12 flagL) item4 && ((leftPass book paymentL 12 flagL) item5 && ((leftPass book paymentL 12 flagL) item6 && ((leftPass book paymentL 12 flagL) item7 && ((leftPass book paymentL 12 flagL) item8 && ((leftPass book paymentL 12 flagL) item9)))))))))) = true := by decide +kernel
private theorem itemOk0 : (leftPass book paymentL 12 flagL) item0 = true := firstBool train0
private theorem itemOk1 : (leftPass book paymentL 12 flagL) item1 = true := firstBool (sndBool train0)
private theorem itemOk2 : (leftPass book paymentL 12 flagL) item2 = true := firstBool (sndBool (sndBool train0))
private theorem itemOk3 : (leftPass book paymentL 12 flagL) item3 = true := firstBool (sndBool (sndBool (sndBool train0)))
private theorem itemOk4 : (leftPass book paymentL 12 flagL) item4 = true := firstBool (sndBool (sndBool (sndBool (sndBool train0))))
private theorem itemOk5 : (leftPass book paymentL 12 flagL) item5 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))
private theorem itemOk6 : (leftPass book paymentL 12 flagL) item6 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))
private theorem itemOk7 : (leftPass book paymentL 12 flagL) item7 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))
private theorem itemOk8 : (leftPass book paymentL 12 flagL) item8 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))))
private theorem itemOk9 : (leftPass book paymentL 12 flagL) item9 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))))
private theorem train10 : ((leftPass book paymentL 12 flagL) item10 && ((leftPass book paymentL 12 flagL) item11 && ((leftPass book paymentL 12 flagL) item12 && ((leftPass book paymentL 12 flagL) item13 && ((leftPass book paymentL 12 flagL) item14 && ((leftPass book paymentL 12 flagL) item15 && ((leftPass book paymentL 12 flagL) item16 && ((leftPass book paymentL 12 flagL) item17 && ((leftPass book paymentL 12 flagL) item18 && ((leftPass book paymentL 12 flagL) item19)))))))))) = true := by decide +kernel
private theorem itemOk10 : (leftPass book paymentL 12 flagL) item10 = true := firstBool train10
private theorem itemOk11 : (leftPass book paymentL 12 flagL) item11 = true := firstBool (sndBool train10)
private theorem itemOk12 : (leftPass book paymentL 12 flagL) item12 = true := firstBool (sndBool (sndBool train10))
private theorem itemOk13 : (leftPass book paymentL 12 flagL) item13 = true := firstBool (sndBool (sndBool (sndBool train10)))
private theorem itemOk14 : (leftPass book paymentL 12 flagL) item14 = true := firstBool (sndBool (sndBool (sndBool (sndBool train10))))
private theorem itemOk15 : (leftPass book paymentL 12 flagL) item15 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))
private theorem itemOk16 : (leftPass book paymentL 12 flagL) item16 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))
private theorem itemOk17 : (leftPass book paymentL 12 flagL) item17 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))
private theorem itemOk18 : (leftPass book paymentL 12 flagL) item18 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))))
private theorem itemOk19 : (leftPass book paymentL 12 flagL) item19 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))))
private theorem train20 : ((leftPass book paymentL 12 flagL) item20 && ((leftPass book paymentL 12 flagL) item21 && ((leftPass book paymentL 12 flagL) item22 && ((leftPass book paymentL 12 flagL) item23 && ((leftPass book paymentL 12 flagL) item24 && ((leftPass book paymentL 12 flagL) item25 && ((leftPass book paymentL 12 flagL) item26 && ((leftPass book paymentL 12 flagL) item27 && ((leftPass book paymentL 12 flagL) item28 && ((leftPass book paymentL 12 flagL) item29)))))))))) = true := by decide +kernel
private theorem itemOk20 : (leftPass book paymentL 12 flagL) item20 = true := firstBool train20
private theorem itemOk21 : (leftPass book paymentL 12 flagL) item21 = true := firstBool (sndBool train20)
private theorem itemOk22 : (leftPass book paymentL 12 flagL) item22 = true := firstBool (sndBool (sndBool train20))
private theorem itemOk23 : (leftPass book paymentL 12 flagL) item23 = true := firstBool (sndBool (sndBool (sndBool train20)))
private theorem itemOk24 : (leftPass book paymentL 12 flagL) item24 = true := firstBool (sndBool (sndBool (sndBool (sndBool train20))))
private theorem itemOk25 : (leftPass book paymentL 12 flagL) item25 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))
private theorem itemOk26 : (leftPass book paymentL 12 flagL) item26 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))
private theorem itemOk27 : (leftPass book paymentL 12 flagL) item27 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))
private theorem itemOk28 : (leftPass book paymentL 12 flagL) item28 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))))
private theorem itemOk29 : (leftPass book paymentL 12 flagL) item29 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))))
private theorem train30 : ((leftPass book paymentL 12 flagL) item30 && ((leftPass book paymentL 12 flagL) item31 && ((leftPass book paymentL 12 flagL) item32 && ((leftPass book paymentL 12 flagL) item33 && ((leftPass book paymentL 12 flagL) item34 && ((leftPass book paymentL 12 flagL) item35 && ((leftPass book paymentL 12 flagL) item36 && ((leftPass book paymentL 12 flagL) item37 && ((leftPass book paymentL 12 flagL) item38 && ((leftPass book paymentL 12 flagL) item39)))))))))) = true := by decide +kernel
private theorem itemOk30 : (leftPass book paymentL 12 flagL) item30 = true := firstBool train30
private theorem itemOk31 : (leftPass book paymentL 12 flagL) item31 = true := firstBool (sndBool train30)
private theorem itemOk32 : (leftPass book paymentL 12 flagL) item32 = true := firstBool (sndBool (sndBool train30))
private theorem itemOk33 : (leftPass book paymentL 12 flagL) item33 = true := firstBool (sndBool (sndBool (sndBool train30)))
private theorem itemOk34 : (leftPass book paymentL 12 flagL) item34 = true := firstBool (sndBool (sndBool (sndBool (sndBool train30))))
private theorem itemOk35 : (leftPass book paymentL 12 flagL) item35 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))
private theorem itemOk36 : (leftPass book paymentL 12 flagL) item36 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))
private theorem itemOk37 : (leftPass book paymentL 12 flagL) item37 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))
private theorem itemOk38 : (leftPass book paymentL 12 flagL) item38 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))))
private theorem itemOk39 : (leftPass book paymentL 12 flagL) item39 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))))
private theorem train40 : ((leftPass book paymentL 12 flagL) item40 && ((leftPass book paymentL 12 flagL) item41 && ((leftPass book paymentL 12 flagL) item42 && ((leftPass book paymentL 12 flagL) item43 && ((leftPass book paymentL 12 flagL) item44 && ((leftPass book paymentL 12 flagL) item45 && ((leftPass book paymentL 12 flagL) item46 && ((leftPass book paymentL 12 flagL) item47 && ((leftPass book paymentL 12 flagL) item48 && ((leftPass book paymentL 12 flagL) item49)))))))))) = true := by decide +kernel
private theorem itemOk40 : (leftPass book paymentL 12 flagL) item40 = true := firstBool train40
private theorem itemOk41 : (leftPass book paymentL 12 flagL) item41 = true := firstBool (sndBool train40)
private theorem itemOk42 : (leftPass book paymentL 12 flagL) item42 = true := firstBool (sndBool (sndBool train40))
private theorem itemOk43 : (leftPass book paymentL 12 flagL) item43 = true := firstBool (sndBool (sndBool (sndBool train40)))
private theorem itemOk44 : (leftPass book paymentL 12 flagL) item44 = true := firstBool (sndBool (sndBool (sndBool (sndBool train40))))
private theorem itemOk45 : (leftPass book paymentL 12 flagL) item45 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))
private theorem itemOk46 : (leftPass book paymentL 12 flagL) item46 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))
private theorem itemOk47 : (leftPass book paymentL 12 flagL) item47 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))
private theorem itemOk48 : (leftPass book paymentL 12 flagL) item48 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))))
private theorem itemOk49 : (leftPass book paymentL 12 flagL) item49 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))))
private theorem train50 : ((leftPass book paymentL 12 flagL) item50 && ((leftPass book paymentL 12 flagL) item51 && ((leftPass book paymentL 12 flagL) item52 && ((leftPass book paymentL 12 flagL) item53 && ((leftPass book paymentL 12 flagL) item54 && ((leftPass book paymentL 12 flagL) item55 && ((leftPass book paymentL 12 flagL) item56 && ((leftPass book paymentL 12 flagL) item57 && ((leftPass book paymentL 12 flagL) item58 && ((leftPass book paymentL 12 flagL) item59)))))))))) = true := by decide +kernel
private theorem itemOk50 : (leftPass book paymentL 12 flagL) item50 = true := firstBool train50
private theorem itemOk51 : (leftPass book paymentL 12 flagL) item51 = true := firstBool (sndBool train50)
private theorem itemOk52 : (leftPass book paymentL 12 flagL) item52 = true := firstBool (sndBool (sndBool train50))
private theorem itemOk53 : (leftPass book paymentL 12 flagL) item53 = true := firstBool (sndBool (sndBool (sndBool train50)))
private theorem itemOk54 : (leftPass book paymentL 12 flagL) item54 = true := firstBool (sndBool (sndBool (sndBool (sndBool train50))))
private theorem itemOk55 : (leftPass book paymentL 12 flagL) item55 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))
private theorem itemOk56 : (leftPass book paymentL 12 flagL) item56 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))
private theorem itemOk57 : (leftPass book paymentL 12 flagL) item57 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))
private theorem itemOk58 : (leftPass book paymentL 12 flagL) item58 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))))
private theorem itemOk59 : (leftPass book paymentL 12 flagL) item59 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))))
private theorem train60 : ((leftPass book paymentL 12 flagL) item60 && ((leftPass book paymentL 12 flagL) item61 && ((leftPass book paymentL 12 flagL) item62 && ((leftPass book paymentL 12 flagL) item63 && ((leftPass book paymentL 12 flagL) item64 && ((leftPass book paymentL 12 flagL) item65 && ((leftPass book paymentL 12 flagL) item66 && ((leftPass book paymentL 12 flagL) item67 && ((leftPass book paymentL 12 flagL) item68 && ((leftPass book paymentL 12 flagL) item69)))))))))) = true := by decide +kernel
private theorem itemOk60 : (leftPass book paymentL 12 flagL) item60 = true := firstBool train60
private theorem itemOk61 : (leftPass book paymentL 12 flagL) item61 = true := firstBool (sndBool train60)
private theorem itemOk62 : (leftPass book paymentL 12 flagL) item62 = true := firstBool (sndBool (sndBool train60))
private theorem itemOk63 : (leftPass book paymentL 12 flagL) item63 = true := firstBool (sndBool (sndBool (sndBool train60)))
private theorem itemOk64 : (leftPass book paymentL 12 flagL) item64 = true := firstBool (sndBool (sndBool (sndBool (sndBool train60))))
private theorem itemOk65 : (leftPass book paymentL 12 flagL) item65 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))
private theorem itemOk66 : (leftPass book paymentL 12 flagL) item66 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))
private theorem itemOk67 : (leftPass book paymentL 12 flagL) item67 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))
private theorem itemOk68 : (leftPass book paymentL 12 flagL) item68 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))))
private theorem itemOk69 : (leftPass book paymentL 12 flagL) item69 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))))
private theorem train70 : ((leftPass book paymentL 12 flagL) item70 && ((leftPass book paymentL 12 flagL) item71 && ((leftPass book paymentL 12 flagL) item72 && ((leftPass book paymentL 12 flagL) item73 && ((leftPass book paymentL 12 flagL) item74 && ((leftPass book paymentL 12 flagL) item75 && ((leftPass book paymentL 12 flagL) item76 && ((leftPass book paymentL 12 flagL) item77 && ((leftPass book paymentL 12 flagL) item78 && ((leftPass book paymentL 12 flagL) item79)))))))))) = true := by decide +kernel
private theorem itemOk70 : (leftPass book paymentL 12 flagL) item70 = true := firstBool train70
private theorem itemOk71 : (leftPass book paymentL 12 flagL) item71 = true := firstBool (sndBool train70)
private theorem itemOk72 : (leftPass book paymentL 12 flagL) item72 = true := firstBool (sndBool (sndBool train70))
private theorem itemOk73 : (leftPass book paymentL 12 flagL) item73 = true := firstBool (sndBool (sndBool (sndBool train70)))
private theorem itemOk74 : (leftPass book paymentL 12 flagL) item74 = true := firstBool (sndBool (sndBool (sndBool (sndBool train70))))
private theorem itemOk75 : (leftPass book paymentL 12 flagL) item75 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))
private theorem itemOk76 : (leftPass book paymentL 12 flagL) item76 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))
private theorem itemOk77 : (leftPass book paymentL 12 flagL) item77 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))
private theorem itemOk78 : (leftPass book paymentL 12 flagL) item78 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))))
private theorem itemOk79 : (leftPass book paymentL 12 flagL) item79 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))))
private theorem train80 : ((leftPass book paymentL 12 flagL) item80 && ((leftPass book paymentL 12 flagL) item81 && ((leftPass book paymentL 12 flagL) item82 && ((leftPass book paymentL 12 flagL) item83 && ((leftPass book paymentL 12 flagL) item84 && ((leftPass book paymentL 12 flagL) item85 && ((leftPass book paymentL 12 flagL) item86 && ((leftPass book paymentL 12 flagL) item87 && ((leftPass book paymentL 12 flagL) item88 && ((leftPass book paymentL 12 flagL) item89)))))))))) = true := by decide +kernel
private theorem itemOk80 : (leftPass book paymentL 12 flagL) item80 = true := firstBool train80
private theorem itemOk81 : (leftPass book paymentL 12 flagL) item81 = true := firstBool (sndBool train80)
private theorem itemOk82 : (leftPass book paymentL 12 flagL) item82 = true := firstBool (sndBool (sndBool train80))
private theorem itemOk83 : (leftPass book paymentL 12 flagL) item83 = true := firstBool (sndBool (sndBool (sndBool train80)))
private theorem itemOk84 : (leftPass book paymentL 12 flagL) item84 = true := firstBool (sndBool (sndBool (sndBool (sndBool train80))))
private theorem itemOk85 : (leftPass book paymentL 12 flagL) item85 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))
private theorem itemOk86 : (leftPass book paymentL 12 flagL) item86 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))
private theorem itemOk87 : (leftPass book paymentL 12 flagL) item87 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))
private theorem itemOk88 : (leftPass book paymentL 12 flagL) item88 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))))
private theorem itemOk89 : (leftPass book paymentL 12 flagL) item89 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))))
private theorem train90 : ((leftPass book paymentL 12 flagL) item90 && ((leftPass book paymentL 12 flagL) item91 && ((leftPass book paymentL 12 flagL) item92 && ((leftPass book paymentL 12 flagL) item93 && ((leftPass book paymentL 12 flagL) item94 && ((leftPass book paymentL 12 flagL) item95 && ((leftPass book paymentL 12 flagL) item96 && ((leftPass book paymentL 12 flagL) item97 && ((leftPass book paymentL 12 flagL) item98 && ((leftPass book paymentL 12 flagL) item99)))))))))) = true := by decide +kernel
private theorem itemOk90 : (leftPass book paymentL 12 flagL) item90 = true := firstBool train90
private theorem itemOk91 : (leftPass book paymentL 12 flagL) item91 = true := firstBool (sndBool train90)
private theorem itemOk92 : (leftPass book paymentL 12 flagL) item92 = true := firstBool (sndBool (sndBool train90))
private theorem itemOk93 : (leftPass book paymentL 12 flagL) item93 = true := firstBool (sndBool (sndBool (sndBool train90)))
private theorem itemOk94 : (leftPass book paymentL 12 flagL) item94 = true := firstBool (sndBool (sndBool (sndBool (sndBool train90))))
private theorem itemOk95 : (leftPass book paymentL 12 flagL) item95 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))
private theorem itemOk96 : (leftPass book paymentL 12 flagL) item96 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90))))))
private theorem itemOk97 : (leftPass book paymentL 12 flagL) item97 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))))
private theorem itemOk98 : (leftPass book paymentL 12 flagL) item98 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90))))))))
private theorem itemOk99 : (leftPass book paymentL 12 flagL) item99 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))))))
private theorem train100 : ((leftPass book paymentL 12 flagL) item100 && ((leftPass book paymentL 12 flagL) item101)) = true := by decide +kernel
private theorem itemOk100 : (leftPass book paymentL 12 flagL) item100 = true := firstBool train100
private theorem itemOk101 : (leftPass book paymentL 12 flagL) item101 = true := (sndBool train100)
theorem okbranch154 : LeftTag (leftPass book paymentL 12 flagL) branch154 := (tagTree (k:=6) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item96 6007 p5 itemOk96) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item97 7854 p14 itemOk97) (@leafOk (leftPass book paymentL 12 flagL) item92 7239 p17 itemOk92))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item90 6315 p23 itemOk90) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item81 4775 p26 itemOk81) (@leafOk (leftPass book paymentL 12 flagL) item88 7855 p33 itemOk88)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item75 8481 p100 itemOk75) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item61 7239 p106 itemOk61) (@leafOk (leftPass book paymentL 12 flagL) item58 9088 p116 itemOk58))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item71 9091 p143 itemOk71) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item69 6007 p5 itemOk69) (@leafOk (leftPass book paymentL 12 flagL) item80 6010 p153 itemOk80)))))
theorem okbranch280 : LeftTag (leftPass book paymentL 12 flagL) branch280 := (tagTree (k:=10) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item63 9084 p168 itemOk63) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item70 6922 p193 itemOk70) (@leafOk (leftPass book paymentL 12 flagL) item76 6623 p212 itemOk76))) (tagTree (k:=5) (@leafOk (leftPass book paymentL 12 flagL) item74 6934 p236 itemOk74) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item59 5853 p242 itemOk59) (@leafOk (leftPass book paymentL 12 flagL) item53 7239 p17 itemOk53)))) (tagTree (k:=6131) (tagTree (k:=4903) (@leafOk (leftPass book paymentL 12 flagL) item46 6011 p255 itemOk46) (tagTree (k:=639) (@leafOk (leftPass book paymentL 12 flagL) item82 1695 p15 itemOk82) (@leafOk (leftPass book paymentL 12 flagL) item57 2311 p258 itemOk57))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 12 flagL) item95 1079 p24 itemOk95) (tagTree (k:=9) (@leafOk (leftPass book paymentL 12 flagL) item89 1079 p259 itemOk89) (@leafOk (leftPass book paymentL 12 flagL) item79 2312 p278 itemOk79)))))
theorem okbranch281 : LeftTag (leftPass book paymentL 12 flagL) branch281 := (tagTree (k:=19) okbranch154 okbranch280)
theorem okbranch325 : LeftTag (leftPass book paymentL 12 flagL) branch325 := (tagTree (k:=1206) (tagTree (k:=591) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item25 4161 p287 itemOk25) (tagTree (k:=132) (@leafOk (leftPass book paymentL 12 flagL) item24 4163 p314 itemOk24) (@leafOk (leftPass book paymentL 12 flagL) item73 925 p8 itemOk73))) (tagTree (k:=613) (@leafOk (leftPass book paymentL 12 flagL) item84 463 p7 itemOk84) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item98 463 p7 itemOk98) (@leafOk (leftPass book paymentL 12 flagL) item93 463 p7 itemOk93)))) (tagTree (k:=25) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item2 1079 p316 itemOk2) (tagTree (k:=4) (@leafOk (leftPass book paymentL 12 flagL) item83 463 p7 itemOk83) (@leafOk (leftPass book paymentL 12 flagL) item72 1847 p320 itemOk72))) (tagTree (k:=131) (@leafOk (leftPass book paymentL 12 flagL) item45 1080 p321 itemOk45) (tagTree (k:=458) (@leafOk (leftPass book paymentL 12 flagL) item86 155 p0 itemOk86) (@leafOk (leftPass book paymentL 12 flagL) item100 463 p7 itemOk100)))))
theorem okbranch338 : LeftTag (leftPass book paymentL 12 flagL) branch338 := (tagTree (k:=618) (tagTree (k:=154) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item101 463 p28 itemOk101) (tagTree (k:=24) (@leafOk (leftPass book paymentL 12 flagL) item87 463 p7 itemOk87) (@leafOk (leftPass book paymentL 12 flagL) item55 1062 p322 itemOk55))) (tagTree (k:=155) (@leafOk (leftPass book paymentL 12 flagL) item99 925 p323 itemOk99) (tagTree (k:=308) (@leafOk (leftPass book paymentL 12 flagL) item91 1 1 itemOk91) (@leafOk (leftPass book paymentL 12 flagL) item94 1079 p24 itemOk94)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item0 463 p7 itemOk0) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item78 463 p7 itemOk78) (@leafOk (leftPass book paymentL 12 flagL) item62 309 p18 itemOk62))) (tagTree (k:=21) (@leafOk (leftPass book paymentL 12 flagL) item61 1086 p333 itemOk61) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item51 309 p18 itemOk51) (@leafOk (leftPass book paymentL 12 flagL) item23 1695 p15 itemOk23)))))
theorem okbranch339 : LeftTag (leftPass book paymentL 12 flagL) branch339 := (tagTree (k:=1821) okbranch325 okbranch338)
theorem okbranch340 : LeftTag (leftPass book paymentL 12 flagL) branch340 := (tagTree (k:=6189) okbranch281 okbranch339)
theorem okbranch413 : LeftTag (leftPass book paymentL 12 flagL) branch413 := (tagTree (k:=464) (tagTree (k:=460) (tagTree (k:=23) (@leafOk (leftPass book paymentL 12 flagL) item68 309 p18 itemOk68) (tagTree (k:=135) (@leafOk (leftPass book paymentL 12 flagL) item52 2138 p341 itemOk52) (@leafOk (leftPass book paymentL 12 flagL) item56 1386 p354 itemOk56))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item1 1079 p24 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item77 1695 p15 itemOk77) (@leafOk (leftPass book paymentL 12 flagL) item6 463 p7 itemOk6)))) (tagTree (k:=28) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item60 463 p7 itemOk60) (tagTree (k:=20) (@leafOk (leftPass book paymentL 12 flagL) item54 1088 p376 itemOk54) (@leafOk (leftPass book paymentL 12 flagL) item44 1693 p393 itemOk44))) (tagTree (k:=124) (@leafOk (leftPass book paymentL 12 flagL) item22 1080 p395 itemOk22) (tagTree (k:=160) (@leafOk (leftPass book paymentL 12 flagL) item67 155 p0 itemOk67) (@leafOk (leftPass book paymentL 12 flagL) item47 786 p405 itemOk47)))))
theorem okbranch428 : LeftTag (leftPass book paymentL 12 flagL) branch428 := (tagTree (k:=771) (tagTree (k:=156) (tagTree (k:=154) (@leafOk (leftPass book paymentL 12 flagL) item73 1 1 itemOk73) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item65 463 p238 itemOk65) (@leafOk (leftPass book paymentL 12 flagL) item5 463 p7 itemOk5))) (tagTree (k:=152) (@leafOk (leftPass book paymentL 12 flagL) item10 463 p7 itemOk10) (tagTree (k:=462) (@leafOk (leftPass book paymentL 12 flagL) item66 617 p406 itemOk66) (@leafOk (leftPass book paymentL 12 flagL) item64 1079 p259 itemOk64)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item3 1695 p408 itemOk3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item9 463 p28 itemOk9) (@leafOk (leftPass book paymentL 12 flagL) item18 1 1 itemOk18))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 12 flagL) item43 1079 p410 itemOk43) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item42 1083 p415 itemOk42) (@leafOk (leftPass book paymentL 12 flagL) item51 466 p419 itemOk51)))))
theorem okbranch429 : LeftTag (leftPass book paymentL 12 flagL) branch429 := (tagTree (k:=924) okbranch413 okbranch428)
theorem okbranch570 : LeftTag (leftPass book paymentL 12 flagL) branch570 := (tagTree (k:=439) (tagTree (k:=131) (tagTree (k:=129) (@leafOk (leftPass book paymentL 12 flagL) item21 5398 p547 itemOk21) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item4 1387 p549 itemOk4) (@leafOk (leftPass book paymentL 12 flagL) item8 155 p0 itemOk8))) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item15 1 1 itemOk15) (tagTree (k:=148) (@leafOk (leftPass book paymentL 12 flagL) item50 155 p0 itemOk50) (@leafOk (leftPass book paymentL 12 flagL) item14 1 1 itemOk14)))) (tagTree (k:=156) (tagTree (k:=153) (@leafOk (leftPass book paymentL 12 flagL) item19 617 p315 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item7 1695 p15 itemOk7) (@leafOk (leftPass book paymentL 12 flagL) item20 2927 p4 itemOk20))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item26 3543 p553 itemOk26) (tagTree (k:=4) (@leafOk (leftPass book paymentL 12 flagL) item37 1080 p558 itemOk37) (@leafOk (leftPass book paymentL 12 flagL) item39 463 p559 itemOk39)))))
theorem okbranch611 : LeftTag (leftPass book paymentL 12 flagL) branch611 := (tagTree (k:=613) (tagTree (k:=606) (tagTree (k:=298) (@leafOk (leftPass book paymentL 12 flagL) item38 465 p561 itemOk38) (tagTree (k:=157) (@leafOk (leftPass book paymentL 12 flagL) item17 1 1 itemOk17) (@leafOk (leftPass book paymentL 12 flagL) item36 1 1 itemOk36))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 12 flagL) item16 1695 p563 itemOk16) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item32 3543 p16 itemOk32) (@leafOk (leftPass book paymentL 12 flagL) item35 4160 p568 itemOk35)))) (tagTree (k:=147) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item34 4159 p570 itemOk34) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item28 4159 p574 itemOk28) (@leafOk (leftPass book paymentL 12 flagL) item31 3547 p595 itemOk31))) (tagTree (k:=154) (tagTree (k:=4) (@leafOk (leftPass book paymentL 12 flagL) item15 1233 p596 itemOk15) (@leafOk (leftPass book paymentL 12 flagL) item33 4005 p599 itemOk33)) (tagTree (k:=317) (@leafOk (leftPass book paymentL 12 flagL) item13 1 1 itemOk13) (@leafOk (leftPass book paymentL 12 flagL) item27 3543 p16 itemOk27)))))
theorem okbranch612 : LeftTag (leftPass book paymentL 12 flagL) branch612 := (tagTree (k:=603) okbranch570 okbranch611)
theorem okbranch613 : LeftTag (leftPass book paymentL 12 flagL) branch613 := (tagTree (k:=1720) okbranch429 okbranch612)
theorem okbranch614 : LeftTag (leftPass book paymentL 12 flagL) branch614 := (tagTree (k:=8784) okbranch340 okbranch613)
theorem okbranch661 : LeftTag (leftPass book paymentL 12 flagL) branch661 := (tagTree (k:=9541) (tagTree (k:=3379) (tagTree (k:=2782) (@leafOk (leftPass book paymentL 12 flagL) item11 617 p406 itemOk11) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item30 463 p7 itemOk30) (@leafOk (leftPass book paymentL 12 flagL) item29 465 p309 itemOk29))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item96 6007 p5 itemOk96) (tagTree (k:=6159) (@leafOk (leftPass book paymentL 12 flagL) item97 7854 p14 itemOk97) (@leafOk (leftPass book paymentL 12 flagL) item95 1079 p24 itemOk95)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item92 1079 p24 itemOk92) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item91 463 p7 itemOk91) (@leafOk (leftPass book paymentL 12 flagL) item82 463 p7 itemOk82))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item88 1233 p117 itemOk88) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item75 2320 p623 itemOk75) (@leafOk (leftPass book paymentL 12 flagL) item61 3551 p645 itemOk61)))))
theorem okbranch760 : LeftTag (leftPass book paymentL 12 flagL) branch760 := (tagTree (k:=13) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item73 2319 p651 itemOk73) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item58 2928 p655 itemOk58) (@leafOk (leftPass book paymentL 12 flagL) item71 2924 p676 itemOk71))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item70 1093 p689 itemOk70) (tagTree (k:=7) (@leafOk (leftPass book paymentL 12 flagL) item79 2312 p697 itemOk79) (@leafOk (leftPass book paymentL 12 flagL) item63 763 p700 itemOk63)))) (tagTree (k:=8) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item74 1079 p707 itemOk74) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item57 1387 p709 itemOk57) (@leafOk (leftPass book paymentL 12 flagL) item53 1079 p711 itemOk53))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item25 4161 p721 itemOk25) (tagTree (k:=589) (@leafOk (leftPass book paymentL 12 flagL) item24 4163 p743 itemOk24) (@leafOk (leftPass book paymentL 12 flagL) item89 463 p7 itemOk89)))))
theorem okbranch761 : LeftTag (leftPass book paymentL 12 flagL) branch761 := (tagTree (k:=9547) okbranch661 okbranch760)
theorem okbranch775 : LeftTag (leftPass book paymentL 12 flagL) branch775 := (tagTree (k:=615) (tagTree (k:=178) (tagTree (k:=4) (@leafOk (leftPass book paymentL 12 flagL) item84 463 p7 itemOk84) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item72 2617 p751 itemOk72) (@leafOk (leftPass book paymentL 12 flagL) item55 2313 p755 itemOk55))) (tagTree (k:=435) (@leafOk (leftPass book paymentL 12 flagL) item45 925 p756 itemOk45) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item98 463 p7 itemOk98) (@leafOk (leftPass book paymentL 12 flagL) item93 463 p7 itemOk93)))) (tagTree (k:=614) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item2 1079 p24 itemOk2) (tagTree (k:=155) (@leafOk (leftPass book paymentL 12 flagL) item83 463 p7 itemOk83) (@leafOk (leftPass book paymentL 12 flagL) item85 309 p1 itemOk85))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item100 463 p7 itemOk100) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item101 463 p28 itemOk101) (@leafOk (leftPass book paymentL 12 flagL) item87 463 p7 itemOk87)))))
theorem okbranch793 : LeftTag (leftPass book paymentL 12 flagL) branch793 := (tagTree (k:=638) (tagTree (k:=612) (tagTree (k:=149) (@leafOk (leftPass book paymentL 12 flagL) item68 1078 p757 itemOk68) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item99 925 p323 itemOk99) (@leafOk (leftPass book paymentL 12 flagL) item63 931 p760 itemOk63))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item94 1079 p24 itemOk94) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item0 463 p7 itemOk0) (@leafOk (leftPass book paymentL 12 flagL) item78 463 p7 itemOk78)))) (tagTree (k:=591) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item49 463 p7 itemOk49) (tagTree (k:=128) (@leafOk (leftPass book paymentL 12 flagL) item23 1695 p15 itemOk23) (@leafOk (leftPass book paymentL 12 flagL) item56 1541 p773 itemOk56))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item1 1079 p24 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item77 1695 p15 itemOk77) (@leafOk (leftPass book paymentL 12 flagL) item6 463 p7 itemOk6)))))
theorem okbranch794 : LeftTag (leftPass book paymentL 12 flagL) branch794 := (tagTree (k:=1235) okbranch775 okbranch793)
theorem okbranch795 : LeftTag (leftPass book paymentL 12 flagL) branch795 := (tagTree (k:=10159) okbranch761 okbranch794)
theorem okbranch932 : LeftTag (leftPass book paymentL 12 flagL) branch932 := (tagTree (k:=312) (tagTree (k:=158) (tagTree (k:=3) (@leafOk (leftPass book paymentL 12 flagL) item60 463 p7 itemOk60) (tagTree (k:=25) (@leafOk (leftPass book paymentL 12 flagL) item54 1087 p787 itemOk54) (@leafOk (leftPass book paymentL 12 flagL) item22 1080 p790 itemOk22))) (tagTree (k:=18) (@leafOk (leftPass book paymentL 12 flagL) item52 1539 p795 itemOk52) (tagTree (k:=130) (@leafOk (leftPass book paymentL 12 flagL) item44 1539 p807 itemOk44) (@leafOk (leftPass book paymentL 12 flagL) item67 1 1 itemOk67)))) (tagTree (k:=303) (tagTree (k:=148) (@leafOk (leftPass book paymentL 12 flagL) item47 786 p810 itemOk47) (tagTree (k:=154) (@leafOk (leftPass book paymentL 12 flagL) item73 1 1 itemOk73) (@leafOk (leftPass book paymentL 12 flagL) item65 463 p7 itemOk65))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item5 463 p7 itemOk5) (tagTree (k:=183) (@leafOk (leftPass book paymentL 12 flagL) item10 463 p7 itemOk10) (@leafOk (leftPass book paymentL 12 flagL) item21 5855 p909 itemOk21)))))
theorem okbranch944 : LeftTag (leftPass book paymentL 12 flagL) branch944 := (tagTree (k:=10) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item64 1079 p259 itemOk64) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item3 1695 p408 itemOk3) (@leafOk (leftPass book paymentL 12 flagL) item9 463 p28 itemOk9))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item18 1 1 itemOk18) (tagTree (k:=3) (@leafOk (leftPass book paymentL 12 flagL) item43 1079 p410 itemOk43) (@leafOk (leftPass book paymentL 12 flagL) item42 1083 p916 itemOk42)))) (tagTree (k:=146) (tagTree (k:=144) (@leafOk (leftPass book paymentL 12 flagL) item51 467 p920 itemOk51) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item66 1 1 itemOk66) (@leafOk (leftPass book paymentL 12 flagL) item4 1387 p549 itemOk4))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item8 155 p0 itemOk8) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item15 1 1 itemOk15) (@leafOk (leftPass book paymentL 12 flagL) item48 6 p373 itemOk48)))))
theorem okbranch945 : LeftTag (leftPass book paymentL 12 flagL) branch945 := (tagTree (k:=1230) okbranch932 okbranch944)
theorem okbranch955 : LeftTag (leftPass book paymentL 12 flagL) branch955 := (tagTree (k:=310) (tagTree (k:=307) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item14 1 1 itemOk14) (tagTree (k:=148) (@leafOk (leftPass book paymentL 12 flagL) item50 1 1 itemOk50) (@leafOk (leftPass book paymentL 12 flagL) item19 617 p571 itemOk19))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item7 1695 p15 itemOk7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item16 2311 p923 itemOk16) (@leafOk (leftPass book paymentL 12 flagL) item20 2927 p4 itemOk20)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item41 1 1 itemOk41) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item36 463 p28 itemOk36) (@leafOk (leftPass book paymentL 12 flagL) item40 6 p832 itemOk40))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item37 1078 p926 itemOk37) (tagTree (k:=3) (@leafOk (leftPass book paymentL 12 flagL) item39 463 p929 itemOk39) (@leafOk (leftPass book paymentL 12 flagL) item38 465 p309 itemOk38)))))
theorem okbranch966 : LeftTag (leftPass book paymentL 12 flagL) branch966 := (tagTree (k:=462) (tagTree (k:=313) (tagTree (k:=310) (@leafOk (leftPass book paymentL 12 flagL) item17 1 1 itemOk17) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item26 2927 p4 itemOk26) (@leafOk (leftPass book paymentL 12 flagL) item32 3543 p16 itemOk32))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item35 4160 p568 itemOk35) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item34 4159 p570 itemOk34) (@leafOk (leftPass book paymentL 12 flagL) item31 3548 p936 itemOk31)))) (tagTree (k:=162) (tagTree (k:=4) (@leafOk (leftPass book paymentL 12 flagL) item15 1233 p596 itemOk15) (tagTree (k:=150) (@leafOk (leftPass book paymentL 12 flagL) item33 4005 p599 itemOk33) (@leafOk (leftPass book paymentL 12 flagL) item12 1 1 itemOk12))) (tagTree (k:=608) (tagTree (k:=309) (@leafOk (leftPass book paymentL 12 flagL) item28 3851 p939 itemOk28) (@leafOk (leftPass book paymentL 12 flagL) item27 3543 p16 itemOk27)) (tagTree (k:=2782) (@leafOk (leftPass book paymentL 12 flagL) item11 617 p406 itemOk11) (@leafOk (leftPass book paymentL 12 flagL) item30 463 p7 itemOk30)))))
theorem okbranch967 : LeftTag (leftPass book paymentL 12 flagL) branch967 := (tagTree (k:=616) okbranch955 okbranch966)
theorem okbranch968 : LeftTag (leftPass book paymentL 12 flagL) branch968 := (tagTree (k:=1541) okbranch945 okbranch967)
theorem okbranch969 : LeftTag (leftPass book paymentL 12 flagL) branch969 := (tagTree (k:=12627) okbranch795 okbranch968)
theorem okbranch970 : LeftTag (leftPass book paymentL 12 flagL) branch970 := (tagTree (k:=12637) okbranch614 okbranch969)
theorem okbranch971 : LeftTag (leftPass book paymentL 12 flagL) branch971 := (tagTree (k:=6760) (tagTree (k:=6756) (tagTree (k:=596) (@leafOk (leftPass book paymentL 12 flagL) item29 465 p309 itemOk29) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item96 6007 p5 itemOk96) (@leafOk (leftPass book paymentL 12 flagL) item97 7854 p14 itemOk97))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item95 1079 p24 itemOk95) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item92 1079 p24 itemOk92) (@leafOk (leftPass book paymentL 12 flagL) item91 463 p7 itemOk91)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item82 463 p7 itemOk82) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item88 1233 p117 itemOk88) (@leafOk (leftPass book paymentL 12 flagL) item75 2320 p623 itemOk75))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item61 3551 p645 itemOk61) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item73 2319 p651 itemOk73) (@leafOk (leftPass book paymentL 12 flagL) item58 2928 p655 itemOk58)))))
theorem okbranch1020 : LeftTag (leftPass book paymentL 12 flagL) branch1020 := (tagTree (k:=18) (tagTree (k:=9) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item71 2924 p950 itemOk71) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item70 1093 p962 itemOk70) (@leafOk (leftPass book paymentL 12 flagL) item79 2312 p697 itemOk79))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item63 763 p964 itemOk63) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item74 1079 p707 itemOk74) (@leafOk (leftPass book paymentL 12 flagL) item57 1695 p966 itemOk57)))) (tagTree (k:=591) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item53 1079 p24 itemOk53) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item25 4161 p974 itemOk25) (@leafOk (leftPass book paymentL 12 flagL) item24 4163 p987 itemOk24))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item89 463 p7 itemOk89) (tagTree (k:=4) (@leafOk (leftPass book paymentL 12 flagL) item84 463 p7 itemOk84) (@leafOk (leftPass book paymentL 12 flagL) item72 2617 p751 itemOk72)))))
theorem okbranch1021 : LeftTag (leftPass book paymentL 12 flagL) branch1021 := (tagTree (k:=6766) okbranch971 okbranch1020)
theorem okbranch1029 : LeftTag (leftPass book paymentL 12 flagL) branch1029 := (tagTree (k:=766) (tagTree (k:=610) (tagTree (k:=608) (@leafOk (leftPass book paymentL 12 flagL) item55 2313 p992 itemOk55) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item98 463 p7 itemOk98) (@leafOk (leftPass book paymentL 12 flagL) item93 463 p7 itemOk93))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item2 1079 p24 itemOk2) (tagTree (k:=24) (@leafOk (leftPass book paymentL 12 flagL) item83 463 p7 itemOk83) (@leafOk (leftPass book paymentL 12 flagL) item45 772 p994 itemOk45)))) (tagTree (k:=461) (tagTree (k:=458) (@leafOk (leftPass book paymentL 12 flagL) item85 309 p1 itemOk85) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item100 463 p7 itemOk100) (@leafOk (leftPass book paymentL 12 flagL) item101 463 p28 itemOk101))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 12 flagL) item87 463 p7 itemOk87) (tagTree (k:=149) (@leafOk (leftPass book paymentL 12 flagL) item68 1078 p757 itemOk68) (@leafOk (leftPass book paymentL 12 flagL) item99 925 p323 itemOk99)))))
theorem okbranch1048 : LeftTag (leftPass book paymentL 12 flagL) branch1048 := (tagTree (k:=617) (tagTree (k:=459) (tagTree (k:=457) (@leafOk (leftPass book paymentL 12 flagL) item63 931 p760 itemOk63) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item94 1079 p24 itemOk94) (@leafOk (leftPass book paymentL 12 flagL) item0 463 p7 itemOk0))) (tagTree (k:=24) (@leafOk (leftPass book paymentL 12 flagL) item78 463 p7 itemOk78) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item49 463 p7 itemOk49) (@leafOk (leftPass book paymentL 12 flagL) item23 1695 p15 itemOk23)))) (tagTree (k:=460) (tagTree (k:=457) (@leafOk (leftPass book paymentL 12 flagL) item56 1541 p1005 itemOk56) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item1 1079 p24 itemOk1) (@leafOk (leftPass book paymentL 12 flagL) item77 1695 p15 itemOk77))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item6 463 p7 itemOk6) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item60 463 p7 itemOk60) (@leafOk (leftPass book paymentL 12 flagL) item54 1089 p1012 itemOk54)))))
theorem okbranch1049 : LeftTag (leftPass book paymentL 12 flagL) branch1049 := (tagTree (k:=1385) okbranch1029 okbranch1048)
theorem okbranch1050 : LeftTag (leftPass book paymentL 12 flagL) branch1050 := (tagTree (k:=7381) okbranch1021 okbranch1049)
theorem okbranch1144 : LeftTag (leftPass book paymentL 12 flagL) branch1144 := (tagTree (k:=592) (tagTree (k:=284) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item44 1693 p1024 itemOk44) (tagTree (k:=130) (@leafOk (leftPass book paymentL 12 flagL) item22 1080 p790 itemOk22) (@leafOk (leftPass book paymentL 12 flagL) item52 1539 p1028 itemOk52))) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item67 1 1 itemOk67) (tagTree (k:=148) (@leafOk (leftPass book paymentL 12 flagL) item47 786 p810 itemOk47) (@leafOk (leftPass book paymentL 12 flagL) item73 1 1 itemOk73)))) (tagTree (k:=185) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item65 463 p7 itemOk65) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item5 463 p7 itemOk5) (@leafOk (leftPass book paymentL 12 flagL) item10 463 p7 itemOk10))) (tagTree (k:=431) (@leafOk (leftPass book paymentL 12 flagL) item21 5855 p1105 itemOk21) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item64 1079 p259 itemOk64) (@leafOk (leftPass book paymentL 12 flagL) item3 1695 p408 itemOk3)))))
theorem okbranch1152 : LeftTag (leftPass book paymentL 12 flagL) branch1152 := (tagTree (k:=153) (tagTree (k:=6) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item9 463 p28 itemOk9) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item18 1 1 itemOk18) (@leafOk (leftPass book paymentL 12 flagL) item43 1079 p410 itemOk43))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item42 1083 p1108 itemOk42) (tagTree (k:=144) (@leafOk (leftPass book paymentL 12 flagL) item51 466 p1112 itemOk51) (@leafOk (leftPass book paymentL 12 flagL) item66 1 1 itemOk66)))) (tagTree (k:=8) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item4 1387 p549 itemOk4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item8 155 p0 itemOk8) (@leafOk (leftPass book paymentL 12 flagL) item15 1 1 itemOk15))) (tagTree (k:=148) (@leafOk (leftPass book paymentL 12 flagL) item48 6 p373 itemOk48) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item14 1 1 itemOk14) (@leafOk (leftPass book paymentL 12 flagL) item50 1 1 itemOk50)))))
theorem okbranch1153 : LeftTag (leftPass book paymentL 12 flagL) branch1153 := (tagTree (k:=1210) okbranch1144 okbranch1152)
theorem okbranch1154 : LeftTag (leftPass book paymentL 12 flagL) branch1154 := (tagTree (k:=161) (tagTree (k:=156) (tagTree (k:=153) (@leafOk (leftPass book paymentL 12 flagL) item19 617 p315 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item7 1695 p15 itemOk7) (@leafOk (leftPass book paymentL 12 flagL) item20 2927 p4 itemOk20))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item41 1 1 itemOk41) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item36 463 p28 itemOk36) (@leafOk (leftPass book paymentL 12 flagL) item37 1078 p926 itemOk37)))) (tagTree (k:=301) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item39 463 p929 itemOk39) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item40 2 p64 itemOk40) (@leafOk (leftPass book paymentL 12 flagL) item38 465 p309 itemOk38))) (tagTree (k:=308) (@leafOk (leftPass book paymentL 12 flagL) item17 1 1 itemOk17) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item16 1695 p563 itemOk16) (@leafOk (leftPass book paymentL 12 flagL) item26 2927 p4 itemOk26)))))
theorem okbranch1155 : LeftTag (leftPass book paymentL 12 flagL) branch1155 := (tagTree (k:=305) (tagTree (k:=5) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item32 3543 p16 itemOk32) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item35 4160 p568 itemOk35) (@leafOk (leftPass book paymentL 12 flagL) item34 4159 p570 itemOk34))) (tagTree (k:=146) (@leafOk (leftPass book paymentL 12 flagL) item31 3548 p936 itemOk31) (tagTree (k:=4) (@leafOk (leftPass book paymentL 12 flagL) item15 1233 p596 itemOk15) (@leafOk (leftPass book paymentL 12 flagL) item33 4005 p599 itemOk33)))) (tagTree (k:=616) (tagTree (k:=8) (@leafOk (leftPass book paymentL 12 flagL) item12 1 1 itemOk12) (tagTree (k:=309) (@leafOk (leftPass book paymentL 12 flagL) item28 3851 p939 itemOk28) (@leafOk (leftPass book paymentL 12 flagL) item27 3543 p16 itemOk27))) (tagTree (k:=2783) (tagTree (k:=2782) (@leafOk (leftPass book paymentL 12 flagL) item11 617 p406 itemOk11) (@leafOk (leftPass book paymentL 12 flagL) item30 463 p7 itemOk30)) (tagTree (k:=596) (@leafOk (leftPass book paymentL 12 flagL) item29 465 p309 itemOk29) (@leafOk (leftPass book paymentL 12 flagL) item96 6007 p5 itemOk96)))))
theorem okbranch1156 : LeftTag (leftPass book paymentL 12 flagL) branch1156 := (tagTree (k:=773) okbranch1154 okbranch1155)
theorem okbranch1157 : LeftTag (leftPass book paymentL 12 flagL) branch1157 := (tagTree (k:=1673) okbranch1153 okbranch1156)
theorem okbranch1158 : LeftTag (leftPass book paymentL 12 flagL) branch1158 := (tagTree (k:=9866) okbranch1050 okbranch1157)
theorem okbranch1201 : LeftTag (leftPass book paymentL 12 flagL) branch1201 := (tagTree (k:=5550) (tagTree (k:=5547) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item97 7854 p14 itemOk97) (tagTree (k:=5545) (@leafOk (leftPass book paymentL 12 flagL) item92 7239 p17 itemOk92) (@leafOk (leftPass book paymentL 12 flagL) item90 771 p708 itemOk90))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item82 1079 p24 itemOk82) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item88 2311 p1113 itemOk88) (@leafOk (leftPass book paymentL 12 flagL) item75 2937 p1144 itemOk75)))) (tagTree (k:=4) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item61 1695 p104 itemOk61) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item58 3544 p1148 itemOk58) (@leafOk (leftPass book paymentL 12 flagL) item71 3547 p1152 itemOk71))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item69 463 p7 itemOk69) (tagTree (k:=7) (@leafOk (leftPass book paymentL 12 flagL) item80 466 p261 itemOk80) (@leafOk (leftPass book paymentL 12 flagL) item63 3540 p1154 itemOk63)))))
theorem okbranch1233 : LeftTag (leftPass book paymentL 12 flagL) branch1233 := (tagTree (k:=596) (tagTree (k:=7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item70 1378 p1162 itemOk70) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item76 1079 p1163 itemOk76) (@leafOk (leftPass book paymentL 12 flagL) item74 1390 p1169 itemOk74))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item59 463 p7 itemOk59) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item53 1695 p15 itemOk53) (@leafOk (leftPass book paymentL 12 flagL) item46 467 p1171 itemOk46)))) (tagTree (k:=27) (tagTree (k:=3) (@leafOk (leftPass book paymentL 12 flagL) item95 1079 p24 itemOk95) (tagTree (k:=9) (@leafOk (leftPass book paymentL 12 flagL) item89 1079 p259 itemOk89) (@leafOk (leftPass book paymentL 12 flagL) item79 2312 p278 itemOk79))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item57 1695 p15 itemOk57) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item25 4161 p1178 itemOk25) (@leafOk (leftPass book paymentL 12 flagL) item24 4163 p1185 itemOk24)))))
theorem okbranch1234 : LeftTag (leftPass book paymentL 12 flagL) branch1234 := (tagTree (k:=5563) okbranch1201 okbranch1233)
theorem okbranch1235 : LeftTag (leftPass book paymentL 12 flagL) branch1235 := (tagTree (k:=1078) (tagTree (k:=1072) (tagTree (k:=458) (@leafOk (leftPass book paymentL 12 flagL) item73 925 p8 itemOk73) (tagTree (k:=613) (@leafOk (leftPass book paymentL 12 flagL) item84 463 p7 itemOk84) (@leafOk (leftPass book paymentL 12 flagL) item98 463 p7 itemOk98))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item93 463 p7 itemOk93) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item2 1079 p316 itemOk2) (@leafOk (leftPass book paymentL 12 flagL) item83 463 p7 itemOk83)))) (tagTree (k:=609) (tagTree (k:=20) (@leafOk (leftPass book paymentL 12 flagL) item72 1847 p320 itemOk72) (tagTree (k:=131) (@leafOk (leftPass book paymentL 12 flagL) item45 1080 p321 itemOk45) (@leafOk (leftPass book paymentL 12 flagL) item86 155 p0 itemOk86))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item100 463 p7 itemOk100) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item101 463 p28 itemOk101) (@leafOk (leftPass book paymentL 12 flagL) item87 463 p7 itemOk87)))))
theorem okbranch1241 : LeftTag (leftPass book paymentL 12 flagL) branch1241 := (tagTree (k:=594) (tagTree (k:=591) (tagTree (k:=128) (@leafOk (leftPass book paymentL 12 flagL) item55 1062 p322 itemOk55) (tagTree (k:=155) (@leafOk (leftPass book paymentL 12 flagL) item99 925 p323 itemOk99) (@leafOk (leftPass book paymentL 12 flagL) item91 1 1 itemOk91))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item94 1079 p24 itemOk94) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item0 463 p7 itemOk0) (@leafOk (leftPass book paymentL 12 flagL) item78 463 p7 itemOk78)))) (tagTree (k:=29) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item62 309 p18 itemOk62) (tagTree (k:=21) (@leafOk (leftPass book paymentL 12 flagL) item61 1086 p333 itemOk61) (@leafOk (leftPass book paymentL 12 flagL) item51 309 p18 itemOk51))) (tagTree (k:=148) (tagTree (k:=125) (@leafOk (leftPass book paymentL 12 flagL) item23 1695 p15 itemOk23) (@leafOk (leftPass book paymentL 12 flagL) item68 309 p18 itemOk68)) (tagTree (k:=135) (@leafOk (leftPass book paymentL 12 flagL) item52 2138 p1190 itemOk52) (@leafOk (leftPass book paymentL 12 flagL) item56 1386 p354 itemOk56)))))
theorem okbranch1242 : LeftTag (leftPass book paymentL 12 flagL) branch1242 := (tagTree (k:=1714) okbranch1235 okbranch1241)
theorem okbranch1243 : LeftTag (leftPass book paymentL 12 flagL) branch1243 := (tagTree (k:=6321) okbranch1234 okbranch1242)
theorem okbranch1264 : LeftTag (leftPass book paymentL 12 flagL) branch1264 := (tagTree (k:=32) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item1 1079 p24 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item77 1695 p15 itemOk77) (@leafOk (leftPass book paymentL 12 flagL) item6 463 p7 itemOk6))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item60 463 p7 itemOk60) (tagTree (k:=20) (@leafOk (leftPass book paymentL 12 flagL) item54 1088 p1197 itemOk54) (@leafOk (leftPass book paymentL 12 flagL) item44 1693 p1207 itemOk44)))) (tagTree (k:=432) (tagTree (k:=124) (@leafOk (leftPass book paymentL 12 flagL) item22 1080 p1210 itemOk22) (tagTree (k:=160) (@leafOk (leftPass book paymentL 12 flagL) item67 155 p0 itemOk67) (@leafOk (leftPass book paymentL 12 flagL) item47 786 p405 itemOk47))) (tagTree (k:=154) (@leafOk (leftPass book paymentL 12 flagL) item73 1 1 itemOk73) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item65 463 p238 itemOk65) (@leafOk (leftPass book paymentL 12 flagL) item5 463 p7 itemOk5)))))
theorem okbranch1367 : LeftTag (leftPass book paymentL 12 flagL) branch1367 := (tagTree (k:=619) (tagTree (k:=615) (tagTree (k:=152) (@leafOk (leftPass book paymentL 12 flagL) item10 463 p7 itemOk10) (tagTree (k:=462) (@leafOk (leftPass book paymentL 12 flagL) item66 617 p406 itemOk66) (@leafOk (leftPass book paymentL 12 flagL) item64 1079 p259 itemOk64))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item3 1695 p408 itemOk3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item9 463 p28 itemOk9) (@leafOk (leftPass book paymentL 12 flagL) item18 1 1 itemOk18)))) (tagTree (k:=21) (tagTree (k:=3) (@leafOk (leftPass book paymentL 12 flagL) item43 1079 p410 itemOk43) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item42 1083 p415 itemOk42) (@leafOk (leftPass book paymentL 12 flagL) item51 466 p419 itemOk51))) (tagTree (k:=129) (@leafOk (leftPass book paymentL 12 flagL) item21 5398 p1312 itemOk21) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item4 1387 p549 itemOk4) (@leafOk (leftPass book paymentL 12 flagL) item8 155 p0 itemOk8)))))
theorem okbranch1368 : LeftTag (leftPass book paymentL 12 flagL) branch1368 := (tagTree (k:=620) okbranch1264 okbranch1367)
theorem okbranch1369 : LeftTag (leftPass book paymentL 12 flagL) branch1369 := (tagTree (k:=464) (tagTree (k:=308) (tagTree (k:=6) (@leafOk (leftPass book paymentL 12 flagL) item15 1 1 itemOk15) (tagTree (k:=148) (@leafOk (leftPass book paymentL 12 flagL) item50 155 p0 itemOk50) (@leafOk (leftPass book paymentL 12 flagL) item14 1 1 itemOk14))) (tagTree (k:=153) (@leafOk (leftPass book paymentL 12 flagL) item19 617 p315 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item7 1695 p15 itemOk7) (@leafOk (leftPass book paymentL 12 flagL) item20 2927 p4 itemOk20)))) (tagTree (k:=8) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item26 3543 p553 itemOk26) (tagTree (k:=4) (@leafOk (leftPass book paymentL 12 flagL) item37 1080 p558 itemOk37) (@leafOk (leftPass book paymentL 12 flagL) item39 463 p559 itemOk39))) (tagTree (k:=298) (@leafOk (leftPass book paymentL 12 flagL) item38 465 p561 itemOk38) (tagTree (k:=157) (@leafOk (leftPass book paymentL 12 flagL) item17 1 1 itemOk17) (@leafOk (leftPass book paymentL 12 flagL) item36 1 1 itemOk36)))))
theorem okbranch1370 : LeftTag (leftPass book paymentL 12 flagL) branch1370 := (tagTree (k:=154) (tagTree (k:=7) (tagTree (k:=3) (@leafOk (leftPass book paymentL 12 flagL) item16 1695 p563 itemOk16) (tagTree (k:=2) (@leafOk (leftPass book paymentL 12 flagL) item32 3543 p16 itemOk32) (@leafOk (leftPass book paymentL 12 flagL) item35 4160 p568 itemOk35))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item34 4159 p570 itemOk34) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item28 4159 p574 itemOk28) (@leafOk (leftPass book paymentL 12 flagL) item31 3547 p595 itemOk31)))) (tagTree (k:=471) (tagTree (k:=4) (@leafOk (leftPass book paymentL 12 flagL) item15 1233 p596 itemOk15) (tagTree (k:=150) (@leafOk (leftPass book paymentL 12 flagL) item33 4005 p599 itemOk33) (@leafOk (leftPass book paymentL 12 flagL) item13 1 1 itemOk13))) (tagTree (k:=3081) (tagTree (k:=299) (@leafOk (leftPass book paymentL 12 flagL) item27 3543 p16 itemOk27) (@leafOk (leftPass book paymentL 12 flagL) item11 617 p406 itemOk11)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 12 flagL) item30 463 p7 itemOk30) (@leafOk (leftPass book paymentL 12 flagL) item29 465 p309 itemOk29)))))
theorem okbranch1371 : LeftTag (leftPass book paymentL 12 flagL) branch1371 := (tagTree (k:=1078) okbranch1369 okbranch1370)
theorem okbranch1372 : LeftTag (leftPass book paymentL 12 flagL) branch1372 := (tagTree (k:=1391) okbranch1368 okbranch1371)
theorem okbranch1373 : LeftTag (leftPass book paymentL 12 flagL) branch1373 := (tagTree (k:=9243) okbranch1243 okbranch1372)
theorem okbranch1374 : LeftTag (leftPass book paymentL 12 flagL) branch1374 := (tagTree (k:=16613) okbranch1158 okbranch1373)
theorem okbranch1375 : LeftTag (leftPass book paymentL 12 flagL) branch1375 := (tagTree (k:=31436) okbranch970 okbranch1374)
theorem okforest : LeftTag (leftPass book paymentL 12 flagL) forest := (tagShift (k:=76) okbranch1375)
theorem side0to4 : RegionTag forest book 12 flagR c1233 0 4 := ⟨by decide +kernel⟩
theorem side4to6 : RegionTag forest book 12 flagR c1233 4 2 := ⟨by decide +kernel⟩
theorem side6to10 : RegionTag forest book 12 flagR c1233 6 4 := ⟨by decide +kernel⟩
theorem side4to10 : RegionTag forest book 12 flagR c1233 4 6 := tagJoin side4to6 side6to10
theorem side0to10 : RegionTag forest book 12 flagR c1233 0 10 := tagJoin side0to4 side4to10
theorem side10to14 : RegionTag forest book 12 flagR c1233 10 4 := ⟨by decide +kernel⟩
theorem side14to16 : RegionTag forest book 12 flagR c1233 14 2 := ⟨by decide +kernel⟩
theorem side16to20 : RegionTag forest book 12 flagR c1233 16 4 := ⟨by decide +kernel⟩
theorem side14to20 : RegionTag forest book 12 flagR c1233 14 6 := tagJoin side14to16 side16to20
theorem side10to20 : RegionTag forest book 12 flagR c1233 10 10 := tagJoin side10to14 side14to20
theorem side0to20 : RegionTag forest book 12 flagR c1233 0 20 := tagJoin side0to10 side10to20
theorem side20to24 : RegionTag forest book 12 flagR c1233 20 4 := ⟨by decide +kernel⟩
theorem side24to26 : RegionTag forest book 12 flagR c1233 24 2 := ⟨by decide +kernel⟩
theorem side26to30 : RegionTag forest book 12 flagR c1233 26 4 := ⟨by decide +kernel⟩
theorem side24to30 : RegionTag forest book 12 flagR c1233 24 6 := tagJoin side24to26 side26to30
theorem side20to30 : RegionTag forest book 12 flagR c1233 20 10 := tagJoin side20to24 side24to30
theorem side30to34 : RegionTag forest book 12 flagR c1233 30 4 := ⟨by decide +kernel⟩
theorem side34to36 : RegionTag forest book 12 flagR c1233 34 2 := ⟨by decide +kernel⟩
theorem side36to40 : RegionTag forest book 12 flagR c1233 36 4 := ⟨by decide +kernel⟩
theorem side34to40 : RegionTag forest book 12 flagR c1233 34 6 := tagJoin side34to36 side36to40
theorem side30to40 : RegionTag forest book 12 flagR c1233 30 10 := tagJoin side30to34 side34to40
theorem side20to40 : RegionTag forest book 12 flagR c1233 20 20 := tagJoin side20to30 side30to40
theorem side0to40 : RegionTag forest book 12 flagR c1233 0 40 := tagJoin side0to20 side20to40
theorem side40to44 : RegionTag forest book 12 flagR c1233 40 4 := ⟨by decide +kernel⟩
theorem side44to46 : RegionTag forest book 12 flagR c1233 44 2 := ⟨by decide +kernel⟩
theorem side46to50 : RegionTag forest book 12 flagR c1233 46 4 := ⟨by decide +kernel⟩
theorem side44to50 : RegionTag forest book 12 flagR c1233 44 6 := tagJoin side44to46 side46to50
theorem side40to50 : RegionTag forest book 12 flagR c1233 40 10 := tagJoin side40to44 side44to50
theorem side50to54 : RegionTag forest book 12 flagR c1233 50 4 := ⟨by decide +kernel⟩
theorem side54to56 : RegionTag forest book 12 flagR c1233 54 2 := ⟨by decide +kernel⟩
theorem side56to60 : RegionTag forest book 12 flagR c1233 56 4 := ⟨by decide +kernel⟩
theorem side54to60 : RegionTag forest book 12 flagR c1233 54 6 := tagJoin side54to56 side56to60
theorem side50to60 : RegionTag forest book 12 flagR c1233 50 10 := tagJoin side50to54 side54to60
theorem side40to60 : RegionTag forest book 12 flagR c1233 40 20 := tagJoin side40to50 side50to60
theorem side60to64 : RegionTag forest book 12 flagR c1233 60 4 := ⟨by decide +kernel⟩
theorem side64to66 : RegionTag forest book 12 flagR c1233 64 2 := ⟨by decide +kernel⟩
theorem side66to70 : RegionTag forest book 12 flagR c1233 66 4 := ⟨by decide +kernel⟩
theorem side64to70 : RegionTag forest book 12 flagR c1233 64 6 := tagJoin side64to66 side66to70
theorem side60to70 : RegionTag forest book 12 flagR c1233 60 10 := tagJoin side60to64 side64to70
theorem side70to74 : RegionTag forest book 12 flagR c1233 70 4 := ⟨by decide +kernel⟩
theorem side74to76 : RegionTag forest book 12 flagR c1233 74 2 := ⟨by decide +kernel⟩
theorem side76to80 : RegionTag forest book 12 flagR c1233 76 4 := ⟨by decide +kernel⟩
theorem side74to80 : RegionTag forest book 12 flagR c1233 74 6 := tagJoin side74to76 side76to80
theorem side70to80 : RegionTag forest book 12 flagR c1233 70 10 := tagJoin side70to74 side74to80
theorem side60to80 : RegionTag forest book 12 flagR c1233 60 20 := tagJoin side60to70 side70to80
theorem side40to80 : RegionTag forest book 12 flagR c1233 40 40 := tagJoin side40to60 side60to80
theorem side0to80 : RegionTag forest book 12 flagR c1233 0 80 := tagJoin side0to40 side40to80
theorem side80to84 : RegionTag forest book 12 flagR c1233 80 4 := ⟨by decide +kernel⟩
theorem side84to86 : RegionTag forest book 12 flagR c1233 84 2 := ⟨by decide +kernel⟩
theorem side86to90 : RegionTag forest book 12 flagR c1233 86 4 := ⟨by decide +kernel⟩
theorem side84to90 : RegionTag forest book 12 flagR c1233 84 6 := tagJoin side84to86 side86to90
theorem side80to90 : RegionTag forest book 12 flagR c1233 80 10 := tagJoin side80to84 side84to90
theorem side90to94 : RegionTag forest book 12 flagR c1233 90 4 := ⟨by decide +kernel⟩
theorem side94to96 : RegionTag forest book 12 flagR c1233 94 2 := ⟨by decide +kernel⟩
theorem side96to100 : RegionTag forest book 12 flagR c1233 96 4 := ⟨by decide +kernel⟩
theorem side94to100 : RegionTag forest book 12 flagR c1233 94 6 := tagJoin side94to96 side96to100
theorem side90to100 : RegionTag forest book 12 flagR c1233 90 10 := tagJoin side90to94 side94to100
theorem side80to100 : RegionTag forest book 12 flagR c1233 80 20 := tagJoin side80to90 side90to100
theorem side100to104 : RegionTag forest book 12 flagR c1233 100 4 := ⟨by decide +kernel⟩
theorem side104to106 : RegionTag forest book 12 flagR c1233 104 2 := ⟨by decide +kernel⟩
theorem side106to110 : RegionTag forest book 12 flagR c1233 106 4 := ⟨by decide +kernel⟩
theorem side104to110 : RegionTag forest book 12 flagR c1233 104 6 := tagJoin side104to106 side106to110
theorem side100to110 : RegionTag forest book 12 flagR c1233 100 10 := tagJoin side100to104 side104to110
theorem side110to114 : RegionTag forest book 12 flagR c1233 110 4 := ⟨by decide +kernel⟩
theorem side114to116 : RegionTag forest book 12 flagR c1233 114 2 := ⟨by decide +kernel⟩
theorem side116to120 : RegionTag forest book 12 flagR c1233 116 4 := ⟨by decide +kernel⟩
theorem side114to120 : RegionTag forest book 12 flagR c1233 114 6 := tagJoin side114to116 side116to120
theorem side110to120 : RegionTag forest book 12 flagR c1233 110 10 := tagJoin side110to114 side114to120
theorem side100to120 : RegionTag forest book 12 flagR c1233 100 20 := tagJoin side100to110 side110to120
theorem side80to120 : RegionTag forest book 12 flagR c1233 80 40 := tagJoin side80to100 side100to120
theorem side120to124 : RegionTag forest book 12 flagR c1233 120 4 := ⟨by decide +kernel⟩
theorem side124to126 : RegionTag forest book 12 flagR c1233 124 2 := ⟨by decide +kernel⟩
theorem side126to130 : RegionTag forest book 12 flagR c1233 126 4 := ⟨by decide +kernel⟩
theorem side124to130 : RegionTag forest book 12 flagR c1233 124 6 := tagJoin side124to126 side126to130
theorem side120to130 : RegionTag forest book 12 flagR c1233 120 10 := tagJoin side120to124 side124to130
theorem side130to134 : RegionTag forest book 12 flagR c1233 130 4 := ⟨by decide +kernel⟩
theorem side134to136 : RegionTag forest book 12 flagR c1233 134 2 := ⟨by decide +kernel⟩
theorem side136to140 : RegionTag forest book 12 flagR c1233 136 4 := ⟨by decide +kernel⟩
theorem side134to140 : RegionTag forest book 12 flagR c1233 134 6 := tagJoin side134to136 side136to140
theorem side130to140 : RegionTag forest book 12 flagR c1233 130 10 := tagJoin side130to134 side134to140
theorem side120to140 : RegionTag forest book 12 flagR c1233 120 20 := tagJoin side120to130 side130to140
theorem side140to144 : RegionTag forest book 12 flagR c1233 140 4 := ⟨by decide +kernel⟩
theorem side144to146 : RegionTag forest book 12 flagR c1233 144 2 := ⟨by decide +kernel⟩
theorem side146to150 : RegionTag forest book 12 flagR c1233 146 4 := ⟨by decide +kernel⟩
theorem side144to150 : RegionTag forest book 12 flagR c1233 144 6 := tagJoin side144to146 side146to150
theorem side140to150 : RegionTag forest book 12 flagR c1233 140 10 := tagJoin side140to144 side144to150
theorem side150to152 : RegionTag forest book 12 flagR c1233 150 2 := ⟨by decide +kernel⟩
theorem side152to156 : RegionTag forest book 12 flagR c1233 152 4 := ⟨by decide +kernel⟩
theorem side150to156 : RegionTag forest book 12 flagR c1233 150 6 := tagJoin side150to152 side152to156
theorem side156to158 : RegionTag forest book 12 flagR c1233 156 2 := ⟨by decide +kernel⟩
theorem side158to162 : RegionTag forest book 12 flagR c1233 158 4 := ⟨by decide +kernel⟩
theorem side156to162 : RegionTag forest book 12 flagR c1233 156 6 := tagJoin side156to158 side158to162
theorem side150to162 : RegionTag forest book 12 flagR c1233 150 12 := tagJoin side150to156 side156to162
theorem side140to162 : RegionTag forest book 12 flagR c1233 140 22 := tagJoin side140to150 side150to162
theorem side120to162 : RegionTag forest book 12 flagR c1233 120 42 := tagJoin side120to140 side140to162
theorem side80to162 : RegionTag forest book 12 flagR c1233 80 82 := tagJoin side80to120 side120to162
theorem side0to162 : RegionTag forest book 12 flagR c1233 0 162 := tagJoin side0to80 side80to162
theorem side162to166 : RegionTag forest book 12 flagR c1233 162 4 := ⟨by decide +kernel⟩
theorem side166to168 : RegionTag forest book 12 flagR c1233 166 2 := ⟨by decide +kernel⟩
theorem side168to172 : RegionTag forest book 12 flagR c1233 168 4 := ⟨by decide +kernel⟩
theorem side166to172 : RegionTag forest book 12 flagR c1233 166 6 := tagJoin side166to168 side168to172
theorem side162to172 : RegionTag forest book 12 flagR c1233 162 10 := tagJoin side162to166 side166to172
theorem side172to176 : RegionTag forest book 12 flagR c1233 172 4 := ⟨by decide +kernel⟩
theorem side176to178 : RegionTag forest book 12 flagR c1233 176 2 := ⟨by decide +kernel⟩
theorem side178to182 : RegionTag forest book 12 flagR c1233 178 4 := ⟨by decide +kernel⟩
theorem side176to182 : RegionTag forest book 12 flagR c1233 176 6 := tagJoin side176to178 side178to182
theorem side172to182 : RegionTag forest book 12 flagR c1233 172 10 := tagJoin side172to176 side176to182
theorem side162to182 : RegionTag forest book 12 flagR c1233 162 20 := tagJoin side162to172 side172to182
theorem side182to186 : RegionTag forest book 12 flagR c1233 182 4 := ⟨by decide +kernel⟩
theorem side186to188 : RegionTag forest book 12 flagR c1233 186 2 := ⟨by decide +kernel⟩
theorem side188to192 : RegionTag forest book 12 flagR c1233 188 4 := ⟨by decide +kernel⟩
theorem side186to192 : RegionTag forest book 12 flagR c1233 186 6 := tagJoin side186to188 side188to192
theorem side182to192 : RegionTag forest book 12 flagR c1233 182 10 := tagJoin side182to186 side186to192
theorem side192to196 : RegionTag forest book 12 flagR c1233 192 4 := ⟨by decide +kernel⟩
theorem side196to198 : RegionTag forest book 12 flagR c1233 196 2 := ⟨by decide +kernel⟩
theorem side198to202 : RegionTag forest book 12 flagR c1233 198 4 := ⟨by decide +kernel⟩
theorem side196to202 : RegionTag forest book 12 flagR c1233 196 6 := tagJoin side196to198 side198to202
theorem side192to202 : RegionTag forest book 12 flagR c1233 192 10 := tagJoin side192to196 side196to202
theorem side182to202 : RegionTag forest book 12 flagR c1233 182 20 := tagJoin side182to192 side192to202
theorem side162to202 : RegionTag forest book 12 flagR c1233 162 40 := tagJoin side162to182 side182to202
theorem side202to206 : RegionTag forest book 12 flagR c1233 202 4 := ⟨by decide +kernel⟩
theorem side206to208 : RegionTag forest book 12 flagR c1233 206 2 := ⟨by decide +kernel⟩
theorem side208to212 : RegionTag forest book 12 flagR c1233 208 4 := ⟨by decide +kernel⟩
theorem side206to212 : RegionTag forest book 12 flagR c1233 206 6 := tagJoin side206to208 side208to212
theorem side202to212 : RegionTag forest book 12 flagR c1233 202 10 := tagJoin side202to206 side206to212
theorem side212to216 : RegionTag forest book 12 flagR c1233 212 4 := ⟨by decide +kernel⟩
theorem side216to218 : RegionTag forest book 12 flagR c1233 216 2 := ⟨by decide +kernel⟩
theorem side218to222 : RegionTag forest book 12 flagR c1233 218 4 := ⟨by decide +kernel⟩
theorem side216to222 : RegionTag forest book 12 flagR c1233 216 6 := tagJoin side216to218 side218to222
theorem side212to222 : RegionTag forest book 12 flagR c1233 212 10 := tagJoin side212to216 side216to222
theorem side202to222 : RegionTag forest book 12 flagR c1233 202 20 := tagJoin side202to212 side212to222
theorem side222to226 : RegionTag forest book 12 flagR c1233 222 4 := ⟨by decide +kernel⟩
theorem side226to228 : RegionTag forest book 12 flagR c1233 226 2 := ⟨by decide +kernel⟩
theorem side228to232 : RegionTag forest book 12 flagR c1233 228 4 := ⟨by decide +kernel⟩
theorem side226to232 : RegionTag forest book 12 flagR c1233 226 6 := tagJoin side226to228 side228to232
theorem side222to232 : RegionTag forest book 12 flagR c1233 222 10 := tagJoin side222to226 side226to232
theorem side232to236 : RegionTag forest book 12 flagR c1233 232 4 := ⟨by decide +kernel⟩
theorem side236to238 : RegionTag forest book 12 flagR c1233 236 2 := ⟨by decide +kernel⟩
theorem side238to242 : RegionTag forest book 12 flagR c1233 238 4 := ⟨by decide +kernel⟩
theorem side236to242 : RegionTag forest book 12 flagR c1233 236 6 := tagJoin side236to238 side238to242
theorem side232to242 : RegionTag forest book 12 flagR c1233 232 10 := tagJoin side232to236 side236to242
theorem side222to242 : RegionTag forest book 12 flagR c1233 222 20 := tagJoin side222to232 side232to242
theorem side202to242 : RegionTag forest book 12 flagR c1233 202 40 := tagJoin side202to222 side222to242
theorem side162to242 : RegionTag forest book 12 flagR c1233 162 80 := tagJoin side162to202 side202to242
theorem side242to246 : RegionTag forest book 12 flagR c1233 242 4 := ⟨by decide +kernel⟩
theorem side246to248 : RegionTag forest book 12 flagR c1233 246 2 := ⟨by decide +kernel⟩
theorem side248to252 : RegionTag forest book 12 flagR c1233 248 4 := ⟨by decide +kernel⟩
theorem side246to252 : RegionTag forest book 12 flagR c1233 246 6 := tagJoin side246to248 side248to252
theorem side242to252 : RegionTag forest book 12 flagR c1233 242 10 := tagJoin side242to246 side246to252
theorem side252to256 : RegionTag forest book 12 flagR c1233 252 4 := ⟨by decide +kernel⟩
theorem side256to258 : RegionTag forest book 12 flagR c1233 256 2 := ⟨by decide +kernel⟩
theorem side258to262 : RegionTag forest book 12 flagR c1233 258 4 := ⟨by decide +kernel⟩
theorem side256to262 : RegionTag forest book 12 flagR c1233 256 6 := tagJoin side256to258 side258to262
theorem side252to262 : RegionTag forest book 12 flagR c1233 252 10 := tagJoin side252to256 side256to262
theorem side242to262 : RegionTag forest book 12 flagR c1233 242 20 := tagJoin side242to252 side252to262
theorem side262to266 : RegionTag forest book 12 flagR c1233 262 4 := ⟨by decide +kernel⟩
theorem side266to268 : RegionTag forest book 12 flagR c1233 266 2 := ⟨by decide +kernel⟩
theorem side268to272 : RegionTag forest book 12 flagR c1233 268 4 := ⟨by decide +kernel⟩
theorem side266to272 : RegionTag forest book 12 flagR c1233 266 6 := tagJoin side266to268 side268to272
theorem side262to272 : RegionTag forest book 12 flagR c1233 262 10 := tagJoin side262to266 side266to272
theorem side272to276 : RegionTag forest book 12 flagR c1233 272 4 := ⟨by decide +kernel⟩
theorem side276to278 : RegionTag forest book 12 flagR c1233 276 2 := ⟨by decide +kernel⟩
theorem side278to282 : RegionTag forest book 12 flagR c1233 278 4 := ⟨by decide +kernel⟩
theorem side276to282 : RegionTag forest book 12 flagR c1233 276 6 := tagJoin side276to278 side278to282
theorem side272to282 : RegionTag forest book 12 flagR c1233 272 10 := tagJoin side272to276 side276to282
theorem side262to282 : RegionTag forest book 12 flagR c1233 262 20 := tagJoin side262to272 side272to282
theorem side242to282 : RegionTag forest book 12 flagR c1233 242 40 := tagJoin side242to262 side262to282
theorem side282to286 : RegionTag forest book 12 flagR c1233 282 4 := ⟨by decide +kernel⟩
theorem side286to288 : RegionTag forest book 12 flagR c1233 286 2 := ⟨by decide +kernel⟩
theorem side288to292 : RegionTag forest book 12 flagR c1233 288 4 := ⟨by decide +kernel⟩
theorem side286to292 : RegionTag forest book 12 flagR c1233 286 6 := tagJoin side286to288 side288to292
theorem side282to292 : RegionTag forest book 12 flagR c1233 282 10 := tagJoin side282to286 side286to292
theorem side292to296 : RegionTag forest book 12 flagR c1233 292 4 := ⟨by decide +kernel⟩
theorem side296to298 : RegionTag forest book 12 flagR c1233 296 2 := ⟨by decide +kernel⟩
theorem side298to302 : RegionTag forest book 12 flagR c1233 298 4 := ⟨by decide +kernel⟩
theorem side296to302 : RegionTag forest book 12 flagR c1233 296 6 := tagJoin side296to298 side298to302
theorem side292to302 : RegionTag forest book 12 flagR c1233 292 10 := tagJoin side292to296 side296to302
theorem side282to302 : RegionTag forest book 12 flagR c1233 282 20 := tagJoin side282to292 side292to302
theorem side302to306 : RegionTag forest book 12 flagR c1233 302 4 := ⟨by decide +kernel⟩
theorem side306to308 : RegionTag forest book 12 flagR c1233 306 2 := ⟨by decide +kernel⟩
theorem side308to312 : RegionTag forest book 12 flagR c1233 308 4 := ⟨by decide +kernel⟩
theorem side306to312 : RegionTag forest book 12 flagR c1233 306 6 := tagJoin side306to308 side308to312
theorem side302to312 : RegionTag forest book 12 flagR c1233 302 10 := tagJoin side302to306 side306to312
theorem side312to314 : RegionTag forest book 12 flagR c1233 312 2 := ⟨by decide +kernel⟩
theorem side314to318 : RegionTag forest book 12 flagR c1233 314 4 := ⟨by decide +kernel⟩
theorem side312to318 : RegionTag forest book 12 flagR c1233 312 6 := tagJoin side312to314 side314to318
theorem side318to320 : RegionTag forest book 12 flagR c1233 318 2 := ⟨by decide +kernel⟩
theorem side320to324 : RegionTag forest book 12 flagR c1233 320 4 := ⟨by decide +kernel⟩
theorem side318to324 : RegionTag forest book 12 flagR c1233 318 6 := tagJoin side318to320 side320to324
theorem side312to324 : RegionTag forest book 12 flagR c1233 312 12 := tagJoin side312to318 side318to324
theorem side302to324 : RegionTag forest book 12 flagR c1233 302 22 := tagJoin side302to312 side312to324
theorem side282to324 : RegionTag forest book 12 flagR c1233 282 42 := tagJoin side282to302 side302to324
theorem side242to324 : RegionTag forest book 12 flagR c1233 242 82 := tagJoin side242to282 side282to324
theorem side162to324 : RegionTag forest book 12 flagR c1233 162 162 := tagJoin side162to242 side242to324
theorem side0to324 : RegionTag forest book 12 flagR c1233 0 324 := tagJoin side0to162 side162to324

theorem complete : Complete forest book 12 paymentL paymentR flagL flagR c1233 :=
  tagFinish colsCount clean funds okforest side0to324

end EdenSeven.R12330
#print axioms EdenSeven.R12330.complete
