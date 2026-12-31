import Q7STag
import Q7SForest16030
import Q7SRaw1603

namespace EdenSeven.R16030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

theorem colsCount : c1603.length = 340 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel

private theorem leafOk {p : Cut → Bool} {r : Cut} {n w : Nat} (v : p r = true) :
    LeftTag p (.piece n w r) := ⟨v⟩

private theorem firstBool {x y : Bool} : (x && y) = true → x = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.1
private theorem sndBool {x y : Bool} : (x && y) = true → y = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.2
private theorem train0 : ((leftPass book paymentL 16 flagL) item0 && ((leftPass book paymentL 16 flagL) item1 && ((leftPass book paymentL 16 flagL) item2 && ((leftPass book paymentL 16 flagL) item3 && ((leftPass book paymentL 16 flagL) item4 && ((leftPass book paymentL 16 flagL) item5 && ((leftPass book paymentL 16 flagL) item6 && ((leftPass book paymentL 16 flagL) item7 && ((leftPass book paymentL 16 flagL) item8 && ((leftPass book paymentL 16 flagL) item9)))))))))) = true := by decide +kernel
private theorem itemOk0 : (leftPass book paymentL 16 flagL) item0 = true := firstBool train0
private theorem itemOk1 : (leftPass book paymentL 16 flagL) item1 = true := firstBool (sndBool train0)
private theorem itemOk2 : (leftPass book paymentL 16 flagL) item2 = true := firstBool (sndBool (sndBool train0))
private theorem itemOk3 : (leftPass book paymentL 16 flagL) item3 = true := firstBool (sndBool (sndBool (sndBool train0)))
private theorem itemOk4 : (leftPass book paymentL 16 flagL) item4 = true := firstBool (sndBool (sndBool (sndBool (sndBool train0))))
private theorem itemOk5 : (leftPass book paymentL 16 flagL) item5 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))
private theorem itemOk6 : (leftPass book paymentL 16 flagL) item6 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))
private theorem itemOk7 : (leftPass book paymentL 16 flagL) item7 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))
private theorem itemOk8 : (leftPass book paymentL 16 flagL) item8 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))))
private theorem itemOk9 : (leftPass book paymentL 16 flagL) item9 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))))
private theorem train10 : ((leftPass book paymentL 16 flagL) item10 && ((leftPass book paymentL 16 flagL) item11 && ((leftPass book paymentL 16 flagL) item12 && ((leftPass book paymentL 16 flagL) item13 && ((leftPass book paymentL 16 flagL) item14 && ((leftPass book paymentL 16 flagL) item15 && ((leftPass book paymentL 16 flagL) item16 && ((leftPass book paymentL 16 flagL) item17 && ((leftPass book paymentL 16 flagL) item18 && ((leftPass book paymentL 16 flagL) item19)))))))))) = true := by decide +kernel
private theorem itemOk10 : (leftPass book paymentL 16 flagL) item10 = true := firstBool train10
private theorem itemOk11 : (leftPass book paymentL 16 flagL) item11 = true := firstBool (sndBool train10)
private theorem itemOk12 : (leftPass book paymentL 16 flagL) item12 = true := firstBool (sndBool (sndBool train10))
private theorem itemOk13 : (leftPass book paymentL 16 flagL) item13 = true := firstBool (sndBool (sndBool (sndBool train10)))
private theorem itemOk14 : (leftPass book paymentL 16 flagL) item14 = true := firstBool (sndBool (sndBool (sndBool (sndBool train10))))
private theorem itemOk15 : (leftPass book paymentL 16 flagL) item15 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))
private theorem itemOk16 : (leftPass book paymentL 16 flagL) item16 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))
private theorem itemOk17 : (leftPass book paymentL 16 flagL) item17 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))
private theorem itemOk18 : (leftPass book paymentL 16 flagL) item18 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))))
private theorem itemOk19 : (leftPass book paymentL 16 flagL) item19 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))))
private theorem train20 : ((leftPass book paymentL 16 flagL) item20 && ((leftPass book paymentL 16 flagL) item21 && ((leftPass book paymentL 16 flagL) item22 && ((leftPass book paymentL 16 flagL) item23 && ((leftPass book paymentL 16 flagL) item24 && ((leftPass book paymentL 16 flagL) item25 && ((leftPass book paymentL 16 flagL) item26 && ((leftPass book paymentL 16 flagL) item27 && ((leftPass book paymentL 16 flagL) item28 && ((leftPass book paymentL 16 flagL) item29)))))))))) = true := by decide +kernel
private theorem itemOk20 : (leftPass book paymentL 16 flagL) item20 = true := firstBool train20
private theorem itemOk21 : (leftPass book paymentL 16 flagL) item21 = true := firstBool (sndBool train20)
private theorem itemOk22 : (leftPass book paymentL 16 flagL) item22 = true := firstBool (sndBool (sndBool train20))
private theorem itemOk23 : (leftPass book paymentL 16 flagL) item23 = true := firstBool (sndBool (sndBool (sndBool train20)))
private theorem itemOk24 : (leftPass book paymentL 16 flagL) item24 = true := firstBool (sndBool (sndBool (sndBool (sndBool train20))))
private theorem itemOk25 : (leftPass book paymentL 16 flagL) item25 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))
private theorem itemOk26 : (leftPass book paymentL 16 flagL) item26 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))
private theorem itemOk27 : (leftPass book paymentL 16 flagL) item27 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))
private theorem itemOk28 : (leftPass book paymentL 16 flagL) item28 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))))
private theorem itemOk29 : (leftPass book paymentL 16 flagL) item29 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))))
private theorem train30 : ((leftPass book paymentL 16 flagL) item30 && ((leftPass book paymentL 16 flagL) item31 && ((leftPass book paymentL 16 flagL) item32 && ((leftPass book paymentL 16 flagL) item33 && ((leftPass book paymentL 16 flagL) item34 && ((leftPass book paymentL 16 flagL) item35 && ((leftPass book paymentL 16 flagL) item36 && ((leftPass book paymentL 16 flagL) item37 && ((leftPass book paymentL 16 flagL) item38 && ((leftPass book paymentL 16 flagL) item39)))))))))) = true := by decide +kernel
private theorem itemOk30 : (leftPass book paymentL 16 flagL) item30 = true := firstBool train30
private theorem itemOk31 : (leftPass book paymentL 16 flagL) item31 = true := firstBool (sndBool train30)
private theorem itemOk32 : (leftPass book paymentL 16 flagL) item32 = true := firstBool (sndBool (sndBool train30))
private theorem itemOk33 : (leftPass book paymentL 16 flagL) item33 = true := firstBool (sndBool (sndBool (sndBool train30)))
private theorem itemOk34 : (leftPass book paymentL 16 flagL) item34 = true := firstBool (sndBool (sndBool (sndBool (sndBool train30))))
private theorem itemOk35 : (leftPass book paymentL 16 flagL) item35 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))
private theorem itemOk36 : (leftPass book paymentL 16 flagL) item36 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))
private theorem itemOk37 : (leftPass book paymentL 16 flagL) item37 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))
private theorem itemOk38 : (leftPass book paymentL 16 flagL) item38 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))))
private theorem itemOk39 : (leftPass book paymentL 16 flagL) item39 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))))
private theorem train40 : ((leftPass book paymentL 16 flagL) item40 && ((leftPass book paymentL 16 flagL) item41 && ((leftPass book paymentL 16 flagL) item42 && ((leftPass book paymentL 16 flagL) item43 && ((leftPass book paymentL 16 flagL) item44 && ((leftPass book paymentL 16 flagL) item45 && ((leftPass book paymentL 16 flagL) item46 && ((leftPass book paymentL 16 flagL) item47 && ((leftPass book paymentL 16 flagL) item48 && ((leftPass book paymentL 16 flagL) item49)))))))))) = true := by decide +kernel
private theorem itemOk40 : (leftPass book paymentL 16 flagL) item40 = true := firstBool train40
private theorem itemOk41 : (leftPass book paymentL 16 flagL) item41 = true := firstBool (sndBool train40)
private theorem itemOk42 : (leftPass book paymentL 16 flagL) item42 = true := firstBool (sndBool (sndBool train40))
private theorem itemOk43 : (leftPass book paymentL 16 flagL) item43 = true := firstBool (sndBool (sndBool (sndBool train40)))
private theorem itemOk44 : (leftPass book paymentL 16 flagL) item44 = true := firstBool (sndBool (sndBool (sndBool (sndBool train40))))
private theorem itemOk45 : (leftPass book paymentL 16 flagL) item45 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))
private theorem itemOk46 : (leftPass book paymentL 16 flagL) item46 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))
private theorem itemOk47 : (leftPass book paymentL 16 flagL) item47 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))
private theorem itemOk48 : (leftPass book paymentL 16 flagL) item48 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))))
private theorem itemOk49 : (leftPass book paymentL 16 flagL) item49 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))))
private theorem train50 : ((leftPass book paymentL 16 flagL) item50 && ((leftPass book paymentL 16 flagL) item51 && ((leftPass book paymentL 16 flagL) item52 && ((leftPass book paymentL 16 flagL) item53 && ((leftPass book paymentL 16 flagL) item54 && ((leftPass book paymentL 16 flagL) item55 && ((leftPass book paymentL 16 flagL) item56 && ((leftPass book paymentL 16 flagL) item57 && ((leftPass book paymentL 16 flagL) item58 && ((leftPass book paymentL 16 flagL) item59)))))))))) = true := by decide +kernel
private theorem itemOk50 : (leftPass book paymentL 16 flagL) item50 = true := firstBool train50
private theorem itemOk51 : (leftPass book paymentL 16 flagL) item51 = true := firstBool (sndBool train50)
private theorem itemOk52 : (leftPass book paymentL 16 flagL) item52 = true := firstBool (sndBool (sndBool train50))
private theorem itemOk53 : (leftPass book paymentL 16 flagL) item53 = true := firstBool (sndBool (sndBool (sndBool train50)))
private theorem itemOk54 : (leftPass book paymentL 16 flagL) item54 = true := firstBool (sndBool (sndBool (sndBool (sndBool train50))))
private theorem itemOk55 : (leftPass book paymentL 16 flagL) item55 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))
private theorem itemOk56 : (leftPass book paymentL 16 flagL) item56 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))
private theorem itemOk57 : (leftPass book paymentL 16 flagL) item57 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))
private theorem itemOk58 : (leftPass book paymentL 16 flagL) item58 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))))
private theorem itemOk59 : (leftPass book paymentL 16 flagL) item59 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))))
private theorem train60 : ((leftPass book paymentL 16 flagL) item60 && ((leftPass book paymentL 16 flagL) item61 && ((leftPass book paymentL 16 flagL) item62 && ((leftPass book paymentL 16 flagL) item63 && ((leftPass book paymentL 16 flagL) item64 && ((leftPass book paymentL 16 flagL) item65 && ((leftPass book paymentL 16 flagL) item66 && ((leftPass book paymentL 16 flagL) item67 && ((leftPass book paymentL 16 flagL) item68 && ((leftPass book paymentL 16 flagL) item69)))))))))) = true := by decide +kernel
private theorem itemOk60 : (leftPass book paymentL 16 flagL) item60 = true := firstBool train60
private theorem itemOk61 : (leftPass book paymentL 16 flagL) item61 = true := firstBool (sndBool train60)
private theorem itemOk62 : (leftPass book paymentL 16 flagL) item62 = true := firstBool (sndBool (sndBool train60))
private theorem itemOk63 : (leftPass book paymentL 16 flagL) item63 = true := firstBool (sndBool (sndBool (sndBool train60)))
private theorem itemOk64 : (leftPass book paymentL 16 flagL) item64 = true := firstBool (sndBool (sndBool (sndBool (sndBool train60))))
private theorem itemOk65 : (leftPass book paymentL 16 flagL) item65 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))
private theorem itemOk66 : (leftPass book paymentL 16 flagL) item66 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))
private theorem itemOk67 : (leftPass book paymentL 16 flagL) item67 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))
private theorem itemOk68 : (leftPass book paymentL 16 flagL) item68 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))))
private theorem itemOk69 : (leftPass book paymentL 16 flagL) item69 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))))
private theorem train70 : ((leftPass book paymentL 16 flagL) item70 && ((leftPass book paymentL 16 flagL) item71 && ((leftPass book paymentL 16 flagL) item72 && ((leftPass book paymentL 16 flagL) item73 && ((leftPass book paymentL 16 flagL) item74 && ((leftPass book paymentL 16 flagL) item75 && ((leftPass book paymentL 16 flagL) item76 && ((leftPass book paymentL 16 flagL) item77 && ((leftPass book paymentL 16 flagL) item78 && ((leftPass book paymentL 16 flagL) item79)))))))))) = true := by decide +kernel
private theorem itemOk70 : (leftPass book paymentL 16 flagL) item70 = true := firstBool train70
private theorem itemOk71 : (leftPass book paymentL 16 flagL) item71 = true := firstBool (sndBool train70)
private theorem itemOk72 : (leftPass book paymentL 16 flagL) item72 = true := firstBool (sndBool (sndBool train70))
private theorem itemOk73 : (leftPass book paymentL 16 flagL) item73 = true := firstBool (sndBool (sndBool (sndBool train70)))
private theorem itemOk74 : (leftPass book paymentL 16 flagL) item74 = true := firstBool (sndBool (sndBool (sndBool (sndBool train70))))
private theorem itemOk75 : (leftPass book paymentL 16 flagL) item75 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))
private theorem itemOk76 : (leftPass book paymentL 16 flagL) item76 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))
private theorem itemOk77 : (leftPass book paymentL 16 flagL) item77 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))
private theorem itemOk78 : (leftPass book paymentL 16 flagL) item78 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))))
private theorem itemOk79 : (leftPass book paymentL 16 flagL) item79 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))))
private theorem train80 : ((leftPass book paymentL 16 flagL) item80 && ((leftPass book paymentL 16 flagL) item81 && ((leftPass book paymentL 16 flagL) item82 && ((leftPass book paymentL 16 flagL) item83 && ((leftPass book paymentL 16 flagL) item84 && ((leftPass book paymentL 16 flagL) item85 && ((leftPass book paymentL 16 flagL) item86 && ((leftPass book paymentL 16 flagL) item87 && ((leftPass book paymentL 16 flagL) item88 && ((leftPass book paymentL 16 flagL) item89)))))))))) = true := by decide +kernel
private theorem itemOk80 : (leftPass book paymentL 16 flagL) item80 = true := firstBool train80
private theorem itemOk81 : (leftPass book paymentL 16 flagL) item81 = true := firstBool (sndBool train80)
private theorem itemOk82 : (leftPass book paymentL 16 flagL) item82 = true := firstBool (sndBool (sndBool train80))
private theorem itemOk83 : (leftPass book paymentL 16 flagL) item83 = true := firstBool (sndBool (sndBool (sndBool train80)))
private theorem itemOk84 : (leftPass book paymentL 16 flagL) item84 = true := firstBool (sndBool (sndBool (sndBool (sndBool train80))))
private theorem itemOk85 : (leftPass book paymentL 16 flagL) item85 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))
private theorem itemOk86 : (leftPass book paymentL 16 flagL) item86 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))
private theorem itemOk87 : (leftPass book paymentL 16 flagL) item87 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))
private theorem itemOk88 : (leftPass book paymentL 16 flagL) item88 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))))
private theorem itemOk89 : (leftPass book paymentL 16 flagL) item89 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))))
private theorem train90 : ((leftPass book paymentL 16 flagL) item90 && ((leftPass book paymentL 16 flagL) item91 && ((leftPass book paymentL 16 flagL) item92 && ((leftPass book paymentL 16 flagL) item93 && ((leftPass book paymentL 16 flagL) item94 && ((leftPass book paymentL 16 flagL) item95 && ((leftPass book paymentL 16 flagL) item96 && ((leftPass book paymentL 16 flagL) item97 && ((leftPass book paymentL 16 flagL) item98 && ((leftPass book paymentL 16 flagL) item99)))))))))) = true := by decide +kernel
private theorem itemOk90 : (leftPass book paymentL 16 flagL) item90 = true := firstBool train90
private theorem itemOk91 : (leftPass book paymentL 16 flagL) item91 = true := firstBool (sndBool train90)
private theorem itemOk92 : (leftPass book paymentL 16 flagL) item92 = true := firstBool (sndBool (sndBool train90))
private theorem itemOk93 : (leftPass book paymentL 16 flagL) item93 = true := firstBool (sndBool (sndBool (sndBool train90)))
private theorem itemOk94 : (leftPass book paymentL 16 flagL) item94 = true := firstBool (sndBool (sndBool (sndBool (sndBool train90))))
private theorem itemOk95 : (leftPass book paymentL 16 flagL) item95 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))
private theorem itemOk96 : (leftPass book paymentL 16 flagL) item96 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90))))))
private theorem itemOk97 : (leftPass book paymentL 16 flagL) item97 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))))
private theorem itemOk98 : (leftPass book paymentL 16 flagL) item98 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90))))))))
private theorem itemOk99 : (leftPass book paymentL 16 flagL) item99 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))))))
private theorem train100 : ((leftPass book paymentL 16 flagL) item100 && ((leftPass book paymentL 16 flagL) item101)) = true := by decide +kernel
private theorem itemOk100 : (leftPass book paymentL 16 flagL) item100 = true := firstBool train100
private theorem itemOk101 : (leftPass book paymentL 16 flagL) item101 = true := (sndBool train100)
theorem okbranch154 : LeftTag (leftPass book paymentL 16 flagL) branch154 := (tagTree (k:=6) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item96 6007 p5 itemOk96) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item97 7854 p14 itemOk97) (@leafOk (leftPass book paymentL 16 flagL) item92 7239 p17 itemOk92))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item90 6315 p23 itemOk90) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item81 4775 p26 itemOk81) (@leafOk (leftPass book paymentL 16 flagL) item88 7855 p33 itemOk88)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item75 8481 p100 itemOk75) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item61 7239 p106 itemOk61) (@leafOk (leftPass book paymentL 16 flagL) item58 9088 p116 itemOk58))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item71 9091 p143 itemOk71) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item69 6007 p5 itemOk69) (@leafOk (leftPass book paymentL 16 flagL) item80 6010 p153 itemOk80)))))
theorem okbranch280 : LeftTag (leftPass book paymentL 16 flagL) branch280 := (tagTree (k:=10) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item63 9084 p168 itemOk63) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item70 6922 p193 itemOk70) (@leafOk (leftPass book paymentL 16 flagL) item76 6623 p212 itemOk76))) (tagTree (k:=5) (@leafOk (leftPass book paymentL 16 flagL) item74 6934 p236 itemOk74) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item59 5853 p242 itemOk59) (@leafOk (leftPass book paymentL 16 flagL) item53 7239 p17 itemOk53)))) (tagTree (k:=6131) (tagTree (k:=4903) (@leafOk (leftPass book paymentL 16 flagL) item46 6011 p255 itemOk46) (tagTree (k:=639) (@leafOk (leftPass book paymentL 16 flagL) item82 1695 p15 itemOk82) (@leafOk (leftPass book paymentL 16 flagL) item57 2311 p258 itemOk57))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 16 flagL) item95 1079 p24 itemOk95) (tagTree (k:=9) (@leafOk (leftPass book paymentL 16 flagL) item89 1079 p259 itemOk89) (@leafOk (leftPass book paymentL 16 flagL) item79 2312 p278 itemOk79)))))
theorem okbranch281 : LeftTag (leftPass book paymentL 16 flagL) branch281 := (tagTree (k:=19) okbranch154 okbranch280)
theorem okbranch325 : LeftTag (leftPass book paymentL 16 flagL) branch325 := (tagTree (k:=1206) (tagTree (k:=591) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item25 4161 p287 itemOk25) (tagTree (k:=132) (@leafOk (leftPass book paymentL 16 flagL) item24 4163 p314 itemOk24) (@leafOk (leftPass book paymentL 16 flagL) item73 925 p8 itemOk73))) (tagTree (k:=613) (@leafOk (leftPass book paymentL 16 flagL) item84 463 p7 itemOk84) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item98 463 p7 itemOk98) (@leafOk (leftPass book paymentL 16 flagL) item93 463 p7 itemOk93)))) (tagTree (k:=25) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item2 1079 p316 itemOk2) (tagTree (k:=4) (@leafOk (leftPass book paymentL 16 flagL) item83 463 p7 itemOk83) (@leafOk (leftPass book paymentL 16 flagL) item72 1847 p320 itemOk72))) (tagTree (k:=131) (@leafOk (leftPass book paymentL 16 flagL) item45 1080 p321 itemOk45) (tagTree (k:=458) (@leafOk (leftPass book paymentL 16 flagL) item86 155 p0 itemOk86) (@leafOk (leftPass book paymentL 16 flagL) item100 463 p7 itemOk100)))))
theorem okbranch338 : LeftTag (leftPass book paymentL 16 flagL) branch338 := (tagTree (k:=618) (tagTree (k:=154) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item101 463 p28 itemOk101) (tagTree (k:=24) (@leafOk (leftPass book paymentL 16 flagL) item87 463 p7 itemOk87) (@leafOk (leftPass book paymentL 16 flagL) item55 1062 p322 itemOk55))) (tagTree (k:=155) (@leafOk (leftPass book paymentL 16 flagL) item99 925 p323 itemOk99) (tagTree (k:=308) (@leafOk (leftPass book paymentL 16 flagL) item91 1 1 itemOk91) (@leafOk (leftPass book paymentL 16 flagL) item94 1079 p24 itemOk94)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item0 463 p7 itemOk0) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item78 463 p7 itemOk78) (@leafOk (leftPass book paymentL 16 flagL) item62 309 p18 itemOk62))) (tagTree (k:=21) (@leafOk (leftPass book paymentL 16 flagL) item61 1086 p333 itemOk61) (tagTree (k:=6) (@leafOk (leftPass book paymentL 16 flagL) item51 309 p18 itemOk51) (@leafOk (leftPass book paymentL 16 flagL) item23 1695 p15 itemOk23)))))
theorem okbranch339 : LeftTag (leftPass book paymentL 16 flagL) branch339 := (tagTree (k:=1821) okbranch325 okbranch338)
theorem okbranch340 : LeftTag (leftPass book paymentL 16 flagL) branch340 := (tagTree (k:=6189) okbranch281 okbranch339)
theorem okbranch403 : LeftTag (leftPass book paymentL 16 flagL) branch403 := (tagTree (k:=464) (tagTree (k:=460) (tagTree (k:=23) (@leafOk (leftPass book paymentL 16 flagL) item68 309 p18 itemOk68) (tagTree (k:=135) (@leafOk (leftPass book paymentL 16 flagL) item52 2138 p341 itemOk52) (@leafOk (leftPass book paymentL 16 flagL) item56 1386 p354 itemOk56))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item1 1079 p24 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item77 1695 p15 itemOk77) (@leafOk (leftPass book paymentL 16 flagL) item6 463 p7 itemOk6)))) (tagTree (k:=28) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item60 463 p7 itemOk60) (tagTree (k:=20) (@leafOk (leftPass book paymentL 16 flagL) item54 1088 p376 itemOk54) (@leafOk (leftPass book paymentL 16 flagL) item44 1693 p393 itemOk44))) (tagTree (k:=124) (@leafOk (leftPass book paymentL 16 flagL) item22 1080 p395 itemOk22) (tagTree (k:=308) (@leafOk (leftPass book paymentL 16 flagL) item67 155 p0 itemOk67) (@leafOk (leftPass book paymentL 16 flagL) item73 1 1 itemOk73)))))
theorem okbranch426 : LeftTag (leftPass book paymentL 16 flagL) branch426 := (tagTree (k:=617) (tagTree (k:=7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item65 463 p238 itemOk65) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item5 463 p7 itemOk5) (@leafOk (leftPass book paymentL 16 flagL) item10 463 p7 itemOk10))) (tagTree (k:=147) (@leafOk (leftPass book paymentL 16 flagL) item47 477 p403 itemOk47) (tagTree (k:=462) (@leafOk (leftPass book paymentL 16 flagL) item66 617 p404 itemOk66) (@leafOk (leftPass book paymentL 16 flagL) item64 1079 p259 itemOk64)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item3 1695 p406 itemOk3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item9 463 p28 itemOk9) (@leafOk (leftPass book paymentL 16 flagL) item18 1 1 itemOk18))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 16 flagL) item43 1079 p408 itemOk43) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item42 1083 p413 itemOk42) (@leafOk (leftPass book paymentL 16 flagL) item51 466 p417 itemOk51)))))
theorem okbranch427 : LeftTag (leftPass book paymentL 16 flagL) branch427 := (tagTree (k:=1078) okbranch403 okbranch426)
theorem okbranch568 : LeftTag (leftPass book paymentL 16 flagL) branch568 := (tagTree (k:=439) (tagTree (k:=131) (tagTree (k:=129) (@leafOk (leftPass book paymentL 16 flagL) item21 5398 p545 itemOk21) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item4 1387 p547 itemOk4) (@leafOk (leftPass book paymentL 16 flagL) item8 155 p0 itemOk8))) (tagTree (k:=6) (@leafOk (leftPass book paymentL 16 flagL) item15 1 1 itemOk15) (tagTree (k:=148) (@leafOk (leftPass book paymentL 16 flagL) item50 155 p0 itemOk50) (@leafOk (leftPass book paymentL 16 flagL) item14 1 1 itemOk14)))) (tagTree (k:=156) (tagTree (k:=153) (@leafOk (leftPass book paymentL 16 flagL) item19 617 p315 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item7 1695 p15 itemOk7) (@leafOk (leftPass book paymentL 16 flagL) item20 2927 p4 itemOk20))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item26 3543 p551 itemOk26) (tagTree (k:=4) (@leafOk (leftPass book paymentL 16 flagL) item37 1080 p556 itemOk37) (@leafOk (leftPass book paymentL 16 flagL) item39 463 p557 itemOk39)))))
theorem okbranch609 : LeftTag (leftPass book paymentL 16 flagL) branch609 := (tagTree (k:=613) (tagTree (k:=606) (tagTree (k:=298) (@leafOk (leftPass book paymentL 16 flagL) item38 465 p559 itemOk38) (tagTree (k:=157) (@leafOk (leftPass book paymentL 16 flagL) item17 1 1 itemOk17) (@leafOk (leftPass book paymentL 16 flagL) item36 1 1 itemOk36))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 16 flagL) item16 1695 p561 itemOk16) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item32 3543 p16 itemOk32) (@leafOk (leftPass book paymentL 16 flagL) item35 4160 p566 itemOk35)))) (tagTree (k:=147) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item34 4159 p568 itemOk34) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item28 4159 p572 itemOk28) (@leafOk (leftPass book paymentL 16 flagL) item31 3547 p593 itemOk31))) (tagTree (k:=154) (tagTree (k:=4) (@leafOk (leftPass book paymentL 16 flagL) item15 1233 p594 itemOk15) (@leafOk (leftPass book paymentL 16 flagL) item33 4005 p597 itemOk33)) (tagTree (k:=317) (@leafOk (leftPass book paymentL 16 flagL) item13 1 1 itemOk13) (@leafOk (leftPass book paymentL 16 flagL) item27 3543 p16 itemOk27)))))
theorem okbranch610 : LeftTag (leftPass book paymentL 16 flagL) branch610 := (tagTree (k:=603) okbranch568 okbranch609)
theorem okbranch611 : LeftTag (leftPass book paymentL 16 flagL) branch611 := (tagTree (k:=1720) okbranch427 okbranch610)
theorem okbranch612 : LeftTag (leftPass book paymentL 16 flagL) branch612 := (tagTree (k:=8784) okbranch340 okbranch611)
theorem okbranch659 : LeftTag (leftPass book paymentL 16 flagL) branch659 := (tagTree (k:=9541) (tagTree (k:=3379) (tagTree (k:=2782) (@leafOk (leftPass book paymentL 16 flagL) item11 617 p404 itemOk11) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item30 463 p7 itemOk30) (@leafOk (leftPass book paymentL 16 flagL) item29 465 p309 itemOk29))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item96 6007 p5 itemOk96) (tagTree (k:=6159) (@leafOk (leftPass book paymentL 16 flagL) item97 7854 p14 itemOk97) (@leafOk (leftPass book paymentL 16 flagL) item95 1079 p24 itemOk95)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item92 1079 p24 itemOk92) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item91 463 p7 itemOk91) (@leafOk (leftPass book paymentL 16 flagL) item82 463 p7 itemOk82))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item88 1233 p117 itemOk88) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item75 2320 p621 itemOk75) (@leafOk (leftPass book paymentL 16 flagL) item61 3551 p643 itemOk61)))))
theorem okbranch758 : LeftTag (leftPass book paymentL 16 flagL) branch758 := (tagTree (k:=13) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item73 2319 p649 itemOk73) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item58 2928 p653 itemOk58) (@leafOk (leftPass book paymentL 16 flagL) item71 2924 p674 itemOk71))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item70 1093 p687 itemOk70) (tagTree (k:=7) (@leafOk (leftPass book paymentL 16 flagL) item79 2312 p695 itemOk79) (@leafOk (leftPass book paymentL 16 flagL) item63 763 p698 itemOk63)))) (tagTree (k:=8) (tagTree (k:=6) (@leafOk (leftPass book paymentL 16 flagL) item74 1079 p705 itemOk74) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item57 1387 p707 itemOk57) (@leafOk (leftPass book paymentL 16 flagL) item53 1079 p709 itemOk53))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item25 4161 p719 itemOk25) (tagTree (k:=589) (@leafOk (leftPass book paymentL 16 flagL) item24 4163 p741 itemOk24) (@leafOk (leftPass book paymentL 16 flagL) item89 463 p7 itemOk89)))))
theorem okbranch759 : LeftTag (leftPass book paymentL 16 flagL) branch759 := (tagTree (k:=9547) okbranch659 okbranch758)
theorem okbranch773 : LeftTag (leftPass book paymentL 16 flagL) branch773 := (tagTree (k:=615) (tagTree (k:=178) (tagTree (k:=4) (@leafOk (leftPass book paymentL 16 flagL) item84 463 p7 itemOk84) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item72 2617 p749 itemOk72) (@leafOk (leftPass book paymentL 16 flagL) item55 2313 p753 itemOk55))) (tagTree (k:=435) (@leafOk (leftPass book paymentL 16 flagL) item45 925 p754 itemOk45) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item98 463 p7 itemOk98) (@leafOk (leftPass book paymentL 16 flagL) item93 463 p7 itemOk93)))) (tagTree (k:=614) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item2 1079 p24 itemOk2) (tagTree (k:=155) (@leafOk (leftPass book paymentL 16 flagL) item83 463 p7 itemOk83) (@leafOk (leftPass book paymentL 16 flagL) item85 309 p1 itemOk85))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item100 463 p7 itemOk100) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item101 463 p28 itemOk101) (@leafOk (leftPass book paymentL 16 flagL) item87 463 p7 itemOk87)))))
theorem okbranch791 : LeftTag (leftPass book paymentL 16 flagL) branch791 := (tagTree (k:=638) (tagTree (k:=612) (tagTree (k:=149) (@leafOk (leftPass book paymentL 16 flagL) item68 1078 p755 itemOk68) (tagTree (k:=6) (@leafOk (leftPass book paymentL 16 flagL) item99 925 p323 itemOk99) (@leafOk (leftPass book paymentL 16 flagL) item63 931 p758 itemOk63))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item94 1079 p24 itemOk94) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item0 463 p7 itemOk0) (@leafOk (leftPass book paymentL 16 flagL) item78 463 p7 itemOk78)))) (tagTree (k:=591) (tagTree (k:=6) (@leafOk (leftPass book paymentL 16 flagL) item49 463 p7 itemOk49) (tagTree (k:=128) (@leafOk (leftPass book paymentL 16 flagL) item23 1695 p15 itemOk23) (@leafOk (leftPass book paymentL 16 flagL) item56 1541 p771 itemOk56))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item1 1079 p24 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item77 1695 p15 itemOk77) (@leafOk (leftPass book paymentL 16 flagL) item6 463 p7 itemOk6)))))
theorem okbranch792 : LeftTag (leftPass book paymentL 16 flagL) branch792 := (tagTree (k:=1235) okbranch773 okbranch791)
theorem okbranch793 : LeftTag (leftPass book paymentL 16 flagL) branch793 := (tagTree (k:=10159) okbranch759 okbranch792)
theorem okbranch931 : LeftTag (leftPass book paymentL 16 flagL) branch931 := (tagTree (k:=460) (tagTree (k:=158) (tagTree (k:=3) (@leafOk (leftPass book paymentL 16 flagL) item60 463 p7 itemOk60) (tagTree (k:=25) (@leafOk (leftPass book paymentL 16 flagL) item54 1087 p785 itemOk54) (@leafOk (leftPass book paymentL 16 flagL) item22 1080 p788 itemOk22))) (tagTree (k:=18) (@leafOk (leftPass book paymentL 16 flagL) item52 1539 p794 itemOk52) (tagTree (k:=130) (@leafOk (leftPass book paymentL 16 flagL) item44 1539 p806 itemOk44) (@leafOk (leftPass book paymentL 16 flagL) item67 1 1 itemOk67)))) (tagTree (k:=156) (tagTree (k:=154) (@leafOk (leftPass book paymentL 16 flagL) item73 1 1 itemOk73) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item65 463 p7 itemOk65) (@leafOk (leftPass book paymentL 16 flagL) item5 463 p7 itemOk5))) (tagTree (k:=5) (@leafOk (leftPass book paymentL 16 flagL) item10 463 p7 itemOk10) (tagTree (k:=178) (@leafOk (leftPass book paymentL 16 flagL) item47 477 p809 itemOk47) (@leafOk (leftPass book paymentL 16 flagL) item21 5855 p908 itemOk21)))))
theorem okbranch942 : LeftTag (leftPass book paymentL 16 flagL) branch942 := (tagTree (k:=10) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item64 1079 p259 itemOk64) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item3 1695 p406 itemOk3) (@leafOk (leftPass book paymentL 16 flagL) item9 463 p28 itemOk9))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item18 1 1 itemOk18) (tagTree (k:=3) (@leafOk (leftPass book paymentL 16 flagL) item43 1079 p408 itemOk43) (@leafOk (leftPass book paymentL 16 flagL) item42 1083 p914 itemOk42)))) (tagTree (k:=146) (tagTree (k:=144) (@leafOk (leftPass book paymentL 16 flagL) item51 467 p918 itemOk51) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item66 1 1 itemOk66) (@leafOk (leftPass book paymentL 16 flagL) item4 1387 p547 itemOk4))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item8 155 p0 itemOk8) (tagTree (k:=6) (@leafOk (leftPass book paymentL 16 flagL) item15 1 1 itemOk15) (@leafOk (leftPass book paymentL 16 flagL) item48 6 p373 itemOk48)))))
theorem okbranch943 : LeftTag (leftPass book paymentL 16 flagL) branch943 := (tagTree (k:=1230) okbranch931 okbranch942)
theorem okbranch953 : LeftTag (leftPass book paymentL 16 flagL) branch953 := (tagTree (k:=310) (tagTree (k:=307) (tagTree (k:=6) (@leafOk (leftPass book paymentL 16 flagL) item14 1 1 itemOk14) (tagTree (k:=148) (@leafOk (leftPass book paymentL 16 flagL) item50 1 1 itemOk50) (@leafOk (leftPass book paymentL 16 flagL) item19 617 p569 itemOk19))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item7 1695 p15 itemOk7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item16 2311 p921 itemOk16) (@leafOk (leftPass book paymentL 16 flagL) item20 2927 p4 itemOk20)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item41 1 1 itemOk41) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item36 463 p28 itemOk36) (@leafOk (leftPass book paymentL 16 flagL) item40 6 p831 itemOk40))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item37 1078 p924 itemOk37) (tagTree (k:=3) (@leafOk (leftPass book paymentL 16 flagL) item39 463 p927 itemOk39) (@leafOk (leftPass book paymentL 16 flagL) item38 465 p309 itemOk38)))))
theorem okbranch964 : LeftTag (leftPass book paymentL 16 flagL) branch964 := (tagTree (k:=462) (tagTree (k:=313) (tagTree (k:=310) (@leafOk (leftPass book paymentL 16 flagL) item17 1 1 itemOk17) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item26 2927 p4 itemOk26) (@leafOk (leftPass book paymentL 16 flagL) item32 3543 p16 itemOk32))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item35 4160 p566 itemOk35) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item34 4159 p568 itemOk34) (@leafOk (leftPass book paymentL 16 flagL) item31 3548 p934 itemOk31)))) (tagTree (k:=162) (tagTree (k:=4) (@leafOk (leftPass book paymentL 16 flagL) item15 1233 p594 itemOk15) (tagTree (k:=150) (@leafOk (leftPass book paymentL 16 flagL) item33 4005 p597 itemOk33) (@leafOk (leftPass book paymentL 16 flagL) item12 1 1 itemOk12))) (tagTree (k:=608) (tagTree (k:=309) (@leafOk (leftPass book paymentL 16 flagL) item28 3851 p937 itemOk28) (@leafOk (leftPass book paymentL 16 flagL) item27 3543 p16 itemOk27)) (tagTree (k:=2782) (@leafOk (leftPass book paymentL 16 flagL) item11 617 p404 itemOk11) (@leafOk (leftPass book paymentL 16 flagL) item30 463 p7 itemOk30)))))
theorem okbranch965 : LeftTag (leftPass book paymentL 16 flagL) branch965 := (tagTree (k:=616) okbranch953 okbranch964)
theorem okbranch966 : LeftTag (leftPass book paymentL 16 flagL) branch966 := (tagTree (k:=1541) okbranch943 okbranch965)
theorem okbranch967 : LeftTag (leftPass book paymentL 16 flagL) branch967 := (tagTree (k:=12627) okbranch793 okbranch966)
theorem okbranch968 : LeftTag (leftPass book paymentL 16 flagL) branch968 := (tagTree (k:=12637) okbranch612 okbranch967)
theorem okbranch969 : LeftTag (leftPass book paymentL 16 flagL) branch969 := (tagTree (k:=6760) (tagTree (k:=6756) (tagTree (k:=596) (@leafOk (leftPass book paymentL 16 flagL) item29 465 p309 itemOk29) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item96 6007 p5 itemOk96) (@leafOk (leftPass book paymentL 16 flagL) item97 7854 p14 itemOk97))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item95 1079 p24 itemOk95) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item92 1079 p24 itemOk92) (@leafOk (leftPass book paymentL 16 flagL) item91 463 p7 itemOk91)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item82 463 p7 itemOk82) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item88 1233 p117 itemOk88) (@leafOk (leftPass book paymentL 16 flagL) item75 2320 p621 itemOk75))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item61 3551 p643 itemOk61) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item73 2319 p649 itemOk73) (@leafOk (leftPass book paymentL 16 flagL) item58 2928 p653 itemOk58)))))
theorem okbranch1018 : LeftTag (leftPass book paymentL 16 flagL) branch1018 := (tagTree (k:=18) (tagTree (k:=9) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item71 2924 p948 itemOk71) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item70 1093 p960 itemOk70) (@leafOk (leftPass book paymentL 16 flagL) item79 2312 p695 itemOk79))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item63 763 p962 itemOk63) (tagTree (k:=6) (@leafOk (leftPass book paymentL 16 flagL) item74 1079 p705 itemOk74) (@leafOk (leftPass book paymentL 16 flagL) item57 1695 p964 itemOk57)))) (tagTree (k:=591) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item53 1079 p24 itemOk53) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item25 4161 p972 itemOk25) (@leafOk (leftPass book paymentL 16 flagL) item24 4163 p985 itemOk24))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item89 463 p7 itemOk89) (tagTree (k:=4) (@leafOk (leftPass book paymentL 16 flagL) item84 463 p7 itemOk84) (@leafOk (leftPass book paymentL 16 flagL) item72 2617 p749 itemOk72)))))
theorem okbranch1019 : LeftTag (leftPass book paymentL 16 flagL) branch1019 := (tagTree (k:=6766) okbranch969 okbranch1018)
theorem okbranch1028 : LeftTag (leftPass book paymentL 16 flagL) branch1028 := (tagTree (k:=766) (tagTree (k:=610) (tagTree (k:=608) (@leafOk (leftPass book paymentL 16 flagL) item55 2313 p990 itemOk55) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item98 463 p7 itemOk98) (@leafOk (leftPass book paymentL 16 flagL) item93 463 p7 itemOk93))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item2 1079 p24 itemOk2) (tagTree (k:=24) (@leafOk (leftPass book paymentL 16 flagL) item83 463 p7 itemOk83) (@leafOk (leftPass book paymentL 16 flagL) item45 772 p993 itemOk45)))) (tagTree (k:=461) (tagTree (k:=458) (@leafOk (leftPass book paymentL 16 flagL) item85 309 p1 itemOk85) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item100 463 p7 itemOk100) (@leafOk (leftPass book paymentL 16 flagL) item101 463 p28 itemOk101))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 16 flagL) item87 463 p7 itemOk87) (tagTree (k:=149) (@leafOk (leftPass book paymentL 16 flagL) item68 1078 p755 itemOk68) (@leafOk (leftPass book paymentL 16 flagL) item99 925 p323 itemOk99)))))
theorem okbranch1047 : LeftTag (leftPass book paymentL 16 flagL) branch1047 := (tagTree (k:=617) (tagTree (k:=459) (tagTree (k:=457) (@leafOk (leftPass book paymentL 16 flagL) item63 931 p758 itemOk63) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item94 1079 p24 itemOk94) (@leafOk (leftPass book paymentL 16 flagL) item0 463 p7 itemOk0))) (tagTree (k:=24) (@leafOk (leftPass book paymentL 16 flagL) item78 463 p7 itemOk78) (tagTree (k:=6) (@leafOk (leftPass book paymentL 16 flagL) item49 463 p7 itemOk49) (@leafOk (leftPass book paymentL 16 flagL) item23 1695 p15 itemOk23)))) (tagTree (k:=460) (tagTree (k:=457) (@leafOk (leftPass book paymentL 16 flagL) item56 1541 p1004 itemOk56) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item1 1079 p24 itemOk1) (@leafOk (leftPass book paymentL 16 flagL) item77 1695 p15 itemOk77))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item6 463 p7 itemOk6) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item60 463 p7 itemOk60) (@leafOk (leftPass book paymentL 16 flagL) item54 1089 p1011 itemOk54)))))
theorem okbranch1048 : LeftTag (leftPass book paymentL 16 flagL) branch1048 := (tagTree (k:=1385) okbranch1028 okbranch1047)
theorem okbranch1049 : LeftTag (leftPass book paymentL 16 flagL) branch1049 := (tagTree (k:=7381) okbranch1019 okbranch1048)
theorem okbranch1144 : LeftTag (leftPass book paymentL 16 flagL) branch1144 := (tagTree (k:=593) (tagTree (k:=284) (tagTree (k:=6) (@leafOk (leftPass book paymentL 16 flagL) item44 1693 p1023 itemOk44) (tagTree (k:=130) (@leafOk (leftPass book paymentL 16 flagL) item22 1080 p788 itemOk22) (@leafOk (leftPass book paymentL 16 flagL) item52 1539 p1028 itemOk52))) (tagTree (k:=154) (@leafOk (leftPass book paymentL 16 flagL) item67 1 1 itemOk67) (tagTree (k:=154) (@leafOk (leftPass book paymentL 16 flagL) item73 1 1 itemOk73) (@leafOk (leftPass book paymentL 16 flagL) item65 463 p7 itemOk65)))) (tagTree (k:=184) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item5 463 p7 itemOk5) (tagTree (k:=5) (@leafOk (leftPass book paymentL 16 flagL) item10 463 p7 itemOk10) (@leafOk (leftPass book paymentL 16 flagL) item47 477 p809 itemOk47))) (tagTree (k:=431) (@leafOk (leftPass book paymentL 16 flagL) item21 5855 p1105 itemOk21) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item64 1079 p259 itemOk64) (@leafOk (leftPass book paymentL 16 flagL) item3 1695 p406 itemOk3)))))
theorem okbranch1152 : LeftTag (leftPass book paymentL 16 flagL) branch1152 := (tagTree (k:=153) (tagTree (k:=6) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item9 463 p28 itemOk9) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item18 1 1 itemOk18) (@leafOk (leftPass book paymentL 16 flagL) item43 1079 p408 itemOk43))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item42 1083 p1108 itemOk42) (tagTree (k:=144) (@leafOk (leftPass book paymentL 16 flagL) item51 466 p1112 itemOk51) (@leafOk (leftPass book paymentL 16 flagL) item66 1 1 itemOk66)))) (tagTree (k:=8) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item4 1387 p547 itemOk4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item8 155 p0 itemOk8) (@leafOk (leftPass book paymentL 16 flagL) item15 1 1 itemOk15))) (tagTree (k:=148) (@leafOk (leftPass book paymentL 16 flagL) item48 6 p373 itemOk48) (tagTree (k:=6) (@leafOk (leftPass book paymentL 16 flagL) item14 1 1 itemOk14) (@leafOk (leftPass book paymentL 16 flagL) item50 1 1 itemOk50)))))
theorem okbranch1153 : LeftTag (leftPass book paymentL 16 flagL) branch1153 := (tagTree (k:=1210) okbranch1144 okbranch1152)
theorem okbranch1154 : LeftTag (leftPass book paymentL 16 flagL) branch1154 := (tagTree (k:=161) (tagTree (k:=156) (tagTree (k:=153) (@leafOk (leftPass book paymentL 16 flagL) item19 617 p315 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item7 1695 p15 itemOk7) (@leafOk (leftPass book paymentL 16 flagL) item20 2927 p4 itemOk20))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item41 1 1 itemOk41) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item36 463 p28 itemOk36) (@leafOk (leftPass book paymentL 16 flagL) item37 1078 p924 itemOk37)))) (tagTree (k:=301) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item39 463 p927 itemOk39) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item40 2 p64 itemOk40) (@leafOk (leftPass book paymentL 16 flagL) item38 465 p309 itemOk38))) (tagTree (k:=308) (@leafOk (leftPass book paymentL 16 flagL) item17 1 1 itemOk17) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item16 1695 p561 itemOk16) (@leafOk (leftPass book paymentL 16 flagL) item26 2927 p4 itemOk26)))))
theorem okbranch1155 : LeftTag (leftPass book paymentL 16 flagL) branch1155 := (tagTree (k:=305) (tagTree (k:=5) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item32 3543 p16 itemOk32) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item35 4160 p566 itemOk35) (@leafOk (leftPass book paymentL 16 flagL) item34 4159 p568 itemOk34))) (tagTree (k:=146) (@leafOk (leftPass book paymentL 16 flagL) item31 3548 p934 itemOk31) (tagTree (k:=4) (@leafOk (leftPass book paymentL 16 flagL) item15 1233 p594 itemOk15) (@leafOk (leftPass book paymentL 16 flagL) item33 4005 p597 itemOk33)))) (tagTree (k:=616) (tagTree (k:=8) (@leafOk (leftPass book paymentL 16 flagL) item12 1 1 itemOk12) (tagTree (k:=309) (@leafOk (leftPass book paymentL 16 flagL) item28 3851 p937 itemOk28) (@leafOk (leftPass book paymentL 16 flagL) item27 3543 p16 itemOk27))) (tagTree (k:=2783) (tagTree (k:=2782) (@leafOk (leftPass book paymentL 16 flagL) item11 617 p404 itemOk11) (@leafOk (leftPass book paymentL 16 flagL) item30 463 p7 itemOk30)) (tagTree (k:=596) (@leafOk (leftPass book paymentL 16 flagL) item29 465 p309 itemOk29) (@leafOk (leftPass book paymentL 16 flagL) item96 6007 p5 itemOk96)))))
theorem okbranch1156 : LeftTag (leftPass book paymentL 16 flagL) branch1156 := (tagTree (k:=773) okbranch1154 okbranch1155)
theorem okbranch1157 : LeftTag (leftPass book paymentL 16 flagL) branch1157 := (tagTree (k:=1673) okbranch1153 okbranch1156)
theorem okbranch1158 : LeftTag (leftPass book paymentL 16 flagL) branch1158 := (tagTree (k:=9866) okbranch1049 okbranch1157)
theorem okbranch1201 : LeftTag (leftPass book paymentL 16 flagL) branch1201 := (tagTree (k:=5550) (tagTree (k:=5547) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item97 7854 p14 itemOk97) (tagTree (k:=5545) (@leafOk (leftPass book paymentL 16 flagL) item92 7239 p17 itemOk92) (@leafOk (leftPass book paymentL 16 flagL) item90 771 p706 itemOk90))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item82 1079 p24 itemOk82) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item88 2311 p1113 itemOk88) (@leafOk (leftPass book paymentL 16 flagL) item75 2937 p1144 itemOk75)))) (tagTree (k:=4) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item61 1695 p104 itemOk61) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item58 3544 p1148 itemOk58) (@leafOk (leftPass book paymentL 16 flagL) item71 3547 p1152 itemOk71))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item69 463 p7 itemOk69) (tagTree (k:=7) (@leafOk (leftPass book paymentL 16 flagL) item80 466 p261 itemOk80) (@leafOk (leftPass book paymentL 16 flagL) item63 3540 p1154 itemOk63)))))
theorem okbranch1233 : LeftTag (leftPass book paymentL 16 flagL) branch1233 := (tagTree (k:=596) (tagTree (k:=7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item70 1378 p1162 itemOk70) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item76 1079 p1163 itemOk76) (@leafOk (leftPass book paymentL 16 flagL) item74 1390 p1169 itemOk74))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item59 463 p7 itemOk59) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item53 1695 p15 itemOk53) (@leafOk (leftPass book paymentL 16 flagL) item46 467 p1171 itemOk46)))) (tagTree (k:=27) (tagTree (k:=3) (@leafOk (leftPass book paymentL 16 flagL) item95 1079 p24 itemOk95) (tagTree (k:=9) (@leafOk (leftPass book paymentL 16 flagL) item89 1079 p259 itemOk89) (@leafOk (leftPass book paymentL 16 flagL) item79 2312 p278 itemOk79))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item57 1695 p15 itemOk57) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item25 4161 p1178 itemOk25) (@leafOk (leftPass book paymentL 16 flagL) item24 4163 p1185 itemOk24)))))
theorem okbranch1234 : LeftTag (leftPass book paymentL 16 flagL) branch1234 := (tagTree (k:=5563) okbranch1201 okbranch1233)
theorem okbranch1235 : LeftTag (leftPass book paymentL 16 flagL) branch1235 := (tagTree (k:=1078) (tagTree (k:=1072) (tagTree (k:=458) (@leafOk (leftPass book paymentL 16 flagL) item73 925 p8 itemOk73) (tagTree (k:=613) (@leafOk (leftPass book paymentL 16 flagL) item84 463 p7 itemOk84) (@leafOk (leftPass book paymentL 16 flagL) item98 463 p7 itemOk98))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item93 463 p7 itemOk93) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item2 1079 p316 itemOk2) (@leafOk (leftPass book paymentL 16 flagL) item83 463 p7 itemOk83)))) (tagTree (k:=609) (tagTree (k:=20) (@leafOk (leftPass book paymentL 16 flagL) item72 1847 p320 itemOk72) (tagTree (k:=131) (@leafOk (leftPass book paymentL 16 flagL) item45 1080 p321 itemOk45) (@leafOk (leftPass book paymentL 16 flagL) item86 155 p0 itemOk86))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item100 463 p7 itemOk100) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item101 463 p28 itemOk101) (@leafOk (leftPass book paymentL 16 flagL) item87 463 p7 itemOk87)))))
theorem okbranch1239 : LeftTag (leftPass book paymentL 16 flagL) branch1239 := (tagTree (k:=594) (tagTree (k:=591) (tagTree (k:=128) (@leafOk (leftPass book paymentL 16 flagL) item55 1062 p322 itemOk55) (tagTree (k:=155) (@leafOk (leftPass book paymentL 16 flagL) item99 925 p323 itemOk99) (@leafOk (leftPass book paymentL 16 flagL) item91 1 1 itemOk91))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item94 1079 p24 itemOk94) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item0 463 p7 itemOk0) (@leafOk (leftPass book paymentL 16 flagL) item78 463 p7 itemOk78)))) (tagTree (k:=29) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item62 309 p18 itemOk62) (tagTree (k:=21) (@leafOk (leftPass book paymentL 16 flagL) item61 1086 p333 itemOk61) (@leafOk (leftPass book paymentL 16 flagL) item51 309 p18 itemOk51))) (tagTree (k:=148) (tagTree (k:=125) (@leafOk (leftPass book paymentL 16 flagL) item23 1695 p15 itemOk23) (@leafOk (leftPass book paymentL 16 flagL) item68 309 p18 itemOk68)) (tagTree (k:=135) (@leafOk (leftPass book paymentL 16 flagL) item52 2138 p1188 itemOk52) (@leafOk (leftPass book paymentL 16 flagL) item56 1386 p354 itemOk56)))))
theorem okbranch1240 : LeftTag (leftPass book paymentL 16 flagL) branch1240 := (tagTree (k:=1714) okbranch1235 okbranch1239)
theorem okbranch1241 : LeftTag (leftPass book paymentL 16 flagL) branch1241 := (tagTree (k:=6321) okbranch1234 okbranch1240)
theorem okbranch1262 : LeftTag (leftPass book paymentL 16 flagL) branch1262 := (tagTree (k:=32) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item1 1079 p24 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item77 1695 p15 itemOk77) (@leafOk (leftPass book paymentL 16 flagL) item6 463 p7 itemOk6))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item60 463 p7 itemOk60) (tagTree (k:=20) (@leafOk (leftPass book paymentL 16 flagL) item54 1088 p1195 itemOk54) (@leafOk (leftPass book paymentL 16 flagL) item44 1693 p1205 itemOk44)))) (tagTree (k:=586) (tagTree (k:=124) (@leafOk (leftPass book paymentL 16 flagL) item22 1080 p1208 itemOk22) (tagTree (k:=308) (@leafOk (leftPass book paymentL 16 flagL) item67 155 p0 itemOk67) (@leafOk (leftPass book paymentL 16 flagL) item73 1 1 itemOk73))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item65 463 p238 itemOk65) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item5 463 p7 itemOk5) (@leafOk (leftPass book paymentL 16 flagL) item10 463 p7 itemOk10)))))
theorem okbranch1365 : LeftTag (leftPass book paymentL 16 flagL) branch1365 := (tagTree (k:=614) (tagTree (k:=610) (tagTree (k:=147) (@leafOk (leftPass book paymentL 16 flagL) item47 477 p403 itemOk47) (tagTree (k:=462) (@leafOk (leftPass book paymentL 16 flagL) item66 617 p404 itemOk66) (@leafOk (leftPass book paymentL 16 flagL) item64 1079 p259 itemOk64))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item3 1695 p406 itemOk3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item9 463 p28 itemOk9) (@leafOk (leftPass book paymentL 16 flagL) item18 1 1 itemOk18)))) (tagTree (k:=21) (tagTree (k:=3) (@leafOk (leftPass book paymentL 16 flagL) item43 1079 p408 itemOk43) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item42 1083 p413 itemOk42) (@leafOk (leftPass book paymentL 16 flagL) item51 466 p417 itemOk51))) (tagTree (k:=129) (@leafOk (leftPass book paymentL 16 flagL) item21 5398 p1310 itemOk21) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item4 1387 p547 itemOk4) (@leafOk (leftPass book paymentL 16 flagL) item8 155 p0 itemOk8)))))
theorem okbranch1366 : LeftTag (leftPass book paymentL 16 flagL) branch1366 := (tagTree (k:=625) okbranch1262 okbranch1365)
theorem okbranch1367 : LeftTag (leftPass book paymentL 16 flagL) branch1367 := (tagTree (k:=464) (tagTree (k:=308) (tagTree (k:=6) (@leafOk (leftPass book paymentL 16 flagL) item15 1 1 itemOk15) (tagTree (k:=148) (@leafOk (leftPass book paymentL 16 flagL) item50 155 p0 itemOk50) (@leafOk (leftPass book paymentL 16 flagL) item14 1 1 itemOk14))) (tagTree (k:=153) (@leafOk (leftPass book paymentL 16 flagL) item19 617 p315 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item7 1695 p15 itemOk7) (@leafOk (leftPass book paymentL 16 flagL) item20 2927 p4 itemOk20)))) (tagTree (k:=8) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item26 3543 p551 itemOk26) (tagTree (k:=4) (@leafOk (leftPass book paymentL 16 flagL) item37 1080 p556 itemOk37) (@leafOk (leftPass book paymentL 16 flagL) item39 463 p557 itemOk39))) (tagTree (k:=298) (@leafOk (leftPass book paymentL 16 flagL) item38 465 p559 itemOk38) (tagTree (k:=157) (@leafOk (leftPass book paymentL 16 flagL) item17 1 1 itemOk17) (@leafOk (leftPass book paymentL 16 flagL) item36 1 1 itemOk36)))))
theorem okbranch1368 : LeftTag (leftPass book paymentL 16 flagL) branch1368 := (tagTree (k:=154) (tagTree (k:=7) (tagTree (k:=3) (@leafOk (leftPass book paymentL 16 flagL) item16 1695 p561 itemOk16) (tagTree (k:=2) (@leafOk (leftPass book paymentL 16 flagL) item32 3543 p16 itemOk32) (@leafOk (leftPass book paymentL 16 flagL) item35 4160 p566 itemOk35))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item34 4159 p568 itemOk34) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item28 4159 p572 itemOk28) (@leafOk (leftPass book paymentL 16 flagL) item31 3547 p593 itemOk31)))) (tagTree (k:=471) (tagTree (k:=4) (@leafOk (leftPass book paymentL 16 flagL) item15 1233 p594 itemOk15) (tagTree (k:=150) (@leafOk (leftPass book paymentL 16 flagL) item33 4005 p597 itemOk33) (@leafOk (leftPass book paymentL 16 flagL) item13 1 1 itemOk13))) (tagTree (k:=3081) (tagTree (k:=299) (@leafOk (leftPass book paymentL 16 flagL) item27 3543 p16 itemOk27) (@leafOk (leftPass book paymentL 16 flagL) item11 617 p404 itemOk11)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 16 flagL) item30 463 p7 itemOk30) (@leafOk (leftPass book paymentL 16 flagL) item29 465 p309 itemOk29)))))
theorem okbranch1369 : LeftTag (leftPass book paymentL 16 flagL) branch1369 := (tagTree (k:=1078) okbranch1367 okbranch1368)
theorem okbranch1370 : LeftTag (leftPass book paymentL 16 flagL) branch1370 := (tagTree (k:=1391) okbranch1366 okbranch1369)
theorem okbranch1371 : LeftTag (leftPass book paymentL 16 flagL) branch1371 := (tagTree (k:=9243) okbranch1241 okbranch1370)
theorem okbranch1372 : LeftTag (leftPass book paymentL 16 flagL) branch1372 := (tagTree (k:=16613) okbranch1158 okbranch1371)
theorem okbranch1373 : LeftTag (leftPass book paymentL 16 flagL) branch1373 := (tagTree (k:=31436) okbranch968 okbranch1372)
theorem okforest : LeftTag (leftPass book paymentL 16 flagL) forest := (tagShift (k:=76) okbranch1373)
theorem side0to4 : RegionTag forest book 16 flagR c1603 0 4 := ⟨by decide +kernel⟩
theorem side4to6 : RegionTag forest book 16 flagR c1603 4 2 := ⟨by decide +kernel⟩
theorem side6to10 : RegionTag forest book 16 flagR c1603 6 4 := ⟨by decide +kernel⟩
theorem side4to10 : RegionTag forest book 16 flagR c1603 4 6 := tagJoin side4to6 side6to10
theorem side0to10 : RegionTag forest book 16 flagR c1603 0 10 := tagJoin side0to4 side4to10
theorem side10to14 : RegionTag forest book 16 flagR c1603 10 4 := ⟨by decide +kernel⟩
theorem side14to16 : RegionTag forest book 16 flagR c1603 14 2 := ⟨by decide +kernel⟩
theorem side16to20 : RegionTag forest book 16 flagR c1603 16 4 := ⟨by decide +kernel⟩
theorem side14to20 : RegionTag forest book 16 flagR c1603 14 6 := tagJoin side14to16 side16to20
theorem side10to20 : RegionTag forest book 16 flagR c1603 10 10 := tagJoin side10to14 side14to20
theorem side0to20 : RegionTag forest book 16 flagR c1603 0 20 := tagJoin side0to10 side10to20
theorem side20to24 : RegionTag forest book 16 flagR c1603 20 4 := ⟨by decide +kernel⟩
theorem side24to26 : RegionTag forest book 16 flagR c1603 24 2 := ⟨by decide +kernel⟩
theorem side26to30 : RegionTag forest book 16 flagR c1603 26 4 := ⟨by decide +kernel⟩
theorem side24to30 : RegionTag forest book 16 flagR c1603 24 6 := tagJoin side24to26 side26to30
theorem side20to30 : RegionTag forest book 16 flagR c1603 20 10 := tagJoin side20to24 side24to30
theorem side30to32 : RegionTag forest book 16 flagR c1603 30 2 := ⟨by decide +kernel⟩
theorem side32to36 : RegionTag forest book 16 flagR c1603 32 4 := ⟨by decide +kernel⟩
theorem side30to36 : RegionTag forest book 16 flagR c1603 30 6 := tagJoin side30to32 side32to36
theorem side36to38 : RegionTag forest book 16 flagR c1603 36 2 := ⟨by decide +kernel⟩
theorem side38to42 : RegionTag forest book 16 flagR c1603 38 4 := ⟨by decide +kernel⟩
theorem side36to42 : RegionTag forest book 16 flagR c1603 36 6 := tagJoin side36to38 side38to42
theorem side30to42 : RegionTag forest book 16 flagR c1603 30 12 := tagJoin side30to36 side36to42
theorem side20to42 : RegionTag forest book 16 flagR c1603 20 22 := tagJoin side20to30 side30to42
theorem side0to42 : RegionTag forest book 16 flagR c1603 0 42 := tagJoin side0to20 side20to42
theorem side42to46 : RegionTag forest book 16 flagR c1603 42 4 := ⟨by decide +kernel⟩
theorem side46to48 : RegionTag forest book 16 flagR c1603 46 2 := ⟨by decide +kernel⟩
theorem side48to52 : RegionTag forest book 16 flagR c1603 48 4 := ⟨by decide +kernel⟩
theorem side46to52 : RegionTag forest book 16 flagR c1603 46 6 := tagJoin side46to48 side48to52
theorem side42to52 : RegionTag forest book 16 flagR c1603 42 10 := tagJoin side42to46 side46to52
theorem side52to56 : RegionTag forest book 16 flagR c1603 52 4 := ⟨by decide +kernel⟩
theorem side56to58 : RegionTag forest book 16 flagR c1603 56 2 := ⟨by decide +kernel⟩
theorem side58to62 : RegionTag forest book 16 flagR c1603 58 4 := ⟨by decide +kernel⟩
theorem side56to62 : RegionTag forest book 16 flagR c1603 56 6 := tagJoin side56to58 side58to62
theorem side52to62 : RegionTag forest book 16 flagR c1603 52 10 := tagJoin side52to56 side56to62
theorem side42to62 : RegionTag forest book 16 flagR c1603 42 20 := tagJoin side42to52 side52to62
theorem side62to66 : RegionTag forest book 16 flagR c1603 62 4 := ⟨by decide +kernel⟩
theorem side66to68 : RegionTag forest book 16 flagR c1603 66 2 := ⟨by decide +kernel⟩
theorem side68to72 : RegionTag forest book 16 flagR c1603 68 4 := ⟨by decide +kernel⟩
theorem side66to72 : RegionTag forest book 16 flagR c1603 66 6 := tagJoin side66to68 side68to72
theorem side62to72 : RegionTag forest book 16 flagR c1603 62 10 := tagJoin side62to66 side66to72
theorem side72to74 : RegionTag forest book 16 flagR c1603 72 2 := ⟨by decide +kernel⟩
theorem side74to78 : RegionTag forest book 16 flagR c1603 74 4 := ⟨by decide +kernel⟩
theorem side72to78 : RegionTag forest book 16 flagR c1603 72 6 := tagJoin side72to74 side74to78
theorem side78to80 : RegionTag forest book 16 flagR c1603 78 2 := ⟨by decide +kernel⟩
theorem side80to84 : RegionTag forest book 16 flagR c1603 80 4 := ⟨by decide +kernel⟩
theorem side78to84 : RegionTag forest book 16 flagR c1603 78 6 := tagJoin side78to80 side80to84
theorem side72to84 : RegionTag forest book 16 flagR c1603 72 12 := tagJoin side72to78 side78to84
theorem side62to84 : RegionTag forest book 16 flagR c1603 62 22 := tagJoin side62to72 side72to84
theorem side42to84 : RegionTag forest book 16 flagR c1603 42 42 := tagJoin side42to62 side62to84
theorem side0to84 : RegionTag forest book 16 flagR c1603 0 84 := tagJoin side0to42 side42to84
theorem side84to88 : RegionTag forest book 16 flagR c1603 84 4 := ⟨by decide +kernel⟩
theorem side88to90 : RegionTag forest book 16 flagR c1603 88 2 := ⟨by decide +kernel⟩
theorem side90to94 : RegionTag forest book 16 flagR c1603 90 4 := ⟨by decide +kernel⟩
theorem side88to94 : RegionTag forest book 16 flagR c1603 88 6 := tagJoin side88to90 side90to94
theorem side84to94 : RegionTag forest book 16 flagR c1603 84 10 := tagJoin side84to88 side88to94
theorem side94to98 : RegionTag forest book 16 flagR c1603 94 4 := ⟨by decide +kernel⟩
theorem side98to100 : RegionTag forest book 16 flagR c1603 98 2 := ⟨by decide +kernel⟩
theorem side100to104 : RegionTag forest book 16 flagR c1603 100 4 := ⟨by decide +kernel⟩
theorem side98to104 : RegionTag forest book 16 flagR c1603 98 6 := tagJoin side98to100 side100to104
theorem side94to104 : RegionTag forest book 16 flagR c1603 94 10 := tagJoin side94to98 side98to104
theorem side84to104 : RegionTag forest book 16 flagR c1603 84 20 := tagJoin side84to94 side94to104
theorem side104to108 : RegionTag forest book 16 flagR c1603 104 4 := ⟨by decide +kernel⟩
theorem side108to110 : RegionTag forest book 16 flagR c1603 108 2 := ⟨by decide +kernel⟩
theorem side110to114 : RegionTag forest book 16 flagR c1603 110 4 := ⟨by decide +kernel⟩
theorem side108to114 : RegionTag forest book 16 flagR c1603 108 6 := tagJoin side108to110 side110to114
theorem side104to114 : RegionTag forest book 16 flagR c1603 104 10 := tagJoin side104to108 side108to114
theorem side114to116 : RegionTag forest book 16 flagR c1603 114 2 := ⟨by decide +kernel⟩
theorem side116to120 : RegionTag forest book 16 flagR c1603 116 4 := ⟨by decide +kernel⟩
theorem side114to120 : RegionTag forest book 16 flagR c1603 114 6 := tagJoin side114to116 side116to120
theorem side120to122 : RegionTag forest book 16 flagR c1603 120 2 := ⟨by decide +kernel⟩
theorem side122to126 : RegionTag forest book 16 flagR c1603 122 4 := ⟨by decide +kernel⟩
theorem side120to126 : RegionTag forest book 16 flagR c1603 120 6 := tagJoin side120to122 side122to126
theorem side114to126 : RegionTag forest book 16 flagR c1603 114 12 := tagJoin side114to120 side120to126
theorem side104to126 : RegionTag forest book 16 flagR c1603 104 22 := tagJoin side104to114 side114to126
theorem side84to126 : RegionTag forest book 16 flagR c1603 84 42 := tagJoin side84to104 side104to126
theorem side126to130 : RegionTag forest book 16 flagR c1603 126 4 := ⟨by decide +kernel⟩
theorem side130to132 : RegionTag forest book 16 flagR c1603 130 2 := ⟨by decide +kernel⟩
theorem side132to136 : RegionTag forest book 16 flagR c1603 132 4 := ⟨by decide +kernel⟩
theorem side130to136 : RegionTag forest book 16 flagR c1603 130 6 := tagJoin side130to132 side132to136
theorem side126to136 : RegionTag forest book 16 flagR c1603 126 10 := tagJoin side126to130 side130to136
theorem side136to138 : RegionTag forest book 16 flagR c1603 136 2 := ⟨by decide +kernel⟩
theorem side138to142 : RegionTag forest book 16 flagR c1603 138 4 := ⟨by decide +kernel⟩
theorem side136to142 : RegionTag forest book 16 flagR c1603 136 6 := tagJoin side136to138 side138to142
theorem side142to144 : RegionTag forest book 16 flagR c1603 142 2 := ⟨by decide +kernel⟩
theorem side144to148 : RegionTag forest book 16 flagR c1603 144 4 := ⟨by decide +kernel⟩
theorem side142to148 : RegionTag forest book 16 flagR c1603 142 6 := tagJoin side142to144 side144to148
theorem side136to148 : RegionTag forest book 16 flagR c1603 136 12 := tagJoin side136to142 side142to148
theorem side126to148 : RegionTag forest book 16 flagR c1603 126 22 := tagJoin side126to136 side136to148
theorem side148to152 : RegionTag forest book 16 flagR c1603 148 4 := ⟨by decide +kernel⟩
theorem side152to154 : RegionTag forest book 16 flagR c1603 152 2 := ⟨by decide +kernel⟩
theorem side154to158 : RegionTag forest book 16 flagR c1603 154 4 := ⟨by decide +kernel⟩
theorem side152to158 : RegionTag forest book 16 flagR c1603 152 6 := tagJoin side152to154 side154to158
theorem side148to158 : RegionTag forest book 16 flagR c1603 148 10 := tagJoin side148to152 side152to158
theorem side158to160 : RegionTag forest book 16 flagR c1603 158 2 := ⟨by decide +kernel⟩
theorem side160to164 : RegionTag forest book 16 flagR c1603 160 4 := ⟨by decide +kernel⟩
theorem side158to164 : RegionTag forest book 16 flagR c1603 158 6 := tagJoin side158to160 side160to164
theorem side164to166 : RegionTag forest book 16 flagR c1603 164 2 := ⟨by decide +kernel⟩
theorem side166to170 : RegionTag forest book 16 flagR c1603 166 4 := ⟨by decide +kernel⟩
theorem side164to170 : RegionTag forest book 16 flagR c1603 164 6 := tagJoin side164to166 side166to170
theorem side158to170 : RegionTag forest book 16 flagR c1603 158 12 := tagJoin side158to164 side164to170
theorem side148to170 : RegionTag forest book 16 flagR c1603 148 22 := tagJoin side148to158 side158to170
theorem side126to170 : RegionTag forest book 16 flagR c1603 126 44 := tagJoin side126to148 side148to170
theorem side84to170 : RegionTag forest book 16 flagR c1603 84 86 := tagJoin side84to126 side126to170
theorem side0to170 : RegionTag forest book 16 flagR c1603 0 170 := tagJoin side0to84 side84to170
theorem side170to174 : RegionTag forest book 16 flagR c1603 170 4 := ⟨by decide +kernel⟩
theorem side174to176 : RegionTag forest book 16 flagR c1603 174 2 := ⟨by decide +kernel⟩
theorem side176to180 : RegionTag forest book 16 flagR c1603 176 4 := ⟨by decide +kernel⟩
theorem side174to180 : RegionTag forest book 16 flagR c1603 174 6 := tagJoin side174to176 side176to180
theorem side170to180 : RegionTag forest book 16 flagR c1603 170 10 := tagJoin side170to174 side174to180
theorem side180to184 : RegionTag forest book 16 flagR c1603 180 4 := ⟨by decide +kernel⟩
theorem side184to186 : RegionTag forest book 16 flagR c1603 184 2 := ⟨by decide +kernel⟩
theorem side186to190 : RegionTag forest book 16 flagR c1603 186 4 := ⟨by decide +kernel⟩
theorem side184to190 : RegionTag forest book 16 flagR c1603 184 6 := tagJoin side184to186 side186to190
theorem side180to190 : RegionTag forest book 16 flagR c1603 180 10 := tagJoin side180to184 side184to190
theorem side170to190 : RegionTag forest book 16 flagR c1603 170 20 := tagJoin side170to180 side180to190
theorem side190to194 : RegionTag forest book 16 flagR c1603 190 4 := ⟨by decide +kernel⟩
theorem side194to196 : RegionTag forest book 16 flagR c1603 194 2 := ⟨by decide +kernel⟩
theorem side196to200 : RegionTag forest book 16 flagR c1603 196 4 := ⟨by decide +kernel⟩
theorem side194to200 : RegionTag forest book 16 flagR c1603 194 6 := tagJoin side194to196 side196to200
theorem side190to200 : RegionTag forest book 16 flagR c1603 190 10 := tagJoin side190to194 side194to200
theorem side200to202 : RegionTag forest book 16 flagR c1603 200 2 := ⟨by decide +kernel⟩
theorem side202to206 : RegionTag forest book 16 flagR c1603 202 4 := ⟨by decide +kernel⟩
theorem side200to206 : RegionTag forest book 16 flagR c1603 200 6 := tagJoin side200to202 side202to206
theorem side206to208 : RegionTag forest book 16 flagR c1603 206 2 := ⟨by decide +kernel⟩
theorem side208to212 : RegionTag forest book 16 flagR c1603 208 4 := ⟨by decide +kernel⟩
theorem side206to212 : RegionTag forest book 16 flagR c1603 206 6 := tagJoin side206to208 side208to212
theorem side200to212 : RegionTag forest book 16 flagR c1603 200 12 := tagJoin side200to206 side206to212
theorem side190to212 : RegionTag forest book 16 flagR c1603 190 22 := tagJoin side190to200 side200to212
theorem side170to212 : RegionTag forest book 16 flagR c1603 170 42 := tagJoin side170to190 side190to212
theorem side212to216 : RegionTag forest book 16 flagR c1603 212 4 := ⟨by decide +kernel⟩
theorem side216to218 : RegionTag forest book 16 flagR c1603 216 2 := ⟨by decide +kernel⟩
theorem side218to222 : RegionTag forest book 16 flagR c1603 218 4 := ⟨by decide +kernel⟩
theorem side216to222 : RegionTag forest book 16 flagR c1603 216 6 := tagJoin side216to218 side218to222
theorem side212to222 : RegionTag forest book 16 flagR c1603 212 10 := tagJoin side212to216 side216to222
theorem side222to226 : RegionTag forest book 16 flagR c1603 222 4 := ⟨by decide +kernel⟩
theorem side226to228 : RegionTag forest book 16 flagR c1603 226 2 := ⟨by decide +kernel⟩
theorem side228to232 : RegionTag forest book 16 flagR c1603 228 4 := ⟨by decide +kernel⟩
theorem side226to232 : RegionTag forest book 16 flagR c1603 226 6 := tagJoin side226to228 side228to232
theorem side222to232 : RegionTag forest book 16 flagR c1603 222 10 := tagJoin side222to226 side226to232
theorem side212to232 : RegionTag forest book 16 flagR c1603 212 20 := tagJoin side212to222 side222to232
theorem side232to236 : RegionTag forest book 16 flagR c1603 232 4 := ⟨by decide +kernel⟩
theorem side236to238 : RegionTag forest book 16 flagR c1603 236 2 := ⟨by decide +kernel⟩
theorem side238to242 : RegionTag forest book 16 flagR c1603 238 4 := ⟨by decide +kernel⟩
theorem side236to242 : RegionTag forest book 16 flagR c1603 236 6 := tagJoin side236to238 side238to242
theorem side232to242 : RegionTag forest book 16 flagR c1603 232 10 := tagJoin side232to236 side236to242
theorem side242to244 : RegionTag forest book 16 flagR c1603 242 2 := ⟨by decide +kernel⟩
theorem side244to248 : RegionTag forest book 16 flagR c1603 244 4 := ⟨by decide +kernel⟩
theorem side242to248 : RegionTag forest book 16 flagR c1603 242 6 := tagJoin side242to244 side244to248
theorem side248to250 : RegionTag forest book 16 flagR c1603 248 2 := ⟨by decide +kernel⟩
theorem side250to254 : RegionTag forest book 16 flagR c1603 250 4 := ⟨by decide +kernel⟩
theorem side248to254 : RegionTag forest book 16 flagR c1603 248 6 := tagJoin side248to250 side250to254
theorem side242to254 : RegionTag forest book 16 flagR c1603 242 12 := tagJoin side242to248 side248to254
theorem side232to254 : RegionTag forest book 16 flagR c1603 232 22 := tagJoin side232to242 side242to254
theorem side212to254 : RegionTag forest book 16 flagR c1603 212 42 := tagJoin side212to232 side232to254
theorem side170to254 : RegionTag forest book 16 flagR c1603 170 84 := tagJoin side170to212 side212to254
theorem side254to258 : RegionTag forest book 16 flagR c1603 254 4 := ⟨by decide +kernel⟩
theorem side258to260 : RegionTag forest book 16 flagR c1603 258 2 := ⟨by decide +kernel⟩
theorem side260to264 : RegionTag forest book 16 flagR c1603 260 4 := ⟨by decide +kernel⟩
theorem side258to264 : RegionTag forest book 16 flagR c1603 258 6 := tagJoin side258to260 side260to264
theorem side254to264 : RegionTag forest book 16 flagR c1603 254 10 := tagJoin side254to258 side258to264
theorem side264to268 : RegionTag forest book 16 flagR c1603 264 4 := ⟨by decide +kernel⟩
theorem side268to270 : RegionTag forest book 16 flagR c1603 268 2 := ⟨by decide +kernel⟩
theorem side270to274 : RegionTag forest book 16 flagR c1603 270 4 := ⟨by decide +kernel⟩
theorem side268to274 : RegionTag forest book 16 flagR c1603 268 6 := tagJoin side268to270 side270to274
theorem side264to274 : RegionTag forest book 16 flagR c1603 264 10 := tagJoin side264to268 side268to274
theorem side254to274 : RegionTag forest book 16 flagR c1603 254 20 := tagJoin side254to264 side264to274
theorem side274to278 : RegionTag forest book 16 flagR c1603 274 4 := ⟨by decide +kernel⟩
theorem side278to280 : RegionTag forest book 16 flagR c1603 278 2 := ⟨by decide +kernel⟩
theorem side280to284 : RegionTag forest book 16 flagR c1603 280 4 := ⟨by decide +kernel⟩
theorem side278to284 : RegionTag forest book 16 flagR c1603 278 6 := tagJoin side278to280 side280to284
theorem side274to284 : RegionTag forest book 16 flagR c1603 274 10 := tagJoin side274to278 side278to284
theorem side284to286 : RegionTag forest book 16 flagR c1603 284 2 := ⟨by decide +kernel⟩
theorem side286to290 : RegionTag forest book 16 flagR c1603 286 4 := ⟨by decide +kernel⟩
theorem side284to290 : RegionTag forest book 16 flagR c1603 284 6 := tagJoin side284to286 side286to290
theorem side290to292 : RegionTag forest book 16 flagR c1603 290 2 := ⟨by decide +kernel⟩
theorem side292to296 : RegionTag forest book 16 flagR c1603 292 4 := ⟨by decide +kernel⟩
theorem side290to296 : RegionTag forest book 16 flagR c1603 290 6 := tagJoin side290to292 side292to296
theorem side284to296 : RegionTag forest book 16 flagR c1603 284 12 := tagJoin side284to290 side290to296
theorem side274to296 : RegionTag forest book 16 flagR c1603 274 22 := tagJoin side274to284 side284to296
theorem side254to296 : RegionTag forest book 16 flagR c1603 254 42 := tagJoin side254to274 side274to296
theorem side296to300 : RegionTag forest book 16 flagR c1603 296 4 := ⟨by decide +kernel⟩
theorem side300to302 : RegionTag forest book 16 flagR c1603 300 2 := ⟨by decide +kernel⟩
theorem side302to306 : RegionTag forest book 16 flagR c1603 302 4 := ⟨by decide +kernel⟩
theorem side300to306 : RegionTag forest book 16 flagR c1603 300 6 := tagJoin side300to302 side302to306
theorem side296to306 : RegionTag forest book 16 flagR c1603 296 10 := tagJoin side296to300 side300to306
theorem side306to308 : RegionTag forest book 16 flagR c1603 306 2 := ⟨by decide +kernel⟩
theorem side308to312 : RegionTag forest book 16 flagR c1603 308 4 := ⟨by decide +kernel⟩
theorem side306to312 : RegionTag forest book 16 flagR c1603 306 6 := tagJoin side306to308 side308to312
theorem side312to314 : RegionTag forest book 16 flagR c1603 312 2 := ⟨by decide +kernel⟩
theorem side314to318 : RegionTag forest book 16 flagR c1603 314 4 := ⟨by decide +kernel⟩
theorem side312to318 : RegionTag forest book 16 flagR c1603 312 6 := tagJoin side312to314 side314to318
theorem side306to318 : RegionTag forest book 16 flagR c1603 306 12 := tagJoin side306to312 side312to318
theorem side296to318 : RegionTag forest book 16 flagR c1603 296 22 := tagJoin side296to306 side306to318
theorem side318to322 : RegionTag forest book 16 flagR c1603 318 4 := ⟨by decide +kernel⟩
theorem side322to324 : RegionTag forest book 16 flagR c1603 322 2 := ⟨by decide +kernel⟩
theorem side324to328 : RegionTag forest book 16 flagR c1603 324 4 := ⟨by decide +kernel⟩
theorem side322to328 : RegionTag forest book 16 flagR c1603 322 6 := tagJoin side322to324 side324to328
theorem side318to328 : RegionTag forest book 16 flagR c1603 318 10 := tagJoin side318to322 side322to328
theorem side328to330 : RegionTag forest book 16 flagR c1603 328 2 := ⟨by decide +kernel⟩
theorem side330to334 : RegionTag forest book 16 flagR c1603 330 4 := ⟨by decide +kernel⟩
theorem side328to334 : RegionTag forest book 16 flagR c1603 328 6 := tagJoin side328to330 side330to334
theorem side334to336 : RegionTag forest book 16 flagR c1603 334 2 := ⟨by decide +kernel⟩
theorem side336to340 : RegionTag forest book 16 flagR c1603 336 4 := ⟨by decide +kernel⟩
theorem side334to340 : RegionTag forest book 16 flagR c1603 334 6 := tagJoin side334to336 side336to340
theorem side328to340 : RegionTag forest book 16 flagR c1603 328 12 := tagJoin side328to334 side334to340
theorem side318to340 : RegionTag forest book 16 flagR c1603 318 22 := tagJoin side318to328 side328to340
theorem side296to340 : RegionTag forest book 16 flagR c1603 296 44 := tagJoin side296to318 side318to340
theorem side254to340 : RegionTag forest book 16 flagR c1603 254 86 := tagJoin side254to296 side296to340
theorem side170to340 : RegionTag forest book 16 flagR c1603 170 170 := tagJoin side170to254 side254to340
theorem side0to340 : RegionTag forest book 16 flagR c1603 0 340 := tagJoin side0to170 side170to340

theorem complete : Complete forest book 16 paymentL paymentR flagL flagR c1603 :=
  tagFinish colsCount clean funds okforest side0to340

end EdenSeven.R16030
#print axioms EdenSeven.R16030.complete
