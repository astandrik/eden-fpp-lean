import Q7STag
import Q7SForest10330
import Q7SRaw1033

namespace EdenSeven.R10330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

theorem colsCount : c1033.length = 316 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel

private theorem leafOk {p : Cut → Bool} {r : Cut} {n w : Nat} (v : p r = true) :
    LeftTag p (.piece n w r) := ⟨v⟩

private theorem firstBool {x y : Bool} : (x && y) = true → x = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.1
private theorem sndBool {x y : Bool} : (x && y) = true → y = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.2
private theorem train0 : ((leftPass book paymentL 10 flagL) item0 && ((leftPass book paymentL 10 flagL) item1 && ((leftPass book paymentL 10 flagL) item2 && ((leftPass book paymentL 10 flagL) item3 && ((leftPass book paymentL 10 flagL) item4 && ((leftPass book paymentL 10 flagL) item5 && ((leftPass book paymentL 10 flagL) item6 && ((leftPass book paymentL 10 flagL) item7 && ((leftPass book paymentL 10 flagL) item8 && ((leftPass book paymentL 10 flagL) item9)))))))))) = true := by decide +kernel
private theorem itemOk0 : (leftPass book paymentL 10 flagL) item0 = true := firstBool train0
private theorem itemOk1 : (leftPass book paymentL 10 flagL) item1 = true := firstBool (sndBool train0)
private theorem itemOk2 : (leftPass book paymentL 10 flagL) item2 = true := firstBool (sndBool (sndBool train0))
private theorem itemOk3 : (leftPass book paymentL 10 flagL) item3 = true := firstBool (sndBool (sndBool (sndBool train0)))
private theorem itemOk4 : (leftPass book paymentL 10 flagL) item4 = true := firstBool (sndBool (sndBool (sndBool (sndBool train0))))
private theorem itemOk5 : (leftPass book paymentL 10 flagL) item5 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))
private theorem itemOk6 : (leftPass book paymentL 10 flagL) item6 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))
private theorem itemOk7 : (leftPass book paymentL 10 flagL) item7 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))
private theorem itemOk8 : (leftPass book paymentL 10 flagL) item8 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))))
private theorem itemOk9 : (leftPass book paymentL 10 flagL) item9 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))))
private theorem train10 : ((leftPass book paymentL 10 flagL) item10 && ((leftPass book paymentL 10 flagL) item11 && ((leftPass book paymentL 10 flagL) item12 && ((leftPass book paymentL 10 flagL) item13 && ((leftPass book paymentL 10 flagL) item14 && ((leftPass book paymentL 10 flagL) item15 && ((leftPass book paymentL 10 flagL) item16 && ((leftPass book paymentL 10 flagL) item17 && ((leftPass book paymentL 10 flagL) item18 && ((leftPass book paymentL 10 flagL) item19)))))))))) = true := by decide +kernel
private theorem itemOk10 : (leftPass book paymentL 10 flagL) item10 = true := firstBool train10
private theorem itemOk11 : (leftPass book paymentL 10 flagL) item11 = true := firstBool (sndBool train10)
private theorem itemOk12 : (leftPass book paymentL 10 flagL) item12 = true := firstBool (sndBool (sndBool train10))
private theorem itemOk13 : (leftPass book paymentL 10 flagL) item13 = true := firstBool (sndBool (sndBool (sndBool train10)))
private theorem itemOk14 : (leftPass book paymentL 10 flagL) item14 = true := firstBool (sndBool (sndBool (sndBool (sndBool train10))))
private theorem itemOk15 : (leftPass book paymentL 10 flagL) item15 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))
private theorem itemOk16 : (leftPass book paymentL 10 flagL) item16 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))
private theorem itemOk17 : (leftPass book paymentL 10 flagL) item17 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))
private theorem itemOk18 : (leftPass book paymentL 10 flagL) item18 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))))
private theorem itemOk19 : (leftPass book paymentL 10 flagL) item19 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))))
private theorem train20 : ((leftPass book paymentL 10 flagL) item20 && ((leftPass book paymentL 10 flagL) item21 && ((leftPass book paymentL 10 flagL) item22 && ((leftPass book paymentL 10 flagL) item23 && ((leftPass book paymentL 10 flagL) item24 && ((leftPass book paymentL 10 flagL) item25 && ((leftPass book paymentL 10 flagL) item26 && ((leftPass book paymentL 10 flagL) item27 && ((leftPass book paymentL 10 flagL) item28 && ((leftPass book paymentL 10 flagL) item29)))))))))) = true := by decide +kernel
private theorem itemOk20 : (leftPass book paymentL 10 flagL) item20 = true := firstBool train20
private theorem itemOk21 : (leftPass book paymentL 10 flagL) item21 = true := firstBool (sndBool train20)
private theorem itemOk22 : (leftPass book paymentL 10 flagL) item22 = true := firstBool (sndBool (sndBool train20))
private theorem itemOk23 : (leftPass book paymentL 10 flagL) item23 = true := firstBool (sndBool (sndBool (sndBool train20)))
private theorem itemOk24 : (leftPass book paymentL 10 flagL) item24 = true := firstBool (sndBool (sndBool (sndBool (sndBool train20))))
private theorem itemOk25 : (leftPass book paymentL 10 flagL) item25 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))
private theorem itemOk26 : (leftPass book paymentL 10 flagL) item26 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))
private theorem itemOk27 : (leftPass book paymentL 10 flagL) item27 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))
private theorem itemOk28 : (leftPass book paymentL 10 flagL) item28 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))))
private theorem itemOk29 : (leftPass book paymentL 10 flagL) item29 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))))
private theorem train30 : ((leftPass book paymentL 10 flagL) item30 && ((leftPass book paymentL 10 flagL) item31 && ((leftPass book paymentL 10 flagL) item32 && ((leftPass book paymentL 10 flagL) item33 && ((leftPass book paymentL 10 flagL) item34 && ((leftPass book paymentL 10 flagL) item35 && ((leftPass book paymentL 10 flagL) item36 && ((leftPass book paymentL 10 flagL) item37 && ((leftPass book paymentL 10 flagL) item38 && ((leftPass book paymentL 10 flagL) item39)))))))))) = true := by decide +kernel
private theorem itemOk30 : (leftPass book paymentL 10 flagL) item30 = true := firstBool train30
private theorem itemOk31 : (leftPass book paymentL 10 flagL) item31 = true := firstBool (sndBool train30)
private theorem itemOk32 : (leftPass book paymentL 10 flagL) item32 = true := firstBool (sndBool (sndBool train30))
private theorem itemOk33 : (leftPass book paymentL 10 flagL) item33 = true := firstBool (sndBool (sndBool (sndBool train30)))
private theorem itemOk34 : (leftPass book paymentL 10 flagL) item34 = true := firstBool (sndBool (sndBool (sndBool (sndBool train30))))
private theorem itemOk35 : (leftPass book paymentL 10 flagL) item35 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))
private theorem itemOk36 : (leftPass book paymentL 10 flagL) item36 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))
private theorem itemOk37 : (leftPass book paymentL 10 flagL) item37 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))
private theorem itemOk38 : (leftPass book paymentL 10 flagL) item38 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))))
private theorem itemOk39 : (leftPass book paymentL 10 flagL) item39 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))))
private theorem train40 : ((leftPass book paymentL 10 flagL) item40 && ((leftPass book paymentL 10 flagL) item41 && ((leftPass book paymentL 10 flagL) item42 && ((leftPass book paymentL 10 flagL) item43 && ((leftPass book paymentL 10 flagL) item44 && ((leftPass book paymentL 10 flagL) item45 && ((leftPass book paymentL 10 flagL) item46 && ((leftPass book paymentL 10 flagL) item47 && ((leftPass book paymentL 10 flagL) item48 && ((leftPass book paymentL 10 flagL) item49)))))))))) = true := by decide +kernel
private theorem itemOk40 : (leftPass book paymentL 10 flagL) item40 = true := firstBool train40
private theorem itemOk41 : (leftPass book paymentL 10 flagL) item41 = true := firstBool (sndBool train40)
private theorem itemOk42 : (leftPass book paymentL 10 flagL) item42 = true := firstBool (sndBool (sndBool train40))
private theorem itemOk43 : (leftPass book paymentL 10 flagL) item43 = true := firstBool (sndBool (sndBool (sndBool train40)))
private theorem itemOk44 : (leftPass book paymentL 10 flagL) item44 = true := firstBool (sndBool (sndBool (sndBool (sndBool train40))))
private theorem itemOk45 : (leftPass book paymentL 10 flagL) item45 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))
private theorem itemOk46 : (leftPass book paymentL 10 flagL) item46 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))
private theorem itemOk47 : (leftPass book paymentL 10 flagL) item47 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))
private theorem itemOk48 : (leftPass book paymentL 10 flagL) item48 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))))
private theorem itemOk49 : (leftPass book paymentL 10 flagL) item49 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))))
private theorem train50 : ((leftPass book paymentL 10 flagL) item50 && ((leftPass book paymentL 10 flagL) item51 && ((leftPass book paymentL 10 flagL) item52 && ((leftPass book paymentL 10 flagL) item53 && ((leftPass book paymentL 10 flagL) item54 && ((leftPass book paymentL 10 flagL) item55 && ((leftPass book paymentL 10 flagL) item56 && ((leftPass book paymentL 10 flagL) item57 && ((leftPass book paymentL 10 flagL) item58 && ((leftPass book paymentL 10 flagL) item59)))))))))) = true := by decide +kernel
private theorem itemOk50 : (leftPass book paymentL 10 flagL) item50 = true := firstBool train50
private theorem itemOk51 : (leftPass book paymentL 10 flagL) item51 = true := firstBool (sndBool train50)
private theorem itemOk52 : (leftPass book paymentL 10 flagL) item52 = true := firstBool (sndBool (sndBool train50))
private theorem itemOk53 : (leftPass book paymentL 10 flagL) item53 = true := firstBool (sndBool (sndBool (sndBool train50)))
private theorem itemOk54 : (leftPass book paymentL 10 flagL) item54 = true := firstBool (sndBool (sndBool (sndBool (sndBool train50))))
private theorem itemOk55 : (leftPass book paymentL 10 flagL) item55 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))
private theorem itemOk56 : (leftPass book paymentL 10 flagL) item56 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))
private theorem itemOk57 : (leftPass book paymentL 10 flagL) item57 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))
private theorem itemOk58 : (leftPass book paymentL 10 flagL) item58 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))))
private theorem itemOk59 : (leftPass book paymentL 10 flagL) item59 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))))
private theorem train60 : ((leftPass book paymentL 10 flagL) item60 && ((leftPass book paymentL 10 flagL) item61 && ((leftPass book paymentL 10 flagL) item62 && ((leftPass book paymentL 10 flagL) item63 && ((leftPass book paymentL 10 flagL) item64 && ((leftPass book paymentL 10 flagL) item65 && ((leftPass book paymentL 10 flagL) item66 && ((leftPass book paymentL 10 flagL) item67 && ((leftPass book paymentL 10 flagL) item68 && ((leftPass book paymentL 10 flagL) item69)))))))))) = true := by decide +kernel
private theorem itemOk60 : (leftPass book paymentL 10 flagL) item60 = true := firstBool train60
private theorem itemOk61 : (leftPass book paymentL 10 flagL) item61 = true := firstBool (sndBool train60)
private theorem itemOk62 : (leftPass book paymentL 10 flagL) item62 = true := firstBool (sndBool (sndBool train60))
private theorem itemOk63 : (leftPass book paymentL 10 flagL) item63 = true := firstBool (sndBool (sndBool (sndBool train60)))
private theorem itemOk64 : (leftPass book paymentL 10 flagL) item64 = true := firstBool (sndBool (sndBool (sndBool (sndBool train60))))
private theorem itemOk65 : (leftPass book paymentL 10 flagL) item65 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))
private theorem itemOk66 : (leftPass book paymentL 10 flagL) item66 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))
private theorem itemOk67 : (leftPass book paymentL 10 flagL) item67 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))
private theorem itemOk68 : (leftPass book paymentL 10 flagL) item68 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))))
private theorem itemOk69 : (leftPass book paymentL 10 flagL) item69 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))))
private theorem train70 : ((leftPass book paymentL 10 flagL) item70 && ((leftPass book paymentL 10 flagL) item71 && ((leftPass book paymentL 10 flagL) item72 && ((leftPass book paymentL 10 flagL) item73 && ((leftPass book paymentL 10 flagL) item74 && ((leftPass book paymentL 10 flagL) item75 && ((leftPass book paymentL 10 flagL) item76 && ((leftPass book paymentL 10 flagL) item77 && ((leftPass book paymentL 10 flagL) item78 && ((leftPass book paymentL 10 flagL) item79)))))))))) = true := by decide +kernel
private theorem itemOk70 : (leftPass book paymentL 10 flagL) item70 = true := firstBool train70
private theorem itemOk71 : (leftPass book paymentL 10 flagL) item71 = true := firstBool (sndBool train70)
private theorem itemOk72 : (leftPass book paymentL 10 flagL) item72 = true := firstBool (sndBool (sndBool train70))
private theorem itemOk73 : (leftPass book paymentL 10 flagL) item73 = true := firstBool (sndBool (sndBool (sndBool train70)))
private theorem itemOk74 : (leftPass book paymentL 10 flagL) item74 = true := firstBool (sndBool (sndBool (sndBool (sndBool train70))))
private theorem itemOk75 : (leftPass book paymentL 10 flagL) item75 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))
private theorem itemOk76 : (leftPass book paymentL 10 flagL) item76 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))
private theorem itemOk77 : (leftPass book paymentL 10 flagL) item77 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))
private theorem itemOk78 : (leftPass book paymentL 10 flagL) item78 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))))
private theorem itemOk79 : (leftPass book paymentL 10 flagL) item79 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))))
private theorem train80 : ((leftPass book paymentL 10 flagL) item80 && ((leftPass book paymentL 10 flagL) item81 && ((leftPass book paymentL 10 flagL) item82 && ((leftPass book paymentL 10 flagL) item83 && ((leftPass book paymentL 10 flagL) item84 && ((leftPass book paymentL 10 flagL) item85 && ((leftPass book paymentL 10 flagL) item86 && ((leftPass book paymentL 10 flagL) item87 && ((leftPass book paymentL 10 flagL) item88 && ((leftPass book paymentL 10 flagL) item89)))))))))) = true := by decide +kernel
private theorem itemOk80 : (leftPass book paymentL 10 flagL) item80 = true := firstBool train80
private theorem itemOk81 : (leftPass book paymentL 10 flagL) item81 = true := firstBool (sndBool train80)
private theorem itemOk82 : (leftPass book paymentL 10 flagL) item82 = true := firstBool (sndBool (sndBool train80))
private theorem itemOk83 : (leftPass book paymentL 10 flagL) item83 = true := firstBool (sndBool (sndBool (sndBool train80)))
private theorem itemOk84 : (leftPass book paymentL 10 flagL) item84 = true := firstBool (sndBool (sndBool (sndBool (sndBool train80))))
private theorem itemOk85 : (leftPass book paymentL 10 flagL) item85 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))
private theorem itemOk86 : (leftPass book paymentL 10 flagL) item86 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))
private theorem itemOk87 : (leftPass book paymentL 10 flagL) item87 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))
private theorem itemOk88 : (leftPass book paymentL 10 flagL) item88 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))))
private theorem itemOk89 : (leftPass book paymentL 10 flagL) item89 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))))
private theorem train90 : ((leftPass book paymentL 10 flagL) item90 && ((leftPass book paymentL 10 flagL) item91 && ((leftPass book paymentL 10 flagL) item92 && ((leftPass book paymentL 10 flagL) item93 && ((leftPass book paymentL 10 flagL) item94 && ((leftPass book paymentL 10 flagL) item95 && ((leftPass book paymentL 10 flagL) item96 && ((leftPass book paymentL 10 flagL) item97 && ((leftPass book paymentL 10 flagL) item98 && ((leftPass book paymentL 10 flagL) item99)))))))))) = true := by decide +kernel
private theorem itemOk90 : (leftPass book paymentL 10 flagL) item90 = true := firstBool train90
private theorem itemOk91 : (leftPass book paymentL 10 flagL) item91 = true := firstBool (sndBool train90)
private theorem itemOk92 : (leftPass book paymentL 10 flagL) item92 = true := firstBool (sndBool (sndBool train90))
private theorem itemOk93 : (leftPass book paymentL 10 flagL) item93 = true := firstBool (sndBool (sndBool (sndBool train90)))
private theorem itemOk94 : (leftPass book paymentL 10 flagL) item94 = true := firstBool (sndBool (sndBool (sndBool (sndBool train90))))
private theorem itemOk95 : (leftPass book paymentL 10 flagL) item95 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))
private theorem itemOk96 : (leftPass book paymentL 10 flagL) item96 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90))))))
private theorem itemOk97 : (leftPass book paymentL 10 flagL) item97 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))))
private theorem itemOk98 : (leftPass book paymentL 10 flagL) item98 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90))))))))
private theorem itemOk99 : (leftPass book paymentL 10 flagL) item99 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))))))
private theorem train100 : ((leftPass book paymentL 10 flagL) item100 && ((leftPass book paymentL 10 flagL) item101)) = true := by decide +kernel
private theorem itemOk100 : (leftPass book paymentL 10 flagL) item100 = true := firstBool train100
private theorem itemOk101 : (leftPass book paymentL 10 flagL) item101 = true := (sndBool train100)
theorem okbranch154 : LeftTag (leftPass book paymentL 10 flagL) branch154 := (tagTree (k:=6) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item96 6007 p5 itemOk96) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item97 7854 p14 itemOk97) (@leafOk (leftPass book paymentL 10 flagL) item92 7239 p17 itemOk92))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item90 6315 p23 itemOk90) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item81 4775 p26 itemOk81) (@leafOk (leftPass book paymentL 10 flagL) item88 7855 p33 itemOk88)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item75 8481 p100 itemOk75) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item61 7239 p106 itemOk61) (@leafOk (leftPass book paymentL 10 flagL) item58 9088 p116 itemOk58))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item71 9091 p143 itemOk71) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item69 6007 p5 itemOk69) (@leafOk (leftPass book paymentL 10 flagL) item80 6010 p153 itemOk80)))))
theorem okbranch280 : LeftTag (leftPass book paymentL 10 flagL) branch280 := (tagTree (k:=10) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item63 9084 p168 itemOk63) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item70 6922 p193 itemOk70) (@leafOk (leftPass book paymentL 10 flagL) item76 6623 p212 itemOk76))) (tagTree (k:=5) (@leafOk (leftPass book paymentL 10 flagL) item74 6934 p236 itemOk74) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item59 5853 p242 itemOk59) (@leafOk (leftPass book paymentL 10 flagL) item53 7239 p17 itemOk53)))) (tagTree (k:=6131) (tagTree (k:=4903) (@leafOk (leftPass book paymentL 10 flagL) item46 6011 p255 itemOk46) (tagTree (k:=639) (@leafOk (leftPass book paymentL 10 flagL) item82 1695 p15 itemOk82) (@leafOk (leftPass book paymentL 10 flagL) item57 2311 p258 itemOk57))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 10 flagL) item95 1079 p24 itemOk95) (tagTree (k:=9) (@leafOk (leftPass book paymentL 10 flagL) item89 1079 p259 itemOk89) (@leafOk (leftPass book paymentL 10 flagL) item79 2312 p278 itemOk79)))))
theorem okbranch281 : LeftTag (leftPass book paymentL 10 flagL) branch281 := (tagTree (k:=19) okbranch154 okbranch280)
theorem okbranch325 : LeftTag (leftPass book paymentL 10 flagL) branch325 := (tagTree (k:=1206) (tagTree (k:=591) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item25 4161 p287 itemOk25) (tagTree (k:=132) (@leafOk (leftPass book paymentL 10 flagL) item24 4163 p314 itemOk24) (@leafOk (leftPass book paymentL 10 flagL) item73 925 p8 itemOk73))) (tagTree (k:=613) (@leafOk (leftPass book paymentL 10 flagL) item84 463 p7 itemOk84) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item98 463 p7 itemOk98) (@leafOk (leftPass book paymentL 10 flagL) item93 463 p7 itemOk93)))) (tagTree (k:=25) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item2 1079 p316 itemOk2) (tagTree (k:=4) (@leafOk (leftPass book paymentL 10 flagL) item83 463 p7 itemOk83) (@leafOk (leftPass book paymentL 10 flagL) item72 1847 p320 itemOk72))) (tagTree (k:=131) (@leafOk (leftPass book paymentL 10 flagL) item45 1080 p321 itemOk45) (tagTree (k:=458) (@leafOk (leftPass book paymentL 10 flagL) item86 155 p0 itemOk86) (@leafOk (leftPass book paymentL 10 flagL) item100 463 p7 itemOk100)))))
theorem okbranch338 : LeftTag (leftPass book paymentL 10 flagL) branch338 := (tagTree (k:=618) (tagTree (k:=154) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item101 463 p28 itemOk101) (tagTree (k:=24) (@leafOk (leftPass book paymentL 10 flagL) item87 463 p7 itemOk87) (@leafOk (leftPass book paymentL 10 flagL) item55 1062 p322 itemOk55))) (tagTree (k:=155) (@leafOk (leftPass book paymentL 10 flagL) item99 925 p323 itemOk99) (tagTree (k:=308) (@leafOk (leftPass book paymentL 10 flagL) item91 1 1 itemOk91) (@leafOk (leftPass book paymentL 10 flagL) item94 1079 p24 itemOk94)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item0 463 p7 itemOk0) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item78 463 p7 itemOk78) (@leafOk (leftPass book paymentL 10 flagL) item62 309 p18 itemOk62))) (tagTree (k:=21) (@leafOk (leftPass book paymentL 10 flagL) item61 1086 p333 itemOk61) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item51 309 p18 itemOk51) (@leafOk (leftPass book paymentL 10 flagL) item23 1695 p15 itemOk23)))))
theorem okbranch339 : LeftTag (leftPass book paymentL 10 flagL) branch339 := (tagTree (k:=1821) okbranch325 okbranch338)
theorem okbranch340 : LeftTag (leftPass book paymentL 10 flagL) branch340 := (tagTree (k:=6189) okbranch281 okbranch339)
theorem okbranch413 : LeftTag (leftPass book paymentL 10 flagL) branch413 := (tagTree (k:=464) (tagTree (k:=460) (tagTree (k:=23) (@leafOk (leftPass book paymentL 10 flagL) item68 309 p18 itemOk68) (tagTree (k:=135) (@leafOk (leftPass book paymentL 10 flagL) item52 2138 p341 itemOk52) (@leafOk (leftPass book paymentL 10 flagL) item56 1386 p354 itemOk56))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item1 1079 p24 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item77 1695 p15 itemOk77) (@leafOk (leftPass book paymentL 10 flagL) item6 463 p7 itemOk6)))) (tagTree (k:=28) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item60 463 p7 itemOk60) (tagTree (k:=20) (@leafOk (leftPass book paymentL 10 flagL) item54 1088 p376 itemOk54) (@leafOk (leftPass book paymentL 10 flagL) item44 1693 p393 itemOk44))) (tagTree (k:=124) (@leafOk (leftPass book paymentL 10 flagL) item22 1080 p395 itemOk22) (tagTree (k:=160) (@leafOk (leftPass book paymentL 10 flagL) item67 155 p0 itemOk67) (@leafOk (leftPass book paymentL 10 flagL) item47 786 p405 itemOk47)))))
theorem okbranch428 : LeftTag (leftPass book paymentL 10 flagL) branch428 := (tagTree (k:=771) (tagTree (k:=156) (tagTree (k:=154) (@leafOk (leftPass book paymentL 10 flagL) item73 1 1 itemOk73) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item65 463 p238 itemOk65) (@leafOk (leftPass book paymentL 10 flagL) item5 463 p7 itemOk5))) (tagTree (k:=152) (@leafOk (leftPass book paymentL 10 flagL) item10 463 p7 itemOk10) (tagTree (k:=462) (@leafOk (leftPass book paymentL 10 flagL) item66 617 p406 itemOk66) (@leafOk (leftPass book paymentL 10 flagL) item64 1079 p259 itemOk64)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item3 1695 p408 itemOk3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item9 463 p28 itemOk9) (@leafOk (leftPass book paymentL 10 flagL) item18 1 1 itemOk18))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 10 flagL) item43 1079 p410 itemOk43) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item42 1083 p415 itemOk42) (@leafOk (leftPass book paymentL 10 flagL) item51 466 p419 itemOk51)))))
theorem okbranch429 : LeftTag (leftPass book paymentL 10 flagL) branch429 := (tagTree (k:=924) okbranch413 okbranch428)
theorem okbranch570 : LeftTag (leftPass book paymentL 10 flagL) branch570 := (tagTree (k:=439) (tagTree (k:=131) (tagTree (k:=129) (@leafOk (leftPass book paymentL 10 flagL) item21 5398 p547 itemOk21) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item4 1387 p549 itemOk4) (@leafOk (leftPass book paymentL 10 flagL) item8 155 p0 itemOk8))) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item15 1 1 itemOk15) (tagTree (k:=148) (@leafOk (leftPass book paymentL 10 flagL) item50 155 p0 itemOk50) (@leafOk (leftPass book paymentL 10 flagL) item14 1 1 itemOk14)))) (tagTree (k:=156) (tagTree (k:=153) (@leafOk (leftPass book paymentL 10 flagL) item19 617 p315 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item7 1695 p15 itemOk7) (@leafOk (leftPass book paymentL 10 flagL) item20 2927 p4 itemOk20))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item26 3543 p553 itemOk26) (tagTree (k:=4) (@leafOk (leftPass book paymentL 10 flagL) item37 1080 p558 itemOk37) (@leafOk (leftPass book paymentL 10 flagL) item39 463 p559 itemOk39)))))
theorem okbranch611 : LeftTag (leftPass book paymentL 10 flagL) branch611 := (tagTree (k:=613) (tagTree (k:=606) (tagTree (k:=298) (@leafOk (leftPass book paymentL 10 flagL) item38 465 p561 itemOk38) (tagTree (k:=157) (@leafOk (leftPass book paymentL 10 flagL) item17 1 1 itemOk17) (@leafOk (leftPass book paymentL 10 flagL) item36 1 1 itemOk36))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 10 flagL) item16 1695 p563 itemOk16) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item32 3543 p16 itemOk32) (@leafOk (leftPass book paymentL 10 flagL) item35 4160 p568 itemOk35)))) (tagTree (k:=147) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item34 4159 p570 itemOk34) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item28 4159 p574 itemOk28) (@leafOk (leftPass book paymentL 10 flagL) item31 3547 p595 itemOk31))) (tagTree (k:=154) (tagTree (k:=4) (@leafOk (leftPass book paymentL 10 flagL) item15 1233 p596 itemOk15) (@leafOk (leftPass book paymentL 10 flagL) item33 4005 p599 itemOk33)) (tagTree (k:=317) (@leafOk (leftPass book paymentL 10 flagL) item13 1 1 itemOk13) (@leafOk (leftPass book paymentL 10 flagL) item27 3543 p16 itemOk27)))))
theorem okbranch612 : LeftTag (leftPass book paymentL 10 flagL) branch612 := (tagTree (k:=603) okbranch570 okbranch611)
theorem okbranch613 : LeftTag (leftPass book paymentL 10 flagL) branch613 := (tagTree (k:=1720) okbranch429 okbranch612)
theorem okbranch614 : LeftTag (leftPass book paymentL 10 flagL) branch614 := (tagTree (k:=8784) okbranch340 okbranch613)
theorem okbranch661 : LeftTag (leftPass book paymentL 10 flagL) branch661 := (tagTree (k:=9541) (tagTree (k:=3379) (tagTree (k:=2782) (@leafOk (leftPass book paymentL 10 flagL) item11 617 p406 itemOk11) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item30 463 p7 itemOk30) (@leafOk (leftPass book paymentL 10 flagL) item29 465 p309 itemOk29))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item96 6007 p5 itemOk96) (tagTree (k:=6159) (@leafOk (leftPass book paymentL 10 flagL) item97 7854 p14 itemOk97) (@leafOk (leftPass book paymentL 10 flagL) item95 1079 p24 itemOk95)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item92 1079 p24 itemOk92) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item91 463 p7 itemOk91) (@leafOk (leftPass book paymentL 10 flagL) item82 463 p7 itemOk82))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item88 1233 p117 itemOk88) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item75 2320 p623 itemOk75) (@leafOk (leftPass book paymentL 10 flagL) item61 3551 p645 itemOk61)))))
theorem okbranch760 : LeftTag (leftPass book paymentL 10 flagL) branch760 := (tagTree (k:=13) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item73 2319 p651 itemOk73) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item58 2928 p655 itemOk58) (@leafOk (leftPass book paymentL 10 flagL) item71 2924 p676 itemOk71))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item70 1093 p689 itemOk70) (tagTree (k:=7) (@leafOk (leftPass book paymentL 10 flagL) item79 2312 p697 itemOk79) (@leafOk (leftPass book paymentL 10 flagL) item63 763 p700 itemOk63)))) (tagTree (k:=8) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item74 1079 p707 itemOk74) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item57 1387 p709 itemOk57) (@leafOk (leftPass book paymentL 10 flagL) item53 1079 p711 itemOk53))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item25 4161 p721 itemOk25) (tagTree (k:=589) (@leafOk (leftPass book paymentL 10 flagL) item24 4163 p743 itemOk24) (@leafOk (leftPass book paymentL 10 flagL) item89 463 p7 itemOk89)))))
theorem okbranch761 : LeftTag (leftPass book paymentL 10 flagL) branch761 := (tagTree (k:=9547) okbranch661 okbranch760)
theorem okbranch775 : LeftTag (leftPass book paymentL 10 flagL) branch775 := (tagTree (k:=615) (tagTree (k:=178) (tagTree (k:=4) (@leafOk (leftPass book paymentL 10 flagL) item84 463 p7 itemOk84) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item72 2617 p751 itemOk72) (@leafOk (leftPass book paymentL 10 flagL) item55 2313 p755 itemOk55))) (tagTree (k:=435) (@leafOk (leftPass book paymentL 10 flagL) item45 925 p756 itemOk45) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item98 463 p7 itemOk98) (@leafOk (leftPass book paymentL 10 flagL) item93 463 p7 itemOk93)))) (tagTree (k:=614) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item2 1079 p24 itemOk2) (tagTree (k:=155) (@leafOk (leftPass book paymentL 10 flagL) item83 463 p7 itemOk83) (@leafOk (leftPass book paymentL 10 flagL) item85 309 p1 itemOk85))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item100 463 p7 itemOk100) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item101 463 p28 itemOk101) (@leafOk (leftPass book paymentL 10 flagL) item87 463 p7 itemOk87)))))
theorem okbranch793 : LeftTag (leftPass book paymentL 10 flagL) branch793 := (tagTree (k:=638) (tagTree (k:=612) (tagTree (k:=149) (@leafOk (leftPass book paymentL 10 flagL) item68 1078 p757 itemOk68) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item99 925 p323 itemOk99) (@leafOk (leftPass book paymentL 10 flagL) item63 931 p760 itemOk63))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item94 1079 p24 itemOk94) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item0 463 p7 itemOk0) (@leafOk (leftPass book paymentL 10 flagL) item78 463 p7 itemOk78)))) (tagTree (k:=591) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item49 463 p7 itemOk49) (tagTree (k:=128) (@leafOk (leftPass book paymentL 10 flagL) item23 1695 p15 itemOk23) (@leafOk (leftPass book paymentL 10 flagL) item56 1541 p773 itemOk56))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item1 1079 p24 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item77 1695 p15 itemOk77) (@leafOk (leftPass book paymentL 10 flagL) item6 463 p7 itemOk6)))))
theorem okbranch794 : LeftTag (leftPass book paymentL 10 flagL) branch794 := (tagTree (k:=1235) okbranch775 okbranch793)
theorem okbranch795 : LeftTag (leftPass book paymentL 10 flagL) branch795 := (tagTree (k:=10159) okbranch761 okbranch794)
theorem okbranch932 : LeftTag (leftPass book paymentL 10 flagL) branch932 := (tagTree (k:=312) (tagTree (k:=158) (tagTree (k:=3) (@leafOk (leftPass book paymentL 10 flagL) item60 463 p7 itemOk60) (tagTree (k:=25) (@leafOk (leftPass book paymentL 10 flagL) item54 1087 p787 itemOk54) (@leafOk (leftPass book paymentL 10 flagL) item22 1080 p790 itemOk22))) (tagTree (k:=18) (@leafOk (leftPass book paymentL 10 flagL) item52 1539 p795 itemOk52) (tagTree (k:=130) (@leafOk (leftPass book paymentL 10 flagL) item44 1539 p807 itemOk44) (@leafOk (leftPass book paymentL 10 flagL) item67 1 1 itemOk67)))) (tagTree (k:=303) (tagTree (k:=148) (@leafOk (leftPass book paymentL 10 flagL) item47 786 p810 itemOk47) (tagTree (k:=154) (@leafOk (leftPass book paymentL 10 flagL) item73 1 1 itemOk73) (@leafOk (leftPass book paymentL 10 flagL) item65 463 p7 itemOk65))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item5 463 p7 itemOk5) (tagTree (k:=183) (@leafOk (leftPass book paymentL 10 flagL) item10 463 p7 itemOk10) (@leafOk (leftPass book paymentL 10 flagL) item21 5855 p909 itemOk21)))))
theorem okbranch944 : LeftTag (leftPass book paymentL 10 flagL) branch944 := (tagTree (k:=10) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item64 1079 p259 itemOk64) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item3 1695 p408 itemOk3) (@leafOk (leftPass book paymentL 10 flagL) item9 463 p28 itemOk9))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item18 1 1 itemOk18) (tagTree (k:=3) (@leafOk (leftPass book paymentL 10 flagL) item43 1079 p410 itemOk43) (@leafOk (leftPass book paymentL 10 flagL) item42 1083 p916 itemOk42)))) (tagTree (k:=146) (tagTree (k:=144) (@leafOk (leftPass book paymentL 10 flagL) item51 467 p920 itemOk51) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item66 1 1 itemOk66) (@leafOk (leftPass book paymentL 10 flagL) item4 1387 p549 itemOk4))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item8 155 p0 itemOk8) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item15 1 1 itemOk15) (@leafOk (leftPass book paymentL 10 flagL) item48 6 p373 itemOk48)))))
theorem okbranch945 : LeftTag (leftPass book paymentL 10 flagL) branch945 := (tagTree (k:=1230) okbranch932 okbranch944)
theorem okbranch955 : LeftTag (leftPass book paymentL 10 flagL) branch955 := (tagTree (k:=310) (tagTree (k:=307) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item14 1 1 itemOk14) (tagTree (k:=148) (@leafOk (leftPass book paymentL 10 flagL) item50 1 1 itemOk50) (@leafOk (leftPass book paymentL 10 flagL) item19 617 p571 itemOk19))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item7 1695 p15 itemOk7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item16 2311 p923 itemOk16) (@leafOk (leftPass book paymentL 10 flagL) item20 2927 p4 itemOk20)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item41 1 1 itemOk41) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item36 463 p28 itemOk36) (@leafOk (leftPass book paymentL 10 flagL) item40 6 p832 itemOk40))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item37 1078 p926 itemOk37) (tagTree (k:=3) (@leafOk (leftPass book paymentL 10 flagL) item39 463 p929 itemOk39) (@leafOk (leftPass book paymentL 10 flagL) item38 465 p309 itemOk38)))))
theorem okbranch966 : LeftTag (leftPass book paymentL 10 flagL) branch966 := (tagTree (k:=462) (tagTree (k:=313) (tagTree (k:=310) (@leafOk (leftPass book paymentL 10 flagL) item17 1 1 itemOk17) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item26 2927 p4 itemOk26) (@leafOk (leftPass book paymentL 10 flagL) item32 3543 p16 itemOk32))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item35 4160 p568 itemOk35) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item34 4159 p570 itemOk34) (@leafOk (leftPass book paymentL 10 flagL) item31 3548 p936 itemOk31)))) (tagTree (k:=162) (tagTree (k:=4) (@leafOk (leftPass book paymentL 10 flagL) item15 1233 p596 itemOk15) (tagTree (k:=150) (@leafOk (leftPass book paymentL 10 flagL) item33 4005 p599 itemOk33) (@leafOk (leftPass book paymentL 10 flagL) item12 1 1 itemOk12))) (tagTree (k:=608) (tagTree (k:=309) (@leafOk (leftPass book paymentL 10 flagL) item28 3851 p939 itemOk28) (@leafOk (leftPass book paymentL 10 flagL) item27 3543 p16 itemOk27)) (tagTree (k:=2782) (@leafOk (leftPass book paymentL 10 flagL) item11 617 p406 itemOk11) (@leafOk (leftPass book paymentL 10 flagL) item30 463 p7 itemOk30)))))
theorem okbranch967 : LeftTag (leftPass book paymentL 10 flagL) branch967 := (tagTree (k:=616) okbranch955 okbranch966)
theorem okbranch968 : LeftTag (leftPass book paymentL 10 flagL) branch968 := (tagTree (k:=1541) okbranch945 okbranch967)
theorem okbranch969 : LeftTag (leftPass book paymentL 10 flagL) branch969 := (tagTree (k:=12627) okbranch795 okbranch968)
theorem okbranch970 : LeftTag (leftPass book paymentL 10 flagL) branch970 := (tagTree (k:=12637) okbranch614 okbranch969)
theorem okbranch971 : LeftTag (leftPass book paymentL 10 flagL) branch971 := (tagTree (k:=6760) (tagTree (k:=6756) (tagTree (k:=596) (@leafOk (leftPass book paymentL 10 flagL) item29 465 p309 itemOk29) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item96 6007 p5 itemOk96) (@leafOk (leftPass book paymentL 10 flagL) item97 7854 p14 itemOk97))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item95 1079 p24 itemOk95) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item92 1079 p24 itemOk92) (@leafOk (leftPass book paymentL 10 flagL) item91 463 p7 itemOk91)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item82 463 p7 itemOk82) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item88 1233 p117 itemOk88) (@leafOk (leftPass book paymentL 10 flagL) item75 2320 p623 itemOk75))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item61 3551 p645 itemOk61) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item73 2319 p651 itemOk73) (@leafOk (leftPass book paymentL 10 flagL) item58 2928 p655 itemOk58)))))
theorem okbranch1020 : LeftTag (leftPass book paymentL 10 flagL) branch1020 := (tagTree (k:=18) (tagTree (k:=9) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item71 2924 p950 itemOk71) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item70 1093 p962 itemOk70) (@leafOk (leftPass book paymentL 10 flagL) item79 2312 p697 itemOk79))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item63 763 p964 itemOk63) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item74 1079 p707 itemOk74) (@leafOk (leftPass book paymentL 10 flagL) item57 1695 p966 itemOk57)))) (tagTree (k:=591) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item53 1079 p24 itemOk53) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item25 4161 p974 itemOk25) (@leafOk (leftPass book paymentL 10 flagL) item24 4163 p987 itemOk24))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item89 463 p7 itemOk89) (tagTree (k:=4) (@leafOk (leftPass book paymentL 10 flagL) item84 463 p7 itemOk84) (@leafOk (leftPass book paymentL 10 flagL) item72 2617 p751 itemOk72)))))
theorem okbranch1021 : LeftTag (leftPass book paymentL 10 flagL) branch1021 := (tagTree (k:=6766) okbranch971 okbranch1020)
theorem okbranch1029 : LeftTag (leftPass book paymentL 10 flagL) branch1029 := (tagTree (k:=766) (tagTree (k:=610) (tagTree (k:=608) (@leafOk (leftPass book paymentL 10 flagL) item55 2313 p992 itemOk55) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item98 463 p7 itemOk98) (@leafOk (leftPass book paymentL 10 flagL) item93 463 p7 itemOk93))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item2 1079 p24 itemOk2) (tagTree (k:=24) (@leafOk (leftPass book paymentL 10 flagL) item83 463 p7 itemOk83) (@leafOk (leftPass book paymentL 10 flagL) item45 772 p994 itemOk45)))) (tagTree (k:=461) (tagTree (k:=458) (@leafOk (leftPass book paymentL 10 flagL) item85 309 p1 itemOk85) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item100 463 p7 itemOk100) (@leafOk (leftPass book paymentL 10 flagL) item101 463 p28 itemOk101))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 10 flagL) item87 463 p7 itemOk87) (tagTree (k:=149) (@leafOk (leftPass book paymentL 10 flagL) item68 1078 p757 itemOk68) (@leafOk (leftPass book paymentL 10 flagL) item99 925 p323 itemOk99)))))
theorem okbranch1048 : LeftTag (leftPass book paymentL 10 flagL) branch1048 := (tagTree (k:=617) (tagTree (k:=459) (tagTree (k:=457) (@leafOk (leftPass book paymentL 10 flagL) item63 931 p760 itemOk63) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item94 1079 p24 itemOk94) (@leafOk (leftPass book paymentL 10 flagL) item0 463 p7 itemOk0))) (tagTree (k:=24) (@leafOk (leftPass book paymentL 10 flagL) item78 463 p7 itemOk78) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item49 463 p7 itemOk49) (@leafOk (leftPass book paymentL 10 flagL) item23 1695 p15 itemOk23)))) (tagTree (k:=460) (tagTree (k:=457) (@leafOk (leftPass book paymentL 10 flagL) item56 1541 p1005 itemOk56) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item1 1079 p24 itemOk1) (@leafOk (leftPass book paymentL 10 flagL) item77 1695 p15 itemOk77))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item6 463 p7 itemOk6) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item60 463 p7 itemOk60) (@leafOk (leftPass book paymentL 10 flagL) item54 1089 p1012 itemOk54)))))
theorem okbranch1049 : LeftTag (leftPass book paymentL 10 flagL) branch1049 := (tagTree (k:=1385) okbranch1029 okbranch1048)
theorem okbranch1050 : LeftTag (leftPass book paymentL 10 flagL) branch1050 := (tagTree (k:=7381) okbranch1021 okbranch1049)
theorem okbranch1144 : LeftTag (leftPass book paymentL 10 flagL) branch1144 := (tagTree (k:=592) (tagTree (k:=284) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item44 1693 p1024 itemOk44) (tagTree (k:=130) (@leafOk (leftPass book paymentL 10 flagL) item22 1080 p790 itemOk22) (@leafOk (leftPass book paymentL 10 flagL) item52 1539 p1028 itemOk52))) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item67 1 1 itemOk67) (tagTree (k:=148) (@leafOk (leftPass book paymentL 10 flagL) item47 786 p810 itemOk47) (@leafOk (leftPass book paymentL 10 flagL) item73 1 1 itemOk73)))) (tagTree (k:=185) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item65 463 p7 itemOk65) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item5 463 p7 itemOk5) (@leafOk (leftPass book paymentL 10 flagL) item10 463 p7 itemOk10))) (tagTree (k:=431) (@leafOk (leftPass book paymentL 10 flagL) item21 5855 p1105 itemOk21) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item64 1079 p259 itemOk64) (@leafOk (leftPass book paymentL 10 flagL) item3 1695 p408 itemOk3)))))
theorem okbranch1152 : LeftTag (leftPass book paymentL 10 flagL) branch1152 := (tagTree (k:=153) (tagTree (k:=6) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item9 463 p28 itemOk9) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item18 1 1 itemOk18) (@leafOk (leftPass book paymentL 10 flagL) item43 1079 p410 itemOk43))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item42 1083 p1108 itemOk42) (tagTree (k:=144) (@leafOk (leftPass book paymentL 10 flagL) item51 466 p1112 itemOk51) (@leafOk (leftPass book paymentL 10 flagL) item66 1 1 itemOk66)))) (tagTree (k:=8) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item4 1387 p549 itemOk4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item8 155 p0 itemOk8) (@leafOk (leftPass book paymentL 10 flagL) item15 1 1 itemOk15))) (tagTree (k:=148) (@leafOk (leftPass book paymentL 10 flagL) item48 6 p373 itemOk48) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item14 1 1 itemOk14) (@leafOk (leftPass book paymentL 10 flagL) item50 1 1 itemOk50)))))
theorem okbranch1153 : LeftTag (leftPass book paymentL 10 flagL) branch1153 := (tagTree (k:=1210) okbranch1144 okbranch1152)
theorem okbranch1154 : LeftTag (leftPass book paymentL 10 flagL) branch1154 := (tagTree (k:=161) (tagTree (k:=156) (tagTree (k:=153) (@leafOk (leftPass book paymentL 10 flagL) item19 617 p315 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item7 1695 p15 itemOk7) (@leafOk (leftPass book paymentL 10 flagL) item20 2927 p4 itemOk20))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item41 1 1 itemOk41) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item36 463 p28 itemOk36) (@leafOk (leftPass book paymentL 10 flagL) item37 1078 p926 itemOk37)))) (tagTree (k:=301) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item39 463 p929 itemOk39) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item40 2 p64 itemOk40) (@leafOk (leftPass book paymentL 10 flagL) item38 465 p309 itemOk38))) (tagTree (k:=308) (@leafOk (leftPass book paymentL 10 flagL) item17 1 1 itemOk17) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item16 1695 p563 itemOk16) (@leafOk (leftPass book paymentL 10 flagL) item26 2927 p4 itemOk26)))))
theorem okbranch1155 : LeftTag (leftPass book paymentL 10 flagL) branch1155 := (tagTree (k:=305) (tagTree (k:=5) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item32 3543 p16 itemOk32) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item35 4160 p568 itemOk35) (@leafOk (leftPass book paymentL 10 flagL) item34 4159 p570 itemOk34))) (tagTree (k:=146) (@leafOk (leftPass book paymentL 10 flagL) item31 3548 p936 itemOk31) (tagTree (k:=4) (@leafOk (leftPass book paymentL 10 flagL) item15 1233 p596 itemOk15) (@leafOk (leftPass book paymentL 10 flagL) item33 4005 p599 itemOk33)))) (tagTree (k:=616) (tagTree (k:=8) (@leafOk (leftPass book paymentL 10 flagL) item12 1 1 itemOk12) (tagTree (k:=309) (@leafOk (leftPass book paymentL 10 flagL) item28 3851 p939 itemOk28) (@leafOk (leftPass book paymentL 10 flagL) item27 3543 p16 itemOk27))) (tagTree (k:=2783) (tagTree (k:=2782) (@leafOk (leftPass book paymentL 10 flagL) item11 617 p406 itemOk11) (@leafOk (leftPass book paymentL 10 flagL) item30 463 p7 itemOk30)) (tagTree (k:=596) (@leafOk (leftPass book paymentL 10 flagL) item29 465 p309 itemOk29) (@leafOk (leftPass book paymentL 10 flagL) item96 6007 p5 itemOk96)))))
theorem okbranch1156 : LeftTag (leftPass book paymentL 10 flagL) branch1156 := (tagTree (k:=773) okbranch1154 okbranch1155)
theorem okbranch1157 : LeftTag (leftPass book paymentL 10 flagL) branch1157 := (tagTree (k:=1673) okbranch1153 okbranch1156)
theorem okbranch1158 : LeftTag (leftPass book paymentL 10 flagL) branch1158 := (tagTree (k:=9866) okbranch1050 okbranch1157)
theorem okbranch1201 : LeftTag (leftPass book paymentL 10 flagL) branch1201 := (tagTree (k:=5550) (tagTree (k:=5547) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item97 7854 p14 itemOk97) (tagTree (k:=5545) (@leafOk (leftPass book paymentL 10 flagL) item92 7239 p17 itemOk92) (@leafOk (leftPass book paymentL 10 flagL) item90 771 p708 itemOk90))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item82 1079 p24 itemOk82) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item88 2311 p1113 itemOk88) (@leafOk (leftPass book paymentL 10 flagL) item75 2937 p1144 itemOk75)))) (tagTree (k:=4) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item61 1695 p104 itemOk61) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item58 3544 p1148 itemOk58) (@leafOk (leftPass book paymentL 10 flagL) item71 3547 p1152 itemOk71))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item69 463 p7 itemOk69) (tagTree (k:=7) (@leafOk (leftPass book paymentL 10 flagL) item80 466 p261 itemOk80) (@leafOk (leftPass book paymentL 10 flagL) item63 3540 p1154 itemOk63)))))
theorem okbranch1233 : LeftTag (leftPass book paymentL 10 flagL) branch1233 := (tagTree (k:=596) (tagTree (k:=7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item70 1378 p1162 itemOk70) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item76 1079 p1163 itemOk76) (@leafOk (leftPass book paymentL 10 flagL) item74 1390 p1169 itemOk74))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item59 463 p7 itemOk59) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item53 1695 p15 itemOk53) (@leafOk (leftPass book paymentL 10 flagL) item46 467 p1171 itemOk46)))) (tagTree (k:=27) (tagTree (k:=3) (@leafOk (leftPass book paymentL 10 flagL) item95 1079 p24 itemOk95) (tagTree (k:=9) (@leafOk (leftPass book paymentL 10 flagL) item89 1079 p259 itemOk89) (@leafOk (leftPass book paymentL 10 flagL) item79 2312 p278 itemOk79))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item57 1695 p15 itemOk57) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item25 4161 p1178 itemOk25) (@leafOk (leftPass book paymentL 10 flagL) item24 4163 p1185 itemOk24)))))
theorem okbranch1234 : LeftTag (leftPass book paymentL 10 flagL) branch1234 := (tagTree (k:=5563) okbranch1201 okbranch1233)
theorem okbranch1235 : LeftTag (leftPass book paymentL 10 flagL) branch1235 := (tagTree (k:=1078) (tagTree (k:=1072) (tagTree (k:=458) (@leafOk (leftPass book paymentL 10 flagL) item73 925 p8 itemOk73) (tagTree (k:=613) (@leafOk (leftPass book paymentL 10 flagL) item84 463 p7 itemOk84) (@leafOk (leftPass book paymentL 10 flagL) item98 463 p7 itemOk98))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item93 463 p7 itemOk93) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item2 1079 p316 itemOk2) (@leafOk (leftPass book paymentL 10 flagL) item83 463 p7 itemOk83)))) (tagTree (k:=609) (tagTree (k:=20) (@leafOk (leftPass book paymentL 10 flagL) item72 1847 p320 itemOk72) (tagTree (k:=131) (@leafOk (leftPass book paymentL 10 flagL) item45 1080 p321 itemOk45) (@leafOk (leftPass book paymentL 10 flagL) item86 155 p0 itemOk86))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item100 463 p7 itemOk100) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item101 463 p28 itemOk101) (@leafOk (leftPass book paymentL 10 flagL) item87 463 p7 itemOk87)))))
theorem okbranch1241 : LeftTag (leftPass book paymentL 10 flagL) branch1241 := (tagTree (k:=594) (tagTree (k:=591) (tagTree (k:=128) (@leafOk (leftPass book paymentL 10 flagL) item55 1062 p322 itemOk55) (tagTree (k:=155) (@leafOk (leftPass book paymentL 10 flagL) item99 925 p323 itemOk99) (@leafOk (leftPass book paymentL 10 flagL) item91 1 1 itemOk91))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item94 1079 p24 itemOk94) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item0 463 p7 itemOk0) (@leafOk (leftPass book paymentL 10 flagL) item78 463 p7 itemOk78)))) (tagTree (k:=29) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item62 309 p18 itemOk62) (tagTree (k:=21) (@leafOk (leftPass book paymentL 10 flagL) item61 1086 p333 itemOk61) (@leafOk (leftPass book paymentL 10 flagL) item51 309 p18 itemOk51))) (tagTree (k:=148) (tagTree (k:=125) (@leafOk (leftPass book paymentL 10 flagL) item23 1695 p15 itemOk23) (@leafOk (leftPass book paymentL 10 flagL) item68 309 p18 itemOk68)) (tagTree (k:=135) (@leafOk (leftPass book paymentL 10 flagL) item52 2138 p1190 itemOk52) (@leafOk (leftPass book paymentL 10 flagL) item56 1386 p354 itemOk56)))))
theorem okbranch1242 : LeftTag (leftPass book paymentL 10 flagL) branch1242 := (tagTree (k:=1714) okbranch1235 okbranch1241)
theorem okbranch1243 : LeftTag (leftPass book paymentL 10 flagL) branch1243 := (tagTree (k:=6321) okbranch1234 okbranch1242)
theorem okbranch1264 : LeftTag (leftPass book paymentL 10 flagL) branch1264 := (tagTree (k:=32) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item1 1079 p24 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item77 1695 p15 itemOk77) (@leafOk (leftPass book paymentL 10 flagL) item6 463 p7 itemOk6))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item60 463 p7 itemOk60) (tagTree (k:=20) (@leafOk (leftPass book paymentL 10 flagL) item54 1088 p1197 itemOk54) (@leafOk (leftPass book paymentL 10 flagL) item44 1693 p1207 itemOk44)))) (tagTree (k:=432) (tagTree (k:=124) (@leafOk (leftPass book paymentL 10 flagL) item22 1080 p1210 itemOk22) (tagTree (k:=160) (@leafOk (leftPass book paymentL 10 flagL) item67 155 p0 itemOk67) (@leafOk (leftPass book paymentL 10 flagL) item47 786 p405 itemOk47))) (tagTree (k:=154) (@leafOk (leftPass book paymentL 10 flagL) item73 1 1 itemOk73) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item65 463 p238 itemOk65) (@leafOk (leftPass book paymentL 10 flagL) item5 463 p7 itemOk5)))))
theorem okbranch1367 : LeftTag (leftPass book paymentL 10 flagL) branch1367 := (tagTree (k:=619) (tagTree (k:=615) (tagTree (k:=152) (@leafOk (leftPass book paymentL 10 flagL) item10 463 p7 itemOk10) (tagTree (k:=462) (@leafOk (leftPass book paymentL 10 flagL) item66 617 p406 itemOk66) (@leafOk (leftPass book paymentL 10 flagL) item64 1079 p259 itemOk64))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item3 1695 p408 itemOk3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item9 463 p28 itemOk9) (@leafOk (leftPass book paymentL 10 flagL) item18 1 1 itemOk18)))) (tagTree (k:=21) (tagTree (k:=3) (@leafOk (leftPass book paymentL 10 flagL) item43 1079 p410 itemOk43) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item42 1083 p415 itemOk42) (@leafOk (leftPass book paymentL 10 flagL) item51 466 p419 itemOk51))) (tagTree (k:=129) (@leafOk (leftPass book paymentL 10 flagL) item21 5398 p1312 itemOk21) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item4 1387 p549 itemOk4) (@leafOk (leftPass book paymentL 10 flagL) item8 155 p0 itemOk8)))))
theorem okbranch1368 : LeftTag (leftPass book paymentL 10 flagL) branch1368 := (tagTree (k:=620) okbranch1264 okbranch1367)
theorem okbranch1369 : LeftTag (leftPass book paymentL 10 flagL) branch1369 := (tagTree (k:=464) (tagTree (k:=308) (tagTree (k:=6) (@leafOk (leftPass book paymentL 10 flagL) item15 1 1 itemOk15) (tagTree (k:=148) (@leafOk (leftPass book paymentL 10 flagL) item50 155 p0 itemOk50) (@leafOk (leftPass book paymentL 10 flagL) item14 1 1 itemOk14))) (tagTree (k:=153) (@leafOk (leftPass book paymentL 10 flagL) item19 617 p315 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item7 1695 p15 itemOk7) (@leafOk (leftPass book paymentL 10 flagL) item20 2927 p4 itemOk20)))) (tagTree (k:=8) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item26 3543 p553 itemOk26) (tagTree (k:=4) (@leafOk (leftPass book paymentL 10 flagL) item37 1080 p558 itemOk37) (@leafOk (leftPass book paymentL 10 flagL) item39 463 p559 itemOk39))) (tagTree (k:=298) (@leafOk (leftPass book paymentL 10 flagL) item38 465 p561 itemOk38) (tagTree (k:=157) (@leafOk (leftPass book paymentL 10 flagL) item17 1 1 itemOk17) (@leafOk (leftPass book paymentL 10 flagL) item36 1 1 itemOk36)))))
theorem okbranch1370 : LeftTag (leftPass book paymentL 10 flagL) branch1370 := (tagTree (k:=154) (tagTree (k:=7) (tagTree (k:=3) (@leafOk (leftPass book paymentL 10 flagL) item16 1695 p563 itemOk16) (tagTree (k:=2) (@leafOk (leftPass book paymentL 10 flagL) item32 3543 p16 itemOk32) (@leafOk (leftPass book paymentL 10 flagL) item35 4160 p568 itemOk35))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item34 4159 p570 itemOk34) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item28 4159 p574 itemOk28) (@leafOk (leftPass book paymentL 10 flagL) item31 3547 p595 itemOk31)))) (tagTree (k:=471) (tagTree (k:=4) (@leafOk (leftPass book paymentL 10 flagL) item15 1233 p596 itemOk15) (tagTree (k:=150) (@leafOk (leftPass book paymentL 10 flagL) item33 4005 p599 itemOk33) (@leafOk (leftPass book paymentL 10 flagL) item13 1 1 itemOk13))) (tagTree (k:=3081) (tagTree (k:=299) (@leafOk (leftPass book paymentL 10 flagL) item27 3543 p16 itemOk27) (@leafOk (leftPass book paymentL 10 flagL) item11 617 p406 itemOk11)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 10 flagL) item30 463 p7 itemOk30) (@leafOk (leftPass book paymentL 10 flagL) item29 465 p309 itemOk29)))))
theorem okbranch1371 : LeftTag (leftPass book paymentL 10 flagL) branch1371 := (tagTree (k:=1078) okbranch1369 okbranch1370)
theorem okbranch1372 : LeftTag (leftPass book paymentL 10 flagL) branch1372 := (tagTree (k:=1391) okbranch1368 okbranch1371)
theorem okbranch1373 : LeftTag (leftPass book paymentL 10 flagL) branch1373 := (tagTree (k:=9243) okbranch1243 okbranch1372)
theorem okbranch1374 : LeftTag (leftPass book paymentL 10 flagL) branch1374 := (tagTree (k:=16613) okbranch1158 okbranch1373)
theorem okbranch1375 : LeftTag (leftPass book paymentL 10 flagL) branch1375 := (tagTree (k:=31436) okbranch970 okbranch1374)
theorem okforest : LeftTag (leftPass book paymentL 10 flagL) forest := (tagShift (k:=76) okbranch1375)
theorem side0to4 : RegionTag forest book 10 flagR c1033 0 4 := ⟨by decide +kernel⟩
theorem side4to8 : RegionTag forest book 10 flagR c1033 4 4 := ⟨by decide +kernel⟩
theorem side0to8 : RegionTag forest book 10 flagR c1033 0 8 := tagJoin side0to4 side4to8
theorem side8to12 : RegionTag forest book 10 flagR c1033 8 4 := ⟨by decide +kernel⟩
theorem side12to14 : RegionTag forest book 10 flagR c1033 12 2 := ⟨by decide +kernel⟩
theorem side14to18 : RegionTag forest book 10 flagR c1033 14 4 := ⟨by decide +kernel⟩
theorem side12to18 : RegionTag forest book 10 flagR c1033 12 6 := tagJoin side12to14 side14to18
theorem side8to18 : RegionTag forest book 10 flagR c1033 8 10 := tagJoin side8to12 side12to18
theorem side0to18 : RegionTag forest book 10 flagR c1033 0 18 := tagJoin side0to8 side8to18
theorem side18to22 : RegionTag forest book 10 flagR c1033 18 4 := ⟨by decide +kernel⟩
theorem side22to24 : RegionTag forest book 10 flagR c1033 22 2 := ⟨by decide +kernel⟩
theorem side24to28 : RegionTag forest book 10 flagR c1033 24 4 := ⟨by decide +kernel⟩
theorem side22to28 : RegionTag forest book 10 flagR c1033 22 6 := tagJoin side22to24 side24to28
theorem side18to28 : RegionTag forest book 10 flagR c1033 18 10 := tagJoin side18to22 side22to28
theorem side28to32 : RegionTag forest book 10 flagR c1033 28 4 := ⟨by decide +kernel⟩
theorem side32to34 : RegionTag forest book 10 flagR c1033 32 2 := ⟨by decide +kernel⟩
theorem side34to38 : RegionTag forest book 10 flagR c1033 34 4 := ⟨by decide +kernel⟩
theorem side32to38 : RegionTag forest book 10 flagR c1033 32 6 := tagJoin side32to34 side34to38
theorem side28to38 : RegionTag forest book 10 flagR c1033 28 10 := tagJoin side28to32 side32to38
theorem side18to38 : RegionTag forest book 10 flagR c1033 18 20 := tagJoin side18to28 side28to38
theorem side0to38 : RegionTag forest book 10 flagR c1033 0 38 := tagJoin side0to18 side18to38
theorem side38to42 : RegionTag forest book 10 flagR c1033 38 4 := ⟨by decide +kernel⟩
theorem side42to44 : RegionTag forest book 10 flagR c1033 42 2 := ⟨by decide +kernel⟩
theorem side44to48 : RegionTag forest book 10 flagR c1033 44 4 := ⟨by decide +kernel⟩
theorem side42to48 : RegionTag forest book 10 flagR c1033 42 6 := tagJoin side42to44 side44to48
theorem side38to48 : RegionTag forest book 10 flagR c1033 38 10 := tagJoin side38to42 side42to48
theorem side48to52 : RegionTag forest book 10 flagR c1033 48 4 := ⟨by decide +kernel⟩
theorem side52to54 : RegionTag forest book 10 flagR c1033 52 2 := ⟨by decide +kernel⟩
theorem side54to58 : RegionTag forest book 10 flagR c1033 54 4 := ⟨by decide +kernel⟩
theorem side52to58 : RegionTag forest book 10 flagR c1033 52 6 := tagJoin side52to54 side54to58
theorem side48to58 : RegionTag forest book 10 flagR c1033 48 10 := tagJoin side48to52 side52to58
theorem side38to58 : RegionTag forest book 10 flagR c1033 38 20 := tagJoin side38to48 side48to58
theorem side58to62 : RegionTag forest book 10 flagR c1033 58 4 := ⟨by decide +kernel⟩
theorem side62to64 : RegionTag forest book 10 flagR c1033 62 2 := ⟨by decide +kernel⟩
theorem side64to68 : RegionTag forest book 10 flagR c1033 64 4 := ⟨by decide +kernel⟩
theorem side62to68 : RegionTag forest book 10 flagR c1033 62 6 := tagJoin side62to64 side64to68
theorem side58to68 : RegionTag forest book 10 flagR c1033 58 10 := tagJoin side58to62 side62to68
theorem side68to72 : RegionTag forest book 10 flagR c1033 68 4 := ⟨by decide +kernel⟩
theorem side72to74 : RegionTag forest book 10 flagR c1033 72 2 := ⟨by decide +kernel⟩
theorem side74to78 : RegionTag forest book 10 flagR c1033 74 4 := ⟨by decide +kernel⟩
theorem side72to78 : RegionTag forest book 10 flagR c1033 72 6 := tagJoin side72to74 side74to78
theorem side68to78 : RegionTag forest book 10 flagR c1033 68 10 := tagJoin side68to72 side72to78
theorem side58to78 : RegionTag forest book 10 flagR c1033 58 20 := tagJoin side58to68 side68to78
theorem side38to78 : RegionTag forest book 10 flagR c1033 38 40 := tagJoin side38to58 side58to78
theorem side0to78 : RegionTag forest book 10 flagR c1033 0 78 := tagJoin side0to38 side38to78
theorem side78to82 : RegionTag forest book 10 flagR c1033 78 4 := ⟨by decide +kernel⟩
theorem side82to84 : RegionTag forest book 10 flagR c1033 82 2 := ⟨by decide +kernel⟩
theorem side84to88 : RegionTag forest book 10 flagR c1033 84 4 := ⟨by decide +kernel⟩
theorem side82to88 : RegionTag forest book 10 flagR c1033 82 6 := tagJoin side82to84 side84to88
theorem side78to88 : RegionTag forest book 10 flagR c1033 78 10 := tagJoin side78to82 side82to88
theorem side88to92 : RegionTag forest book 10 flagR c1033 88 4 := ⟨by decide +kernel⟩
theorem side92to94 : RegionTag forest book 10 flagR c1033 92 2 := ⟨by decide +kernel⟩
theorem side94to98 : RegionTag forest book 10 flagR c1033 94 4 := ⟨by decide +kernel⟩
theorem side92to98 : RegionTag forest book 10 flagR c1033 92 6 := tagJoin side92to94 side94to98
theorem side88to98 : RegionTag forest book 10 flagR c1033 88 10 := tagJoin side88to92 side92to98
theorem side78to98 : RegionTag forest book 10 flagR c1033 78 20 := tagJoin side78to88 side88to98
theorem side98to102 : RegionTag forest book 10 flagR c1033 98 4 := ⟨by decide +kernel⟩
theorem side102to104 : RegionTag forest book 10 flagR c1033 102 2 := ⟨by decide +kernel⟩
theorem side104to108 : RegionTag forest book 10 flagR c1033 104 4 := ⟨by decide +kernel⟩
theorem side102to108 : RegionTag forest book 10 flagR c1033 102 6 := tagJoin side102to104 side104to108
theorem side98to108 : RegionTag forest book 10 flagR c1033 98 10 := tagJoin side98to102 side102to108
theorem side108to112 : RegionTag forest book 10 flagR c1033 108 4 := ⟨by decide +kernel⟩
theorem side112to114 : RegionTag forest book 10 flagR c1033 112 2 := ⟨by decide +kernel⟩
theorem side114to118 : RegionTag forest book 10 flagR c1033 114 4 := ⟨by decide +kernel⟩
theorem side112to118 : RegionTag forest book 10 flagR c1033 112 6 := tagJoin side112to114 side114to118
theorem side108to118 : RegionTag forest book 10 flagR c1033 108 10 := tagJoin side108to112 side112to118
theorem side98to118 : RegionTag forest book 10 flagR c1033 98 20 := tagJoin side98to108 side108to118
theorem side78to118 : RegionTag forest book 10 flagR c1033 78 40 := tagJoin side78to98 side98to118
theorem side118to122 : RegionTag forest book 10 flagR c1033 118 4 := ⟨by decide +kernel⟩
theorem side122to124 : RegionTag forest book 10 flagR c1033 122 2 := ⟨by decide +kernel⟩
theorem side124to128 : RegionTag forest book 10 flagR c1033 124 4 := ⟨by decide +kernel⟩
theorem side122to128 : RegionTag forest book 10 flagR c1033 122 6 := tagJoin side122to124 side124to128
theorem side118to128 : RegionTag forest book 10 flagR c1033 118 10 := tagJoin side118to122 side122to128
theorem side128to132 : RegionTag forest book 10 flagR c1033 128 4 := ⟨by decide +kernel⟩
theorem side132to134 : RegionTag forest book 10 flagR c1033 132 2 := ⟨by decide +kernel⟩
theorem side134to138 : RegionTag forest book 10 flagR c1033 134 4 := ⟨by decide +kernel⟩
theorem side132to138 : RegionTag forest book 10 flagR c1033 132 6 := tagJoin side132to134 side134to138
theorem side128to138 : RegionTag forest book 10 flagR c1033 128 10 := tagJoin side128to132 side132to138
theorem side118to138 : RegionTag forest book 10 flagR c1033 118 20 := tagJoin side118to128 side128to138
theorem side138to142 : RegionTag forest book 10 flagR c1033 138 4 := ⟨by decide +kernel⟩
theorem side142to144 : RegionTag forest book 10 flagR c1033 142 2 := ⟨by decide +kernel⟩
theorem side144to148 : RegionTag forest book 10 flagR c1033 144 4 := ⟨by decide +kernel⟩
theorem side142to148 : RegionTag forest book 10 flagR c1033 142 6 := tagJoin side142to144 side144to148
theorem side138to148 : RegionTag forest book 10 flagR c1033 138 10 := tagJoin side138to142 side142to148
theorem side148to152 : RegionTag forest book 10 flagR c1033 148 4 := ⟨by decide +kernel⟩
theorem side152to154 : RegionTag forest book 10 flagR c1033 152 2 := ⟨by decide +kernel⟩
theorem side154to158 : RegionTag forest book 10 flagR c1033 154 4 := ⟨by decide +kernel⟩
theorem side152to158 : RegionTag forest book 10 flagR c1033 152 6 := tagJoin side152to154 side154to158
theorem side148to158 : RegionTag forest book 10 flagR c1033 148 10 := tagJoin side148to152 side152to158
theorem side138to158 : RegionTag forest book 10 flagR c1033 138 20 := tagJoin side138to148 side148to158
theorem side118to158 : RegionTag forest book 10 flagR c1033 118 40 := tagJoin side118to138 side138to158
theorem side78to158 : RegionTag forest book 10 flagR c1033 78 80 := tagJoin side78to118 side118to158
theorem side0to158 : RegionTag forest book 10 flagR c1033 0 158 := tagJoin side0to78 side78to158
theorem side158to162 : RegionTag forest book 10 flagR c1033 158 4 := ⟨by decide +kernel⟩
theorem side162to166 : RegionTag forest book 10 flagR c1033 162 4 := ⟨by decide +kernel⟩
theorem side158to166 : RegionTag forest book 10 flagR c1033 158 8 := tagJoin side158to162 side162to166
theorem side166to170 : RegionTag forest book 10 flagR c1033 166 4 := ⟨by decide +kernel⟩
theorem side170to172 : RegionTag forest book 10 flagR c1033 170 2 := ⟨by decide +kernel⟩
theorem side172to176 : RegionTag forest book 10 flagR c1033 172 4 := ⟨by decide +kernel⟩
theorem side170to176 : RegionTag forest book 10 flagR c1033 170 6 := tagJoin side170to172 side172to176
theorem side166to176 : RegionTag forest book 10 flagR c1033 166 10 := tagJoin side166to170 side170to176
theorem side158to176 : RegionTag forest book 10 flagR c1033 158 18 := tagJoin side158to166 side166to176
theorem side176to180 : RegionTag forest book 10 flagR c1033 176 4 := ⟨by decide +kernel⟩
theorem side180to182 : RegionTag forest book 10 flagR c1033 180 2 := ⟨by decide +kernel⟩
theorem side182to186 : RegionTag forest book 10 flagR c1033 182 4 := ⟨by decide +kernel⟩
theorem side180to186 : RegionTag forest book 10 flagR c1033 180 6 := tagJoin side180to182 side182to186
theorem side176to186 : RegionTag forest book 10 flagR c1033 176 10 := tagJoin side176to180 side180to186
theorem side186to190 : RegionTag forest book 10 flagR c1033 186 4 := ⟨by decide +kernel⟩
theorem side190to192 : RegionTag forest book 10 flagR c1033 190 2 := ⟨by decide +kernel⟩
theorem side192to196 : RegionTag forest book 10 flagR c1033 192 4 := ⟨by decide +kernel⟩
theorem side190to196 : RegionTag forest book 10 flagR c1033 190 6 := tagJoin side190to192 side192to196
theorem side186to196 : RegionTag forest book 10 flagR c1033 186 10 := tagJoin side186to190 side190to196
theorem side176to196 : RegionTag forest book 10 flagR c1033 176 20 := tagJoin side176to186 side186to196
theorem side158to196 : RegionTag forest book 10 flagR c1033 158 38 := tagJoin side158to176 side176to196
theorem side196to200 : RegionTag forest book 10 flagR c1033 196 4 := ⟨by decide +kernel⟩
theorem side200to202 : RegionTag forest book 10 flagR c1033 200 2 := ⟨by decide +kernel⟩
theorem side202to206 : RegionTag forest book 10 flagR c1033 202 4 := ⟨by decide +kernel⟩
theorem side200to206 : RegionTag forest book 10 flagR c1033 200 6 := tagJoin side200to202 side202to206
theorem side196to206 : RegionTag forest book 10 flagR c1033 196 10 := tagJoin side196to200 side200to206
theorem side206to210 : RegionTag forest book 10 flagR c1033 206 4 := ⟨by decide +kernel⟩
theorem side210to212 : RegionTag forest book 10 flagR c1033 210 2 := ⟨by decide +kernel⟩
theorem side212to216 : RegionTag forest book 10 flagR c1033 212 4 := ⟨by decide +kernel⟩
theorem side210to216 : RegionTag forest book 10 flagR c1033 210 6 := tagJoin side210to212 side212to216
theorem side206to216 : RegionTag forest book 10 flagR c1033 206 10 := tagJoin side206to210 side210to216
theorem side196to216 : RegionTag forest book 10 flagR c1033 196 20 := tagJoin side196to206 side206to216
theorem side216to220 : RegionTag forest book 10 flagR c1033 216 4 := ⟨by decide +kernel⟩
theorem side220to222 : RegionTag forest book 10 flagR c1033 220 2 := ⟨by decide +kernel⟩
theorem side222to226 : RegionTag forest book 10 flagR c1033 222 4 := ⟨by decide +kernel⟩
theorem side220to226 : RegionTag forest book 10 flagR c1033 220 6 := tagJoin side220to222 side222to226
theorem side216to226 : RegionTag forest book 10 flagR c1033 216 10 := tagJoin side216to220 side220to226
theorem side226to230 : RegionTag forest book 10 flagR c1033 226 4 := ⟨by decide +kernel⟩
theorem side230to232 : RegionTag forest book 10 flagR c1033 230 2 := ⟨by decide +kernel⟩
theorem side232to236 : RegionTag forest book 10 flagR c1033 232 4 := ⟨by decide +kernel⟩
theorem side230to236 : RegionTag forest book 10 flagR c1033 230 6 := tagJoin side230to232 side232to236
theorem side226to236 : RegionTag forest book 10 flagR c1033 226 10 := tagJoin side226to230 side230to236
theorem side216to236 : RegionTag forest book 10 flagR c1033 216 20 := tagJoin side216to226 side226to236
theorem side196to236 : RegionTag forest book 10 flagR c1033 196 40 := tagJoin side196to216 side216to236
theorem side158to236 : RegionTag forest book 10 flagR c1033 158 78 := tagJoin side158to196 side196to236
theorem side236to240 : RegionTag forest book 10 flagR c1033 236 4 := ⟨by decide +kernel⟩
theorem side240to242 : RegionTag forest book 10 flagR c1033 240 2 := ⟨by decide +kernel⟩
theorem side242to246 : RegionTag forest book 10 flagR c1033 242 4 := ⟨by decide +kernel⟩
theorem side240to246 : RegionTag forest book 10 flagR c1033 240 6 := tagJoin side240to242 side242to246
theorem side236to246 : RegionTag forest book 10 flagR c1033 236 10 := tagJoin side236to240 side240to246
theorem side246to250 : RegionTag forest book 10 flagR c1033 246 4 := ⟨by decide +kernel⟩
theorem side250to252 : RegionTag forest book 10 flagR c1033 250 2 := ⟨by decide +kernel⟩
theorem side252to256 : RegionTag forest book 10 flagR c1033 252 4 := ⟨by decide +kernel⟩
theorem side250to256 : RegionTag forest book 10 flagR c1033 250 6 := tagJoin side250to252 side252to256
theorem side246to256 : RegionTag forest book 10 flagR c1033 246 10 := tagJoin side246to250 side250to256
theorem side236to256 : RegionTag forest book 10 flagR c1033 236 20 := tagJoin side236to246 side246to256
theorem side256to260 : RegionTag forest book 10 flagR c1033 256 4 := ⟨by decide +kernel⟩
theorem side260to262 : RegionTag forest book 10 flagR c1033 260 2 := ⟨by decide +kernel⟩
theorem side262to266 : RegionTag forest book 10 flagR c1033 262 4 := ⟨by decide +kernel⟩
theorem side260to266 : RegionTag forest book 10 flagR c1033 260 6 := tagJoin side260to262 side262to266
theorem side256to266 : RegionTag forest book 10 flagR c1033 256 10 := tagJoin side256to260 side260to266
theorem side266to270 : RegionTag forest book 10 flagR c1033 266 4 := ⟨by decide +kernel⟩
theorem side270to272 : RegionTag forest book 10 flagR c1033 270 2 := ⟨by decide +kernel⟩
theorem side272to276 : RegionTag forest book 10 flagR c1033 272 4 := ⟨by decide +kernel⟩
theorem side270to276 : RegionTag forest book 10 flagR c1033 270 6 := tagJoin side270to272 side272to276
theorem side266to276 : RegionTag forest book 10 flagR c1033 266 10 := tagJoin side266to270 side270to276
theorem side256to276 : RegionTag forest book 10 flagR c1033 256 20 := tagJoin side256to266 side266to276
theorem side236to276 : RegionTag forest book 10 flagR c1033 236 40 := tagJoin side236to256 side256to276
theorem side276to280 : RegionTag forest book 10 flagR c1033 276 4 := ⟨by decide +kernel⟩
theorem side280to282 : RegionTag forest book 10 flagR c1033 280 2 := ⟨by decide +kernel⟩
theorem side282to286 : RegionTag forest book 10 flagR c1033 282 4 := ⟨by decide +kernel⟩
theorem side280to286 : RegionTag forest book 10 flagR c1033 280 6 := tagJoin side280to282 side282to286
theorem side276to286 : RegionTag forest book 10 flagR c1033 276 10 := tagJoin side276to280 side280to286
theorem side286to290 : RegionTag forest book 10 flagR c1033 286 4 := ⟨by decide +kernel⟩
theorem side290to292 : RegionTag forest book 10 flagR c1033 290 2 := ⟨by decide +kernel⟩
theorem side292to296 : RegionTag forest book 10 flagR c1033 292 4 := ⟨by decide +kernel⟩
theorem side290to296 : RegionTag forest book 10 flagR c1033 290 6 := tagJoin side290to292 side292to296
theorem side286to296 : RegionTag forest book 10 flagR c1033 286 10 := tagJoin side286to290 side290to296
theorem side276to296 : RegionTag forest book 10 flagR c1033 276 20 := tagJoin side276to286 side286to296
theorem side296to300 : RegionTag forest book 10 flagR c1033 296 4 := ⟨by decide +kernel⟩
theorem side300to302 : RegionTag forest book 10 flagR c1033 300 2 := ⟨by decide +kernel⟩
theorem side302to306 : RegionTag forest book 10 flagR c1033 302 4 := ⟨by decide +kernel⟩
theorem side300to306 : RegionTag forest book 10 flagR c1033 300 6 := tagJoin side300to302 side302to306
theorem side296to306 : RegionTag forest book 10 flagR c1033 296 10 := tagJoin side296to300 side300to306
theorem side306to310 : RegionTag forest book 10 flagR c1033 306 4 := ⟨by decide +kernel⟩
theorem side310to312 : RegionTag forest book 10 flagR c1033 310 2 := ⟨by decide +kernel⟩
theorem side312to316 : RegionTag forest book 10 flagR c1033 312 4 := ⟨by decide +kernel⟩
theorem side310to316 : RegionTag forest book 10 flagR c1033 310 6 := tagJoin side310to312 side312to316
theorem side306to316 : RegionTag forest book 10 flagR c1033 306 10 := tagJoin side306to310 side310to316
theorem side296to316 : RegionTag forest book 10 flagR c1033 296 20 := tagJoin side296to306 side306to316
theorem side276to316 : RegionTag forest book 10 flagR c1033 276 40 := tagJoin side276to296 side296to316
theorem side236to316 : RegionTag forest book 10 flagR c1033 236 80 := tagJoin side236to276 side276to316
theorem side158to316 : RegionTag forest book 10 flagR c1033 158 158 := tagJoin side158to236 side236to316
theorem side0to316 : RegionTag forest book 10 flagR c1033 0 316 := tagJoin side0to158 side158to316

theorem complete : Complete forest book 10 paymentL paymentR flagL flagR c1033 :=
  tagFinish colsCount clean funds okforest side0to316

end EdenSeven.R10330
#print axioms EdenSeven.R10330.complete
