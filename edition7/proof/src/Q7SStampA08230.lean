import Q7STag
import Q7SForest08230
import Q7SRaw0823

namespace EdenSeven.R08230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

theorem colsCount : c0823.length = 308 := by decide +kernel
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
private theorem train90 : ((leftPass book paymentL 8 flagL) item90 && ((leftPass book paymentL 8 flagL) item91 && ((leftPass book paymentL 8 flagL) item92 && ((leftPass book paymentL 8 flagL) item93 && ((leftPass book paymentL 8 flagL) item94 && ((leftPass book paymentL 8 flagL) item95 && ((leftPass book paymentL 8 flagL) item96 && ((leftPass book paymentL 8 flagL) item97 && ((leftPass book paymentL 8 flagL) item98 && ((leftPass book paymentL 8 flagL) item99)))))))))) = true := by decide +kernel
private theorem itemOk90 : (leftPass book paymentL 8 flagL) item90 = true := firstBool train90
private theorem itemOk91 : (leftPass book paymentL 8 flagL) item91 = true := firstBool (sndBool train90)
private theorem itemOk92 : (leftPass book paymentL 8 flagL) item92 = true := firstBool (sndBool (sndBool train90))
private theorem itemOk93 : (leftPass book paymentL 8 flagL) item93 = true := firstBool (sndBool (sndBool (sndBool train90)))
private theorem itemOk94 : (leftPass book paymentL 8 flagL) item94 = true := firstBool (sndBool (sndBool (sndBool (sndBool train90))))
private theorem itemOk95 : (leftPass book paymentL 8 flagL) item95 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))
private theorem itemOk96 : (leftPass book paymentL 8 flagL) item96 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90))))))
private theorem itemOk97 : (leftPass book paymentL 8 flagL) item97 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))))
private theorem itemOk98 : (leftPass book paymentL 8 flagL) item98 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90))))))))
private theorem itemOk99 : (leftPass book paymentL 8 flagL) item99 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))))))
private theorem train100 : ((leftPass book paymentL 8 flagL) item100 && ((leftPass book paymentL 8 flagL) item101)) = true := by decide +kernel
private theorem itemOk100 : (leftPass book paymentL 8 flagL) item100 = true := firstBool train100
private theorem itemOk101 : (leftPass book paymentL 8 flagL) item101 = true := (sndBool train100)
theorem okbranch154 : LeftTag (leftPass book paymentL 8 flagL) branch154 := (tagTree (k:=6) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item96 6007 p5 itemOk96) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item97 7854 p14 itemOk97) (@leafOk (leftPass book paymentL 8 flagL) item92 7239 p17 itemOk92))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item90 6623 p23 itemOk90) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item81 4775 p26 itemOk81) (@leafOk (leftPass book paymentL 8 flagL) item88 7855 p33 itemOk88)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item75 8481 p100 itemOk75) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item61 7239 p106 itemOk61) (@leafOk (leftPass book paymentL 8 flagL) item58 9088 p116 itemOk58))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item71 9091 p143 itemOk71) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item69 6007 p5 itemOk69) (@leafOk (leftPass book paymentL 8 flagL) item80 6010 p153 itemOk80)))))
theorem okbranch282 : LeftTag (leftPass book paymentL 8 flagL) branch282 := (tagTree (k:=10) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item63 9084 p168 itemOk63) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item70 6922 p193 itemOk70) (@leafOk (leftPass book paymentL 8 flagL) item76 6623 p212 itemOk76))) (tagTree (k:=5) (@leafOk (leftPass book paymentL 8 flagL) item74 6934 p237 itemOk74) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item59 5853 p243 itemOk59) (@leafOk (leftPass book paymentL 8 flagL) item53 7239 p17 itemOk53)))) (tagTree (k:=6131) (tagTree (k:=4903) (@leafOk (leftPass book paymentL 8 flagL) item46 6011 p256 itemOk46) (tagTree (k:=639) (@leafOk (leftPass book paymentL 8 flagL) item82 1695 p15 itemOk82) (@leafOk (leftPass book paymentL 8 flagL) item57 2311 p259 itemOk57))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item95 1079 p24 itemOk95) (tagTree (k:=9) (@leafOk (leftPass book paymentL 8 flagL) item89 1079 p261 itemOk89) (@leafOk (leftPass book paymentL 8 flagL) item79 2312 p280 itemOk79)))))
theorem okbranch283 : LeftTag (leftPass book paymentL 8 flagL) branch283 := (tagTree (k:=19) okbranch154 okbranch282)
theorem okbranch327 : LeftTag (leftPass book paymentL 8 flagL) branch327 := (tagTree (k:=1206) (tagTree (k:=591) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item25 4161 p289 itemOk25) (tagTree (k:=132) (@leafOk (leftPass book paymentL 8 flagL) item24 4163 p316 itemOk24) (@leafOk (leftPass book paymentL 8 flagL) item73 925 p8 itemOk73))) (tagTree (k:=613) (@leafOk (leftPass book paymentL 8 flagL) item84 463 p7 itemOk84) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item98 463 p7 itemOk98) (@leafOk (leftPass book paymentL 8 flagL) item93 463 p7 itemOk93)))) (tagTree (k:=25) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item2 1079 p318 itemOk2) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item83 463 p7 itemOk83) (@leafOk (leftPass book paymentL 8 flagL) item72 1847 p322 itemOk72))) (tagTree (k:=131) (@leafOk (leftPass book paymentL 8 flagL) item45 1080 p323 itemOk45) (tagTree (k:=458) (@leafOk (leftPass book paymentL 8 flagL) item86 155 p0 itemOk86) (@leafOk (leftPass book paymentL 8 flagL) item100 463 p7 itemOk100)))))
theorem okbranch341 : LeftTag (leftPass book paymentL 8 flagL) branch341 := (tagTree (k:=618) (tagTree (k:=154) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item101 463 p28 itemOk101) (tagTree (k:=24) (@leafOk (leftPass book paymentL 8 flagL) item87 463 p7 itemOk87) (@leafOk (leftPass book paymentL 8 flagL) item55 1062 p324 itemOk55))) (tagTree (k:=155) (@leafOk (leftPass book paymentL 8 flagL) item99 925 p326 itemOk99) (tagTree (k:=308) (@leafOk (leftPass book paymentL 8 flagL) item91 1 1 itemOk91) (@leafOk (leftPass book paymentL 8 flagL) item94 1079 p24 itemOk94)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item0 463 p7 itemOk0) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item78 463 p7 itemOk78) (@leafOk (leftPass book paymentL 8 flagL) item62 309 p230 itemOk62))) (tagTree (k:=21) (@leafOk (leftPass book paymentL 8 flagL) item61 1086 p336 itemOk61) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item51 309 p230 itemOk51) (@leafOk (leftPass book paymentL 8 flagL) item23 1695 p15 itemOk23)))))
theorem okbranch342 : LeftTag (leftPass book paymentL 8 flagL) branch342 := (tagTree (k:=1821) okbranch327 okbranch341)
theorem okbranch343 : LeftTag (leftPass book paymentL 8 flagL) branch343 := (tagTree (k:=6189) okbranch283 okbranch342)
theorem okbranch416 : LeftTag (leftPass book paymentL 8 flagL) branch416 := (tagTree (k:=464) (tagTree (k:=460) (tagTree (k:=23) (@leafOk (leftPass book paymentL 8 flagL) item68 309 p230 itemOk68) (tagTree (k:=135) (@leafOk (leftPass book paymentL 8 flagL) item52 2138 p344 itemOk52) (@leafOk (leftPass book paymentL 8 flagL) item56 1386 p357 itemOk56))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item1 1079 p24 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item77 1695 p15 itemOk77) (@leafOk (leftPass book paymentL 8 flagL) item6 463 p7 itemOk6)))) (tagTree (k:=28) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item60 463 p7 itemOk60) (tagTree (k:=20) (@leafOk (leftPass book paymentL 8 flagL) item54 1088 p379 itemOk54) (@leafOk (leftPass book paymentL 8 flagL) item44 1693 p396 itemOk44))) (tagTree (k:=124) (@leafOk (leftPass book paymentL 8 flagL) item22 1080 p398 itemOk22) (tagTree (k:=160) (@leafOk (leftPass book paymentL 8 flagL) item67 155 p0 itemOk67) (@leafOk (leftPass book paymentL 8 flagL) item47 786 p408 itemOk47)))))
theorem okbranch431 : LeftTag (leftPass book paymentL 8 flagL) branch431 := (tagTree (k:=771) (tagTree (k:=156) (tagTree (k:=154) (@leafOk (leftPass book paymentL 8 flagL) item73 1 1 itemOk73) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item65 463 p239 itemOk65) (@leafOk (leftPass book paymentL 8 flagL) item5 463 p7 itemOk5))) (tagTree (k:=152) (@leafOk (leftPass book paymentL 8 flagL) item10 463 p7 itemOk10) (tagTree (k:=462) (@leafOk (leftPass book paymentL 8 flagL) item66 617 p260 itemOk66) (@leafOk (leftPass book paymentL 8 flagL) item64 1079 p409 itemOk64)))) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item3 1695 p411 itemOk3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item9 463 p28 itemOk9) (@leafOk (leftPass book paymentL 8 flagL) item18 1 1 itemOk18))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item43 1079 p413 itemOk43) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item42 1083 p418 itemOk42) (@leafOk (leftPass book paymentL 8 flagL) item51 466 p422 itemOk51)))))
theorem okbranch432 : LeftTag (leftPass book paymentL 8 flagL) branch432 := (tagTree (k:=924) okbranch416 okbranch431)
theorem okbranch571 : LeftTag (leftPass book paymentL 8 flagL) branch571 := (tagTree (k:=439) (tagTree (k:=131) (tagTree (k:=129) (@leafOk (leftPass book paymentL 8 flagL) item21 5398 p550 itemOk21) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item4 1387 p552 itemOk4) (@leafOk (leftPass book paymentL 8 flagL) item8 155 p0 itemOk8))) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item15 1 1 itemOk15) (tagTree (k:=148) (@leafOk (leftPass book paymentL 8 flagL) item50 155 p0 itemOk50) (@leafOk (leftPass book paymentL 8 flagL) item14 1 1 itemOk14)))) (tagTree (k:=156) (tagTree (k:=153) (@leafOk (leftPass book paymentL 8 flagL) item19 617 p317 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item7 1695 p15 itemOk7) (@leafOk (leftPass book paymentL 8 flagL) item20 2927 p4 itemOk20))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item26 3543 p554 itemOk26) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item37 1080 p559 itemOk37) (@leafOk (leftPass book paymentL 8 flagL) item39 463 p560 itemOk39)))))
theorem okbranch612 : LeftTag (leftPass book paymentL 8 flagL) branch612 := (tagTree (k:=613) (tagTree (k:=606) (tagTree (k:=298) (@leafOk (leftPass book paymentL 8 flagL) item38 465 p562 itemOk38) (tagTree (k:=157) (@leafOk (leftPass book paymentL 8 flagL) item17 1 1 itemOk17) (@leafOk (leftPass book paymentL 8 flagL) item36 1 1 itemOk36))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item16 1695 p564 itemOk16) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item32 3543 p16 itemOk32) (@leafOk (leftPass book paymentL 8 flagL) item35 4160 p569 itemOk35)))) (tagTree (k:=147) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item34 4159 p571 itemOk34) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item28 4159 p575 itemOk28) (@leafOk (leftPass book paymentL 8 flagL) item31 3547 p596 itemOk31))) (tagTree (k:=154) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item15 1233 p597 itemOk15) (@leafOk (leftPass book paymentL 8 flagL) item33 4005 p600 itemOk33)) (tagTree (k:=317) (@leafOk (leftPass book paymentL 8 flagL) item13 1 1 itemOk13) (@leafOk (leftPass book paymentL 8 flagL) item27 3543 p16 itemOk27)))))
theorem okbranch613 : LeftTag (leftPass book paymentL 8 flagL) branch613 := (tagTree (k:=603) okbranch571 okbranch612)
theorem okbranch614 : LeftTag (leftPass book paymentL 8 flagL) branch614 := (tagTree (k:=1720) okbranch432 okbranch613)
theorem okbranch615 : LeftTag (leftPass book paymentL 8 flagL) branch615 := (tagTree (k:=8784) okbranch343 okbranch614)
theorem okbranch662 : LeftTag (leftPass book paymentL 8 flagL) branch662 := (tagTree (k:=9541) (tagTree (k:=3379) (tagTree (k:=2782) (@leafOk (leftPass book paymentL 8 flagL) item11 617 p260 itemOk11) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item30 463 p7 itemOk30) (@leafOk (leftPass book paymentL 8 flagL) item29 465 p311 itemOk29))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item96 6007 p5 itemOk96) (tagTree (k:=6159) (@leafOk (leftPass book paymentL 8 flagL) item97 7854 p14 itemOk97) (@leafOk (leftPass book paymentL 8 flagL) item95 1079 p24 itemOk95)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item92 1079 p24 itemOk92) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item91 463 p7 itemOk91) (@leafOk (leftPass book paymentL 8 flagL) item82 463 p7 itemOk82))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item88 1233 p117 itemOk88) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item75 2320 p624 itemOk75) (@leafOk (leftPass book paymentL 8 flagL) item61 3551 p646 itemOk61)))))
theorem okbranch761 : LeftTag (leftPass book paymentL 8 flagL) branch761 := (tagTree (k:=13) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item73 2319 p652 itemOk73) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item58 2928 p656 itemOk58) (@leafOk (leftPass book paymentL 8 flagL) item71 2924 p677 itemOk71))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item70 1093 p690 itemOk70) (tagTree (k:=7) (@leafOk (leftPass book paymentL 8 flagL) item79 2312 p698 itemOk79) (@leafOk (leftPass book paymentL 8 flagL) item63 763 p701 itemOk63)))) (tagTree (k:=8) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item74 1079 p708 itemOk74) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item57 1387 p710 itemOk57) (@leafOk (leftPass book paymentL 8 flagL) item53 1079 p712 itemOk53))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item25 4161 p722 itemOk25) (tagTree (k:=589) (@leafOk (leftPass book paymentL 8 flagL) item24 4163 p744 itemOk24) (@leafOk (leftPass book paymentL 8 flagL) item89 463 p7 itemOk89)))))
theorem okbranch762 : LeftTag (leftPass book paymentL 8 flagL) branch762 := (tagTree (k:=9547) okbranch662 okbranch761)
theorem okbranch776 : LeftTag (leftPass book paymentL 8 flagL) branch776 := (tagTree (k:=615) (tagTree (k:=178) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item84 463 p7 itemOk84) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item72 2617 p752 itemOk72) (@leafOk (leftPass book paymentL 8 flagL) item55 2313 p756 itemOk55))) (tagTree (k:=435) (@leafOk (leftPass book paymentL 8 flagL) item45 925 p757 itemOk45) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item98 463 p7 itemOk98) (@leafOk (leftPass book paymentL 8 flagL) item93 463 p7 itemOk93)))) (tagTree (k:=614) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item2 1079 p24 itemOk2) (tagTree (k:=155) (@leafOk (leftPass book paymentL 8 flagL) item83 463 p7 itemOk83) (@leafOk (leftPass book paymentL 8 flagL) item85 309 p1 itemOk85))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item100 463 p7 itemOk100) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item101 463 p28 itemOk101) (@leafOk (leftPass book paymentL 8 flagL) item87 463 p7 itemOk87)))))
theorem okbranch794 : LeftTag (leftPass book paymentL 8 flagL) branch794 := (tagTree (k:=638) (tagTree (k:=612) (tagTree (k:=149) (@leafOk (leftPass book paymentL 8 flagL) item68 1078 p758 itemOk68) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item99 925 p326 itemOk99) (@leafOk (leftPass book paymentL 8 flagL) item63 931 p761 itemOk63))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item94 1079 p24 itemOk94) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item0 463 p7 itemOk0) (@leafOk (leftPass book paymentL 8 flagL) item78 463 p7 itemOk78)))) (tagTree (k:=591) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item49 463 p7 itemOk49) (tagTree (k:=128) (@leafOk (leftPass book paymentL 8 flagL) item23 1695 p15 itemOk23) (@leafOk (leftPass book paymentL 8 flagL) item56 1541 p774 itemOk56))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item1 1079 p24 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item77 1695 p15 itemOk77) (@leafOk (leftPass book paymentL 8 flagL) item6 463 p7 itemOk6)))))
theorem okbranch795 : LeftTag (leftPass book paymentL 8 flagL) branch795 := (tagTree (k:=1235) okbranch776 okbranch794)
theorem okbranch796 : LeftTag (leftPass book paymentL 8 flagL) branch796 := (tagTree (k:=10159) okbranch762 okbranch795)
theorem okbranch934 : LeftTag (leftPass book paymentL 8 flagL) branch934 := (tagTree (k:=460) (tagTree (k:=158) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item60 463 p7 itemOk60) (tagTree (k:=25) (@leafOk (leftPass book paymentL 8 flagL) item54 1087 p788 itemOk54) (@leafOk (leftPass book paymentL 8 flagL) item22 1080 p791 itemOk22))) (tagTree (k:=18) (@leafOk (leftPass book paymentL 8 flagL) item52 1539 p797 itemOk52) (tagTree (k:=130) (@leafOk (leftPass book paymentL 8 flagL) item44 1539 p809 itemOk44) (@leafOk (leftPass book paymentL 8 flagL) item67 1 1 itemOk67)))) (tagTree (k:=156) (tagTree (k:=154) (@leafOk (leftPass book paymentL 8 flagL) item73 1 1 itemOk73) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item65 463 p7 itemOk65) (@leafOk (leftPass book paymentL 8 flagL) item5 463 p7 itemOk5))) (tagTree (k:=5) (@leafOk (leftPass book paymentL 8 flagL) item10 463 p7 itemOk10) (tagTree (k:=178) (@leafOk (leftPass book paymentL 8 flagL) item47 477 p812 itemOk47) (@leafOk (leftPass book paymentL 8 flagL) item21 5855 p911 itemOk21)))))
theorem okbranch945 : LeftTag (leftPass book paymentL 8 flagL) branch945 := (tagTree (k:=10) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item64 1079 p409 itemOk64) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item3 1695 p411 itemOk3) (@leafOk (leftPass book paymentL 8 flagL) item9 463 p28 itemOk9))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item18 1 1 itemOk18) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item43 1079 p413 itemOk43) (@leafOk (leftPass book paymentL 8 flagL) item42 1083 p917 itemOk42)))) (tagTree (k:=146) (tagTree (k:=144) (@leafOk (leftPass book paymentL 8 flagL) item51 467 p921 itemOk51) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item66 1 1 itemOk66) (@leafOk (leftPass book paymentL 8 flagL) item4 1387 p552 itemOk4))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item8 155 p0 itemOk8) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item15 1 1 itemOk15) (@leafOk (leftPass book paymentL 8 flagL) item48 6 p376 itemOk48)))))
theorem okbranch946 : LeftTag (leftPass book paymentL 8 flagL) branch946 := (tagTree (k:=1230) okbranch934 okbranch945)
theorem okbranch956 : LeftTag (leftPass book paymentL 8 flagL) branch956 := (tagTree (k:=310) (tagTree (k:=307) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item14 1 1 itemOk14) (tagTree (k:=148) (@leafOk (leftPass book paymentL 8 flagL) item50 1 1 itemOk50) (@leafOk (leftPass book paymentL 8 flagL) item19 617 p572 itemOk19))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item7 1695 p15 itemOk7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item16 2311 p924 itemOk16) (@leafOk (leftPass book paymentL 8 flagL) item20 2927 p4 itemOk20)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item41 1 1 itemOk41) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item36 463 p28 itemOk36) (@leafOk (leftPass book paymentL 8 flagL) item40 6 p834 itemOk40))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item37 1078 p927 itemOk37) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item39 463 p930 itemOk39) (@leafOk (leftPass book paymentL 8 flagL) item38 465 p311 itemOk38)))))
theorem okbranch967 : LeftTag (leftPass book paymentL 8 flagL) branch967 := (tagTree (k:=462) (tagTree (k:=313) (tagTree (k:=310) (@leafOk (leftPass book paymentL 8 flagL) item17 1 1 itemOk17) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item26 2927 p4 itemOk26) (@leafOk (leftPass book paymentL 8 flagL) item32 3543 p16 itemOk32))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item35 4160 p569 itemOk35) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item34 4159 p571 itemOk34) (@leafOk (leftPass book paymentL 8 flagL) item31 3548 p937 itemOk31)))) (tagTree (k:=162) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item15 1233 p597 itemOk15) (tagTree (k:=150) (@leafOk (leftPass book paymentL 8 flagL) item33 4005 p600 itemOk33) (@leafOk (leftPass book paymentL 8 flagL) item12 1 1 itemOk12))) (tagTree (k:=608) (tagTree (k:=309) (@leafOk (leftPass book paymentL 8 flagL) item28 3851 p940 itemOk28) (@leafOk (leftPass book paymentL 8 flagL) item27 3543 p16 itemOk27)) (tagTree (k:=2782) (@leafOk (leftPass book paymentL 8 flagL) item11 617 p260 itemOk11) (@leafOk (leftPass book paymentL 8 flagL) item30 463 p7 itemOk30)))))
theorem okbranch968 : LeftTag (leftPass book paymentL 8 flagL) branch968 := (tagTree (k:=616) okbranch956 okbranch967)
theorem okbranch969 : LeftTag (leftPass book paymentL 8 flagL) branch969 := (tagTree (k:=1541) okbranch946 okbranch968)
theorem okbranch970 : LeftTag (leftPass book paymentL 8 flagL) branch970 := (tagTree (k:=12627) okbranch796 okbranch969)
theorem okbranch971 : LeftTag (leftPass book paymentL 8 flagL) branch971 := (tagTree (k:=12637) okbranch615 okbranch970)
theorem okbranch972 : LeftTag (leftPass book paymentL 8 flagL) branch972 := (tagTree (k:=6760) (tagTree (k:=6756) (tagTree (k:=596) (@leafOk (leftPass book paymentL 8 flagL) item29 465 p311 itemOk29) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item96 6007 p5 itemOk96) (@leafOk (leftPass book paymentL 8 flagL) item97 7854 p14 itemOk97))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item95 1079 p24 itemOk95) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item92 1079 p24 itemOk92) (@leafOk (leftPass book paymentL 8 flagL) item91 463 p7 itemOk91)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item82 463 p7 itemOk82) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item88 1233 p117 itemOk88) (@leafOk (leftPass book paymentL 8 flagL) item75 2320 p624 itemOk75))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item61 3551 p646 itemOk61) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item73 2319 p652 itemOk73) (@leafOk (leftPass book paymentL 8 flagL) item58 2928 p656 itemOk58)))))
theorem okbranch1019 : LeftTag (leftPass book paymentL 8 flagL) branch1019 := (tagTree (k:=18) (tagTree (k:=9) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item71 2924 p951 itemOk71) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item70 1093 p963 itemOk70) (@leafOk (leftPass book paymentL 8 flagL) item79 2312 p698 itemOk79))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item63 763 p965 itemOk63) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item74 1079 p708 itemOk74) (@leafOk (leftPass book paymentL 8 flagL) item57 1695 p21 itemOk57)))) (tagTree (k:=591) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item53 1079 p24 itemOk53) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item25 4161 p973 itemOk25) (@leafOk (leftPass book paymentL 8 flagL) item24 4163 p986 itemOk24))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item89 463 p7 itemOk89) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item84 463 p7 itemOk84) (@leafOk (leftPass book paymentL 8 flagL) item72 2617 p752 itemOk72)))))
theorem okbranch1020 : LeftTag (leftPass book paymentL 8 flagL) branch1020 := (tagTree (k:=6766) okbranch972 okbranch1019)
theorem okbranch1028 : LeftTag (leftPass book paymentL 8 flagL) branch1028 := (tagTree (k:=766) (tagTree (k:=610) (tagTree (k:=608) (@leafOk (leftPass book paymentL 8 flagL) item55 2313 p991 itemOk55) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item98 463 p7 itemOk98) (@leafOk (leftPass book paymentL 8 flagL) item93 463 p7 itemOk93))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item2 1079 p24 itemOk2) (tagTree (k:=24) (@leafOk (leftPass book paymentL 8 flagL) item83 463 p7 itemOk83) (@leafOk (leftPass book paymentL 8 flagL) item45 772 p993 itemOk45)))) (tagTree (k:=461) (tagTree (k:=458) (@leafOk (leftPass book paymentL 8 flagL) item85 309 p1 itemOk85) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item100 463 p7 itemOk100) (@leafOk (leftPass book paymentL 8 flagL) item101 463 p28 itemOk101))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item87 463 p7 itemOk87) (tagTree (k:=149) (@leafOk (leftPass book paymentL 8 flagL) item68 1078 p758 itemOk68) (@leafOk (leftPass book paymentL 8 flagL) item99 925 p326 itemOk99)))))
theorem okbranch1047 : LeftTag (leftPass book paymentL 8 flagL) branch1047 := (tagTree (k:=617) (tagTree (k:=459) (tagTree (k:=457) (@leafOk (leftPass book paymentL 8 flagL) item63 931 p761 itemOk63) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item94 1079 p24 itemOk94) (@leafOk (leftPass book paymentL 8 flagL) item0 463 p7 itemOk0))) (tagTree (k:=24) (@leafOk (leftPass book paymentL 8 flagL) item78 463 p7 itemOk78) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item49 463 p7 itemOk49) (@leafOk (leftPass book paymentL 8 flagL) item23 1695 p15 itemOk23)))) (tagTree (k:=460) (tagTree (k:=457) (@leafOk (leftPass book paymentL 8 flagL) item56 1541 p1004 itemOk56) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item1 1079 p24 itemOk1) (@leafOk (leftPass book paymentL 8 flagL) item77 1695 p15 itemOk77))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item6 463 p7 itemOk6) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item60 463 p7 itemOk60) (@leafOk (leftPass book paymentL 8 flagL) item54 1089 p1011 itemOk54)))))
theorem okbranch1048 : LeftTag (leftPass book paymentL 8 flagL) branch1048 := (tagTree (k:=1385) okbranch1028 okbranch1047)
theorem okbranch1049 : LeftTag (leftPass book paymentL 8 flagL) branch1049 := (tagTree (k:=7381) okbranch1020 okbranch1048)
theorem okbranch1144 : LeftTag (leftPass book paymentL 8 flagL) branch1144 := (tagTree (k:=593) (tagTree (k:=284) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item44 1693 p1023 itemOk44) (tagTree (k:=130) (@leafOk (leftPass book paymentL 8 flagL) item22 1080 p791 itemOk22) (@leafOk (leftPass book paymentL 8 flagL) item52 1539 p1028 itemOk52))) (tagTree (k:=154) (@leafOk (leftPass book paymentL 8 flagL) item67 1 1 itemOk67) (tagTree (k:=154) (@leafOk (leftPass book paymentL 8 flagL) item73 1 1 itemOk73) (@leafOk (leftPass book paymentL 8 flagL) item65 463 p7 itemOk65)))) (tagTree (k:=184) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item5 463 p7 itemOk5) (tagTree (k:=5) (@leafOk (leftPass book paymentL 8 flagL) item10 463 p7 itemOk10) (@leafOk (leftPass book paymentL 8 flagL) item47 477 p812 itemOk47))) (tagTree (k:=431) (@leafOk (leftPass book paymentL 8 flagL) item21 5855 p1105 itemOk21) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item64 1079 p409 itemOk64) (@leafOk (leftPass book paymentL 8 flagL) item3 1695 p411 itemOk3)))))
theorem okbranch1152 : LeftTag (leftPass book paymentL 8 flagL) branch1152 := (tagTree (k:=153) (tagTree (k:=6) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item9 463 p28 itemOk9) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item18 1 1 itemOk18) (@leafOk (leftPass book paymentL 8 flagL) item43 1079 p413 itemOk43))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item42 1083 p1108 itemOk42) (tagTree (k:=144) (@leafOk (leftPass book paymentL 8 flagL) item51 466 p1112 itemOk51) (@leafOk (leftPass book paymentL 8 flagL) item66 1 1 itemOk66)))) (tagTree (k:=8) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item4 1387 p552 itemOk4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item8 155 p0 itemOk8) (@leafOk (leftPass book paymentL 8 flagL) item15 1 1 itemOk15))) (tagTree (k:=148) (@leafOk (leftPass book paymentL 8 flagL) item48 6 p376 itemOk48) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item14 1 1 itemOk14) (@leafOk (leftPass book paymentL 8 flagL) item50 1 1 itemOk50)))))
theorem okbranch1153 : LeftTag (leftPass book paymentL 8 flagL) branch1153 := (tagTree (k:=1210) okbranch1144 okbranch1152)
theorem okbranch1154 : LeftTag (leftPass book paymentL 8 flagL) branch1154 := (tagTree (k:=161) (tagTree (k:=156) (tagTree (k:=153) (@leafOk (leftPass book paymentL 8 flagL) item19 617 p317 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item7 1695 p15 itemOk7) (@leafOk (leftPass book paymentL 8 flagL) item20 2927 p4 itemOk20))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item41 1 1 itemOk41) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item36 463 p28 itemOk36) (@leafOk (leftPass book paymentL 8 flagL) item37 1078 p927 itemOk37)))) (tagTree (k:=301) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item39 463 p930 itemOk39) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item40 2 p64 itemOk40) (@leafOk (leftPass book paymentL 8 flagL) item38 465 p311 itemOk38))) (tagTree (k:=308) (@leafOk (leftPass book paymentL 8 flagL) item17 1 1 itemOk17) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item16 1695 p564 itemOk16) (@leafOk (leftPass book paymentL 8 flagL) item26 2927 p4 itemOk26)))))
theorem okbranch1155 : LeftTag (leftPass book paymentL 8 flagL) branch1155 := (tagTree (k:=305) (tagTree (k:=5) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item32 3543 p16 itemOk32) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item35 4160 p569 itemOk35) (@leafOk (leftPass book paymentL 8 flagL) item34 4159 p571 itemOk34))) (tagTree (k:=146) (@leafOk (leftPass book paymentL 8 flagL) item31 3548 p937 itemOk31) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item15 1233 p597 itemOk15) (@leafOk (leftPass book paymentL 8 flagL) item33 4005 p600 itemOk33)))) (tagTree (k:=616) (tagTree (k:=8) (@leafOk (leftPass book paymentL 8 flagL) item12 1 1 itemOk12) (tagTree (k:=309) (@leafOk (leftPass book paymentL 8 flagL) item28 3851 p940 itemOk28) (@leafOk (leftPass book paymentL 8 flagL) item27 3543 p16 itemOk27))) (tagTree (k:=2783) (tagTree (k:=2782) (@leafOk (leftPass book paymentL 8 flagL) item11 617 p260 itemOk11) (@leafOk (leftPass book paymentL 8 flagL) item30 463 p7 itemOk30)) (tagTree (k:=596) (@leafOk (leftPass book paymentL 8 flagL) item29 465 p311 itemOk29) (@leafOk (leftPass book paymentL 8 flagL) item96 6007 p5 itemOk96)))))
theorem okbranch1156 : LeftTag (leftPass book paymentL 8 flagL) branch1156 := (tagTree (k:=773) okbranch1154 okbranch1155)
theorem okbranch1157 : LeftTag (leftPass book paymentL 8 flagL) branch1157 := (tagTree (k:=1673) okbranch1153 okbranch1156)
theorem okbranch1158 : LeftTag (leftPass book paymentL 8 flagL) branch1158 := (tagTree (k:=9866) okbranch1049 okbranch1157)
theorem okbranch1201 : LeftTag (leftPass book paymentL 8 flagL) branch1201 := (tagTree (k:=5550) (tagTree (k:=5547) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item97 7854 p14 itemOk97) (tagTree (k:=5545) (@leafOk (leftPass book paymentL 8 flagL) item92 7239 p17 itemOk92) (@leafOk (leftPass book paymentL 8 flagL) item90 1079 p413 itemOk90))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item82 1079 p24 itemOk82) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item88 2311 p1113 itemOk88) (@leafOk (leftPass book paymentL 8 flagL) item75 2937 p1144 itemOk75)))) (tagTree (k:=4) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item61 1695 p104 itemOk61) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item58 3544 p1148 itemOk58) (@leafOk (leftPass book paymentL 8 flagL) item71 3547 p1152 itemOk71))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item69 463 p7 itemOk69) (tagTree (k:=7) (@leafOk (leftPass book paymentL 8 flagL) item80 466 p263 itemOk80) (@leafOk (leftPass book paymentL 8 flagL) item63 3540 p1154 itemOk63)))))
theorem okbranch1233 : LeftTag (leftPass book paymentL 8 flagL) branch1233 := (tagTree (k:=596) (tagTree (k:=7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item70 1378 p1162 itemOk70) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item76 1079 p1163 itemOk76) (@leafOk (leftPass book paymentL 8 flagL) item74 1390 p1169 itemOk74))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item59 463 p7 itemOk59) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item53 1695 p15 itemOk53) (@leafOk (leftPass book paymentL 8 flagL) item46 467 p1171 itemOk46)))) (tagTree (k:=27) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item95 1079 p24 itemOk95) (tagTree (k:=9) (@leafOk (leftPass book paymentL 8 flagL) item89 1079 p261 itemOk89) (@leafOk (leftPass book paymentL 8 flagL) item79 2312 p280 itemOk79))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item57 1695 p15 itemOk57) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item25 4161 p1178 itemOk25) (@leafOk (leftPass book paymentL 8 flagL) item24 4163 p1185 itemOk24)))))
theorem okbranch1234 : LeftTag (leftPass book paymentL 8 flagL) branch1234 := (tagTree (k:=5563) okbranch1201 okbranch1233)
theorem okbranch1235 : LeftTag (leftPass book paymentL 8 flagL) branch1235 := (tagTree (k:=1078) (tagTree (k:=1072) (tagTree (k:=458) (@leafOk (leftPass book paymentL 8 flagL) item73 925 p8 itemOk73) (tagTree (k:=613) (@leafOk (leftPass book paymentL 8 flagL) item84 463 p7 itemOk84) (@leafOk (leftPass book paymentL 8 flagL) item98 463 p7 itemOk98))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item93 463 p7 itemOk93) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item2 1079 p318 itemOk2) (@leafOk (leftPass book paymentL 8 flagL) item83 463 p7 itemOk83)))) (tagTree (k:=609) (tagTree (k:=20) (@leafOk (leftPass book paymentL 8 flagL) item72 1847 p322 itemOk72) (tagTree (k:=131) (@leafOk (leftPass book paymentL 8 flagL) item45 1080 p323 itemOk45) (@leafOk (leftPass book paymentL 8 flagL) item86 155 p0 itemOk86))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item100 463 p7 itemOk100) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item101 463 p28 itemOk101) (@leafOk (leftPass book paymentL 8 flagL) item87 463 p7 itemOk87)))))
theorem okbranch1239 : LeftTag (leftPass book paymentL 8 flagL) branch1239 := (tagTree (k:=594) (tagTree (k:=591) (tagTree (k:=128) (@leafOk (leftPass book paymentL 8 flagL) item55 1062 p324 itemOk55) (tagTree (k:=155) (@leafOk (leftPass book paymentL 8 flagL) item99 925 p326 itemOk99) (@leafOk (leftPass book paymentL 8 flagL) item91 1 1 itemOk91))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item94 1079 p24 itemOk94) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item0 463 p7 itemOk0) (@leafOk (leftPass book paymentL 8 flagL) item78 463 p7 itemOk78)))) (tagTree (k:=29) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item62 309 p230 itemOk62) (tagTree (k:=21) (@leafOk (leftPass book paymentL 8 flagL) item61 1086 p336 itemOk61) (@leafOk (leftPass book paymentL 8 flagL) item51 309 p230 itemOk51))) (tagTree (k:=148) (tagTree (k:=125) (@leafOk (leftPass book paymentL 8 flagL) item23 1695 p15 itemOk23) (@leafOk (leftPass book paymentL 8 flagL) item68 309 p230 itemOk68)) (tagTree (k:=135) (@leafOk (leftPass book paymentL 8 flagL) item52 2138 p1188 itemOk52) (@leafOk (leftPass book paymentL 8 flagL) item56 1386 p357 itemOk56)))))
theorem okbranch1240 : LeftTag (leftPass book paymentL 8 flagL) branch1240 := (tagTree (k:=1714) okbranch1235 okbranch1239)
theorem okbranch1241 : LeftTag (leftPass book paymentL 8 flagL) branch1241 := (tagTree (k:=6321) okbranch1234 okbranch1240)
theorem okbranch1262 : LeftTag (leftPass book paymentL 8 flagL) branch1262 := (tagTree (k:=32) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item1 1079 p24 itemOk1) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item77 1695 p15 itemOk77) (@leafOk (leftPass book paymentL 8 flagL) item6 463 p7 itemOk6))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item60 463 p7 itemOk60) (tagTree (k:=20) (@leafOk (leftPass book paymentL 8 flagL) item54 1088 p1195 itemOk54) (@leafOk (leftPass book paymentL 8 flagL) item44 1693 p1205 itemOk44)))) (tagTree (k:=586) (tagTree (k:=124) (@leafOk (leftPass book paymentL 8 flagL) item22 1080 p1208 itemOk22) (tagTree (k:=308) (@leafOk (leftPass book paymentL 8 flagL) item67 155 p0 itemOk67) (@leafOk (leftPass book paymentL 8 flagL) item73 1 1 itemOk73))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item65 463 p239 itemOk65) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item5 463 p7 itemOk5) (@leafOk (leftPass book paymentL 8 flagL) item10 463 p7 itemOk10)))))
theorem okbranch1367 : LeftTag (leftPass book paymentL 8 flagL) branch1367 := (tagTree (k:=614) (tagTree (k:=610) (tagTree (k:=147) (@leafOk (leftPass book paymentL 8 flagL) item47 477 p1210 itemOk47) (tagTree (k:=462) (@leafOk (leftPass book paymentL 8 flagL) item66 617 p260 itemOk66) (@leafOk (leftPass book paymentL 8 flagL) item64 1079 p409 itemOk64))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item3 1695 p411 itemOk3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item9 463 p28 itemOk9) (@leafOk (leftPass book paymentL 8 flagL) item18 1 1 itemOk18)))) (tagTree (k:=21) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item43 1079 p413 itemOk43) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item42 1083 p418 itemOk42) (@leafOk (leftPass book paymentL 8 flagL) item51 466 p422 itemOk51))) (tagTree (k:=129) (@leafOk (leftPass book paymentL 8 flagL) item21 5398 p1312 itemOk21) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item4 1387 p552 itemOk4) (@leafOk (leftPass book paymentL 8 flagL) item8 155 p0 itemOk8)))))
theorem okbranch1368 : LeftTag (leftPass book paymentL 8 flagL) branch1368 := (tagTree (k:=625) okbranch1262 okbranch1367)
theorem okbranch1369 : LeftTag (leftPass book paymentL 8 flagL) branch1369 := (tagTree (k:=464) (tagTree (k:=308) (tagTree (k:=6) (@leafOk (leftPass book paymentL 8 flagL) item15 1 1 itemOk15) (tagTree (k:=148) (@leafOk (leftPass book paymentL 8 flagL) item50 155 p0 itemOk50) (@leafOk (leftPass book paymentL 8 flagL) item14 1 1 itemOk14))) (tagTree (k:=153) (@leafOk (leftPass book paymentL 8 flagL) item19 617 p317 itemOk19) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item7 1695 p15 itemOk7) (@leafOk (leftPass book paymentL 8 flagL) item20 2927 p4 itemOk20)))) (tagTree (k:=8) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item26 3543 p554 itemOk26) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item37 1080 p559 itemOk37) (@leafOk (leftPass book paymentL 8 flagL) item39 463 p560 itemOk39))) (tagTree (k:=298) (@leafOk (leftPass book paymentL 8 flagL) item38 465 p562 itemOk38) (tagTree (k:=157) (@leafOk (leftPass book paymentL 8 flagL) item17 1 1 itemOk17) (@leafOk (leftPass book paymentL 8 flagL) item36 1 1 itemOk36)))))
theorem okbranch1370 : LeftTag (leftPass book paymentL 8 flagL) branch1370 := (tagTree (k:=154) (tagTree (k:=7) (tagTree (k:=3) (@leafOk (leftPass book paymentL 8 flagL) item16 1695 p564 itemOk16) (tagTree (k:=2) (@leafOk (leftPass book paymentL 8 flagL) item32 3543 p16 itemOk32) (@leafOk (leftPass book paymentL 8 flagL) item35 4160 p569 itemOk35))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item34 4159 p571 itemOk34) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item28 4159 p575 itemOk28) (@leafOk (leftPass book paymentL 8 flagL) item31 3547 p596 itemOk31)))) (tagTree (k:=471) (tagTree (k:=4) (@leafOk (leftPass book paymentL 8 flagL) item15 1233 p597 itemOk15) (tagTree (k:=150) (@leafOk (leftPass book paymentL 8 flagL) item33 4005 p600 itemOk33) (@leafOk (leftPass book paymentL 8 flagL) item13 1 1 itemOk13))) (tagTree (k:=3081) (tagTree (k:=299) (@leafOk (leftPass book paymentL 8 flagL) item27 3543 p16 itemOk27) (@leafOk (leftPass book paymentL 8 flagL) item11 617 p260 itemOk11)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 8 flagL) item30 463 p7 itemOk30) (@leafOk (leftPass book paymentL 8 flagL) item29 465 p311 itemOk29)))))
theorem okbranch1371 : LeftTag (leftPass book paymentL 8 flagL) branch1371 := (tagTree (k:=1078) okbranch1369 okbranch1370)
theorem okbranch1372 : LeftTag (leftPass book paymentL 8 flagL) branch1372 := (tagTree (k:=1391) okbranch1368 okbranch1371)
theorem okbranch1373 : LeftTag (leftPass book paymentL 8 flagL) branch1373 := (tagTree (k:=9243) okbranch1241 okbranch1372)
theorem okbranch1374 : LeftTag (leftPass book paymentL 8 flagL) branch1374 := (tagTree (k:=16613) okbranch1158 okbranch1373)
theorem okbranch1375 : LeftTag (leftPass book paymentL 8 flagL) branch1375 := (tagTree (k:=31436) okbranch971 okbranch1374)
theorem okforest : LeftTag (leftPass book paymentL 8 flagL) forest := (tagShift (k:=76) okbranch1375)
theorem side0to4 : RegionTag forest book 8 flagR c0823 0 4 := ⟨by decide +kernel⟩
theorem side4to8 : RegionTag forest book 8 flagR c0823 4 4 := ⟨by decide +kernel⟩
theorem side0to8 : RegionTag forest book 8 flagR c0823 0 8 := tagJoin side0to4 side4to8
theorem side8to12 : RegionTag forest book 8 flagR c0823 8 4 := ⟨by decide +kernel⟩
theorem side12to14 : RegionTag forest book 8 flagR c0823 12 2 := ⟨by decide +kernel⟩
theorem side14to18 : RegionTag forest book 8 flagR c0823 14 4 := ⟨by decide +kernel⟩
theorem side12to18 : RegionTag forest book 8 flagR c0823 12 6 := tagJoin side12to14 side14to18
theorem side8to18 : RegionTag forest book 8 flagR c0823 8 10 := tagJoin side8to12 side12to18
theorem side0to18 : RegionTag forest book 8 flagR c0823 0 18 := tagJoin side0to8 side8to18
theorem side18to22 : RegionTag forest book 8 flagR c0823 18 4 := ⟨by decide +kernel⟩
theorem side22to24 : RegionTag forest book 8 flagR c0823 22 2 := ⟨by decide +kernel⟩
theorem side24to28 : RegionTag forest book 8 flagR c0823 24 4 := ⟨by decide +kernel⟩
theorem side22to28 : RegionTag forest book 8 flagR c0823 22 6 := tagJoin side22to24 side24to28
theorem side18to28 : RegionTag forest book 8 flagR c0823 18 10 := tagJoin side18to22 side22to28
theorem side28to32 : RegionTag forest book 8 flagR c0823 28 4 := ⟨by decide +kernel⟩
theorem side32to34 : RegionTag forest book 8 flagR c0823 32 2 := ⟨by decide +kernel⟩
theorem side34to38 : RegionTag forest book 8 flagR c0823 34 4 := ⟨by decide +kernel⟩
theorem side32to38 : RegionTag forest book 8 flagR c0823 32 6 := tagJoin side32to34 side34to38
theorem side28to38 : RegionTag forest book 8 flagR c0823 28 10 := tagJoin side28to32 side32to38
theorem side18to38 : RegionTag forest book 8 flagR c0823 18 20 := tagJoin side18to28 side28to38
theorem side0to38 : RegionTag forest book 8 flagR c0823 0 38 := tagJoin side0to18 side18to38
theorem side38to42 : RegionTag forest book 8 flagR c0823 38 4 := ⟨by decide +kernel⟩
theorem side42to46 : RegionTag forest book 8 flagR c0823 42 4 := ⟨by decide +kernel⟩
theorem side38to46 : RegionTag forest book 8 flagR c0823 38 8 := tagJoin side38to42 side42to46
theorem side46to50 : RegionTag forest book 8 flagR c0823 46 4 := ⟨by decide +kernel⟩
theorem side50to52 : RegionTag forest book 8 flagR c0823 50 2 := ⟨by decide +kernel⟩
theorem side52to56 : RegionTag forest book 8 flagR c0823 52 4 := ⟨by decide +kernel⟩
theorem side50to56 : RegionTag forest book 8 flagR c0823 50 6 := tagJoin side50to52 side52to56
theorem side46to56 : RegionTag forest book 8 flagR c0823 46 10 := tagJoin side46to50 side50to56
theorem side38to56 : RegionTag forest book 8 flagR c0823 38 18 := tagJoin side38to46 side46to56
theorem side56to60 : RegionTag forest book 8 flagR c0823 56 4 := ⟨by decide +kernel⟩
theorem side60to62 : RegionTag forest book 8 flagR c0823 60 2 := ⟨by decide +kernel⟩
theorem side62to66 : RegionTag forest book 8 flagR c0823 62 4 := ⟨by decide +kernel⟩
theorem side60to66 : RegionTag forest book 8 flagR c0823 60 6 := tagJoin side60to62 side62to66
theorem side56to66 : RegionTag forest book 8 flagR c0823 56 10 := tagJoin side56to60 side60to66
theorem side66to70 : RegionTag forest book 8 flagR c0823 66 4 := ⟨by decide +kernel⟩
theorem side70to72 : RegionTag forest book 8 flagR c0823 70 2 := ⟨by decide +kernel⟩
theorem side72to76 : RegionTag forest book 8 flagR c0823 72 4 := ⟨by decide +kernel⟩
theorem side70to76 : RegionTag forest book 8 flagR c0823 70 6 := tagJoin side70to72 side72to76
theorem side66to76 : RegionTag forest book 8 flagR c0823 66 10 := tagJoin side66to70 side70to76
theorem side56to76 : RegionTag forest book 8 flagR c0823 56 20 := tagJoin side56to66 side66to76
theorem side38to76 : RegionTag forest book 8 flagR c0823 38 38 := tagJoin side38to56 side56to76
theorem side0to76 : RegionTag forest book 8 flagR c0823 0 76 := tagJoin side0to38 side38to76
theorem side76to80 : RegionTag forest book 8 flagR c0823 76 4 := ⟨by decide +kernel⟩
theorem side80to84 : RegionTag forest book 8 flagR c0823 80 4 := ⟨by decide +kernel⟩
theorem side76to84 : RegionTag forest book 8 flagR c0823 76 8 := tagJoin side76to80 side80to84
theorem side84to88 : RegionTag forest book 8 flagR c0823 84 4 := ⟨by decide +kernel⟩
theorem side88to90 : RegionTag forest book 8 flagR c0823 88 2 := ⟨by decide +kernel⟩
theorem side90to94 : RegionTag forest book 8 flagR c0823 90 4 := ⟨by decide +kernel⟩
theorem side88to94 : RegionTag forest book 8 flagR c0823 88 6 := tagJoin side88to90 side90to94
theorem side84to94 : RegionTag forest book 8 flagR c0823 84 10 := tagJoin side84to88 side88to94
theorem side76to94 : RegionTag forest book 8 flagR c0823 76 18 := tagJoin side76to84 side84to94
theorem side94to98 : RegionTag forest book 8 flagR c0823 94 4 := ⟨by decide +kernel⟩
theorem side98to100 : RegionTag forest book 8 flagR c0823 98 2 := ⟨by decide +kernel⟩
theorem side100to104 : RegionTag forest book 8 flagR c0823 100 4 := ⟨by decide +kernel⟩
theorem side98to104 : RegionTag forest book 8 flagR c0823 98 6 := tagJoin side98to100 side100to104
theorem side94to104 : RegionTag forest book 8 flagR c0823 94 10 := tagJoin side94to98 side98to104
theorem side104to108 : RegionTag forest book 8 flagR c0823 104 4 := ⟨by decide +kernel⟩
theorem side108to110 : RegionTag forest book 8 flagR c0823 108 2 := ⟨by decide +kernel⟩
theorem side110to114 : RegionTag forest book 8 flagR c0823 110 4 := ⟨by decide +kernel⟩
theorem side108to114 : RegionTag forest book 8 flagR c0823 108 6 := tagJoin side108to110 side110to114
theorem side104to114 : RegionTag forest book 8 flagR c0823 104 10 := tagJoin side104to108 side108to114
theorem side94to114 : RegionTag forest book 8 flagR c0823 94 20 := tagJoin side94to104 side104to114
theorem side76to114 : RegionTag forest book 8 flagR c0823 76 38 := tagJoin side76to94 side94to114
theorem side114to118 : RegionTag forest book 8 flagR c0823 114 4 := ⟨by decide +kernel⟩
theorem side118to120 : RegionTag forest book 8 flagR c0823 118 2 := ⟨by decide +kernel⟩
theorem side120to124 : RegionTag forest book 8 flagR c0823 120 4 := ⟨by decide +kernel⟩
theorem side118to124 : RegionTag forest book 8 flagR c0823 118 6 := tagJoin side118to120 side120to124
theorem side114to124 : RegionTag forest book 8 flagR c0823 114 10 := tagJoin side114to118 side118to124
theorem side124to128 : RegionTag forest book 8 flagR c0823 124 4 := ⟨by decide +kernel⟩
theorem side128to130 : RegionTag forest book 8 flagR c0823 128 2 := ⟨by decide +kernel⟩
theorem side130to134 : RegionTag forest book 8 flagR c0823 130 4 := ⟨by decide +kernel⟩
theorem side128to134 : RegionTag forest book 8 flagR c0823 128 6 := tagJoin side128to130 side130to134
theorem side124to134 : RegionTag forest book 8 flagR c0823 124 10 := tagJoin side124to128 side128to134
theorem side114to134 : RegionTag forest book 8 flagR c0823 114 20 := tagJoin side114to124 side124to134
theorem side134to138 : RegionTag forest book 8 flagR c0823 134 4 := ⟨by decide +kernel⟩
theorem side138to140 : RegionTag forest book 8 flagR c0823 138 2 := ⟨by decide +kernel⟩
theorem side140to144 : RegionTag forest book 8 flagR c0823 140 4 := ⟨by decide +kernel⟩
theorem side138to144 : RegionTag forest book 8 flagR c0823 138 6 := tagJoin side138to140 side140to144
theorem side134to144 : RegionTag forest book 8 flagR c0823 134 10 := tagJoin side134to138 side138to144
theorem side144to148 : RegionTag forest book 8 flagR c0823 144 4 := ⟨by decide +kernel⟩
theorem side148to150 : RegionTag forest book 8 flagR c0823 148 2 := ⟨by decide +kernel⟩
theorem side150to154 : RegionTag forest book 8 flagR c0823 150 4 := ⟨by decide +kernel⟩
theorem side148to154 : RegionTag forest book 8 flagR c0823 148 6 := tagJoin side148to150 side150to154
theorem side144to154 : RegionTag forest book 8 flagR c0823 144 10 := tagJoin side144to148 side148to154
theorem side134to154 : RegionTag forest book 8 flagR c0823 134 20 := tagJoin side134to144 side144to154
theorem side114to154 : RegionTag forest book 8 flagR c0823 114 40 := tagJoin side114to134 side134to154
theorem side76to154 : RegionTag forest book 8 flagR c0823 76 78 := tagJoin side76to114 side114to154
theorem side0to154 : RegionTag forest book 8 flagR c0823 0 154 := tagJoin side0to76 side76to154
theorem side154to158 : RegionTag forest book 8 flagR c0823 154 4 := ⟨by decide +kernel⟩
theorem side158to162 : RegionTag forest book 8 flagR c0823 158 4 := ⟨by decide +kernel⟩
theorem side154to162 : RegionTag forest book 8 flagR c0823 154 8 := tagJoin side154to158 side158to162
theorem side162to166 : RegionTag forest book 8 flagR c0823 162 4 := ⟨by decide +kernel⟩
theorem side166to168 : RegionTag forest book 8 flagR c0823 166 2 := ⟨by decide +kernel⟩
theorem side168to172 : RegionTag forest book 8 flagR c0823 168 4 := ⟨by decide +kernel⟩
theorem side166to172 : RegionTag forest book 8 flagR c0823 166 6 := tagJoin side166to168 side168to172
theorem side162to172 : RegionTag forest book 8 flagR c0823 162 10 := tagJoin side162to166 side166to172
theorem side154to172 : RegionTag forest book 8 flagR c0823 154 18 := tagJoin side154to162 side162to172
theorem side172to176 : RegionTag forest book 8 flagR c0823 172 4 := ⟨by decide +kernel⟩
theorem side176to178 : RegionTag forest book 8 flagR c0823 176 2 := ⟨by decide +kernel⟩
theorem side178to182 : RegionTag forest book 8 flagR c0823 178 4 := ⟨by decide +kernel⟩
theorem side176to182 : RegionTag forest book 8 flagR c0823 176 6 := tagJoin side176to178 side178to182
theorem side172to182 : RegionTag forest book 8 flagR c0823 172 10 := tagJoin side172to176 side176to182
theorem side182to186 : RegionTag forest book 8 flagR c0823 182 4 := ⟨by decide +kernel⟩
theorem side186to188 : RegionTag forest book 8 flagR c0823 186 2 := ⟨by decide +kernel⟩
theorem side188to192 : RegionTag forest book 8 flagR c0823 188 4 := ⟨by decide +kernel⟩
theorem side186to192 : RegionTag forest book 8 flagR c0823 186 6 := tagJoin side186to188 side188to192
theorem side182to192 : RegionTag forest book 8 flagR c0823 182 10 := tagJoin side182to186 side186to192
theorem side172to192 : RegionTag forest book 8 flagR c0823 172 20 := tagJoin side172to182 side182to192
theorem side154to192 : RegionTag forest book 8 flagR c0823 154 38 := tagJoin side154to172 side172to192
theorem side192to196 : RegionTag forest book 8 flagR c0823 192 4 := ⟨by decide +kernel⟩
theorem side196to200 : RegionTag forest book 8 flagR c0823 196 4 := ⟨by decide +kernel⟩
theorem side192to200 : RegionTag forest book 8 flagR c0823 192 8 := tagJoin side192to196 side196to200
theorem side200to204 : RegionTag forest book 8 flagR c0823 200 4 := ⟨by decide +kernel⟩
theorem side204to206 : RegionTag forest book 8 flagR c0823 204 2 := ⟨by decide +kernel⟩
theorem side206to210 : RegionTag forest book 8 flagR c0823 206 4 := ⟨by decide +kernel⟩
theorem side204to210 : RegionTag forest book 8 flagR c0823 204 6 := tagJoin side204to206 side206to210
theorem side200to210 : RegionTag forest book 8 flagR c0823 200 10 := tagJoin side200to204 side204to210
theorem side192to210 : RegionTag forest book 8 flagR c0823 192 18 := tagJoin side192to200 side200to210
theorem side210to214 : RegionTag forest book 8 flagR c0823 210 4 := ⟨by decide +kernel⟩
theorem side214to216 : RegionTag forest book 8 flagR c0823 214 2 := ⟨by decide +kernel⟩
theorem side216to220 : RegionTag forest book 8 flagR c0823 216 4 := ⟨by decide +kernel⟩
theorem side214to220 : RegionTag forest book 8 flagR c0823 214 6 := tagJoin side214to216 side216to220
theorem side210to220 : RegionTag forest book 8 flagR c0823 210 10 := tagJoin side210to214 side214to220
theorem side220to224 : RegionTag forest book 8 flagR c0823 220 4 := ⟨by decide +kernel⟩
theorem side224to226 : RegionTag forest book 8 flagR c0823 224 2 := ⟨by decide +kernel⟩
theorem side226to230 : RegionTag forest book 8 flagR c0823 226 4 := ⟨by decide +kernel⟩
theorem side224to230 : RegionTag forest book 8 flagR c0823 224 6 := tagJoin side224to226 side226to230
theorem side220to230 : RegionTag forest book 8 flagR c0823 220 10 := tagJoin side220to224 side224to230
theorem side210to230 : RegionTag forest book 8 flagR c0823 210 20 := tagJoin side210to220 side220to230
theorem side192to230 : RegionTag forest book 8 flagR c0823 192 38 := tagJoin side192to210 side210to230
theorem side154to230 : RegionTag forest book 8 flagR c0823 154 76 := tagJoin side154to192 side192to230
theorem side230to234 : RegionTag forest book 8 flagR c0823 230 4 := ⟨by decide +kernel⟩
theorem side234to238 : RegionTag forest book 8 flagR c0823 234 4 := ⟨by decide +kernel⟩
theorem side230to238 : RegionTag forest book 8 flagR c0823 230 8 := tagJoin side230to234 side234to238
theorem side238to242 : RegionTag forest book 8 flagR c0823 238 4 := ⟨by decide +kernel⟩
theorem side242to244 : RegionTag forest book 8 flagR c0823 242 2 := ⟨by decide +kernel⟩
theorem side244to248 : RegionTag forest book 8 flagR c0823 244 4 := ⟨by decide +kernel⟩
theorem side242to248 : RegionTag forest book 8 flagR c0823 242 6 := tagJoin side242to244 side244to248
theorem side238to248 : RegionTag forest book 8 flagR c0823 238 10 := tagJoin side238to242 side242to248
theorem side230to248 : RegionTag forest book 8 flagR c0823 230 18 := tagJoin side230to238 side238to248
theorem side248to252 : RegionTag forest book 8 flagR c0823 248 4 := ⟨by decide +kernel⟩
theorem side252to254 : RegionTag forest book 8 flagR c0823 252 2 := ⟨by decide +kernel⟩
theorem side254to258 : RegionTag forest book 8 flagR c0823 254 4 := ⟨by decide +kernel⟩
theorem side252to258 : RegionTag forest book 8 flagR c0823 252 6 := tagJoin side252to254 side254to258
theorem side248to258 : RegionTag forest book 8 flagR c0823 248 10 := tagJoin side248to252 side252to258
theorem side258to262 : RegionTag forest book 8 flagR c0823 258 4 := ⟨by decide +kernel⟩
theorem side262to264 : RegionTag forest book 8 flagR c0823 262 2 := ⟨by decide +kernel⟩
theorem side264to268 : RegionTag forest book 8 flagR c0823 264 4 := ⟨by decide +kernel⟩
theorem side262to268 : RegionTag forest book 8 flagR c0823 262 6 := tagJoin side262to264 side264to268
theorem side258to268 : RegionTag forest book 8 flagR c0823 258 10 := tagJoin side258to262 side262to268
theorem side248to268 : RegionTag forest book 8 flagR c0823 248 20 := tagJoin side248to258 side258to268
theorem side230to268 : RegionTag forest book 8 flagR c0823 230 38 := tagJoin side230to248 side248to268
theorem side268to272 : RegionTag forest book 8 flagR c0823 268 4 := ⟨by decide +kernel⟩
theorem side272to274 : RegionTag forest book 8 flagR c0823 272 2 := ⟨by decide +kernel⟩
theorem side274to278 : RegionTag forest book 8 flagR c0823 274 4 := ⟨by decide +kernel⟩
theorem side272to278 : RegionTag forest book 8 flagR c0823 272 6 := tagJoin side272to274 side274to278
theorem side268to278 : RegionTag forest book 8 flagR c0823 268 10 := tagJoin side268to272 side272to278
theorem side278to282 : RegionTag forest book 8 flagR c0823 278 4 := ⟨by decide +kernel⟩
theorem side282to284 : RegionTag forest book 8 flagR c0823 282 2 := ⟨by decide +kernel⟩
theorem side284to288 : RegionTag forest book 8 flagR c0823 284 4 := ⟨by decide +kernel⟩
theorem side282to288 : RegionTag forest book 8 flagR c0823 282 6 := tagJoin side282to284 side284to288
theorem side278to288 : RegionTag forest book 8 flagR c0823 278 10 := tagJoin side278to282 side282to288
theorem side268to288 : RegionTag forest book 8 flagR c0823 268 20 := tagJoin side268to278 side278to288
theorem side288to292 : RegionTag forest book 8 flagR c0823 288 4 := ⟨by decide +kernel⟩
theorem side292to294 : RegionTag forest book 8 flagR c0823 292 2 := ⟨by decide +kernel⟩
theorem side294to298 : RegionTag forest book 8 flagR c0823 294 4 := ⟨by decide +kernel⟩
theorem side292to298 : RegionTag forest book 8 flagR c0823 292 6 := tagJoin side292to294 side294to298
theorem side288to298 : RegionTag forest book 8 flagR c0823 288 10 := tagJoin side288to292 side292to298
theorem side298to302 : RegionTag forest book 8 flagR c0823 298 4 := ⟨by decide +kernel⟩
theorem side302to304 : RegionTag forest book 8 flagR c0823 302 2 := ⟨by decide +kernel⟩
theorem side304to308 : RegionTag forest book 8 flagR c0823 304 4 := ⟨by decide +kernel⟩
theorem side302to308 : RegionTag forest book 8 flagR c0823 302 6 := tagJoin side302to304 side304to308
theorem side298to308 : RegionTag forest book 8 flagR c0823 298 10 := tagJoin side298to302 side302to308
theorem side288to308 : RegionTag forest book 8 flagR c0823 288 20 := tagJoin side288to298 side298to308
theorem side268to308 : RegionTag forest book 8 flagR c0823 268 40 := tagJoin side268to288 side288to308
theorem side230to308 : RegionTag forest book 8 flagR c0823 230 78 := tagJoin side230to268 side268to308
theorem side154to308 : RegionTag forest book 8 flagR c0823 154 154 := tagJoin side154to230 side230to308
theorem side0to308 : RegionTag forest book 8 flagR c0823 0 308 := tagJoin side0to154 side154to308

theorem complete : Complete forest book 8 paymentL paymentR flagL flagR c0823 :=
  tagFinish colsCount clean funds okforest side0to308

end EdenSeven.R08230
#print axioms EdenSeven.R08230.complete
