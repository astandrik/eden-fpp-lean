import Q7STag
import Q7SForest15310
import Q7SRaw1531

namespace EdenSeven.R15310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

theorem colsCount : c1531.length = 336 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel

private theorem leafOk {p : Cut → Bool} {r : Cut} {n w : Nat} (v : p r = true) :
    LeftTag p (.piece n w r) := ⟨v⟩

private theorem firstBool {x y : Bool} : (x && y) = true → x = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.1
private theorem sndBool {x y : Bool} : (x && y) = true → y = true :=
  by intro h; rw [Bool.and_eq_true] at h; exact h.2
private theorem train0 : ((leftPass book paymentL 15 flagL) item0 && ((leftPass book paymentL 15 flagL) item1 && ((leftPass book paymentL 15 flagL) item2 && ((leftPass book paymentL 15 flagL) item3 && ((leftPass book paymentL 15 flagL) item4 && ((leftPass book paymentL 15 flagL) item5 && ((leftPass book paymentL 15 flagL) item6 && ((leftPass book paymentL 15 flagL) item7 && ((leftPass book paymentL 15 flagL) item8 && ((leftPass book paymentL 15 flagL) item9)))))))))) = true := by decide +kernel
private theorem itemOk0 : (leftPass book paymentL 15 flagL) item0 = true := firstBool train0
private theorem itemOk1 : (leftPass book paymentL 15 flagL) item1 = true := firstBool (sndBool train0)
private theorem itemOk2 : (leftPass book paymentL 15 flagL) item2 = true := firstBool (sndBool (sndBool train0))
private theorem itemOk3 : (leftPass book paymentL 15 flagL) item3 = true := firstBool (sndBool (sndBool (sndBool train0)))
private theorem itemOk4 : (leftPass book paymentL 15 flagL) item4 = true := firstBool (sndBool (sndBool (sndBool (sndBool train0))))
private theorem itemOk5 : (leftPass book paymentL 15 flagL) item5 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))
private theorem itemOk6 : (leftPass book paymentL 15 flagL) item6 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))
private theorem itemOk7 : (leftPass book paymentL 15 flagL) item7 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))
private theorem itemOk8 : (leftPass book paymentL 15 flagL) item8 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0))))))))
private theorem itemOk9 : (leftPass book paymentL 15 flagL) item9 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train0)))))))))
private theorem train10 : ((leftPass book paymentL 15 flagL) item10 && ((leftPass book paymentL 15 flagL) item11 && ((leftPass book paymentL 15 flagL) item12 && ((leftPass book paymentL 15 flagL) item13 && ((leftPass book paymentL 15 flagL) item14 && ((leftPass book paymentL 15 flagL) item15 && ((leftPass book paymentL 15 flagL) item16 && ((leftPass book paymentL 15 flagL) item17 && ((leftPass book paymentL 15 flagL) item18 && ((leftPass book paymentL 15 flagL) item19)))))))))) = true := by decide +kernel
private theorem itemOk10 : (leftPass book paymentL 15 flagL) item10 = true := firstBool train10
private theorem itemOk11 : (leftPass book paymentL 15 flagL) item11 = true := firstBool (sndBool train10)
private theorem itemOk12 : (leftPass book paymentL 15 flagL) item12 = true := firstBool (sndBool (sndBool train10))
private theorem itemOk13 : (leftPass book paymentL 15 flagL) item13 = true := firstBool (sndBool (sndBool (sndBool train10)))
private theorem itemOk14 : (leftPass book paymentL 15 flagL) item14 = true := firstBool (sndBool (sndBool (sndBool (sndBool train10))))
private theorem itemOk15 : (leftPass book paymentL 15 flagL) item15 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))
private theorem itemOk16 : (leftPass book paymentL 15 flagL) item16 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))
private theorem itemOk17 : (leftPass book paymentL 15 flagL) item17 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))
private theorem itemOk18 : (leftPass book paymentL 15 flagL) item18 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10))))))))
private theorem itemOk19 : (leftPass book paymentL 15 flagL) item19 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train10)))))))))
private theorem train20 : ((leftPass book paymentL 15 flagL) item20 && ((leftPass book paymentL 15 flagL) item21 && ((leftPass book paymentL 15 flagL) item22 && ((leftPass book paymentL 15 flagL) item23 && ((leftPass book paymentL 15 flagL) item24 && ((leftPass book paymentL 15 flagL) item25 && ((leftPass book paymentL 15 flagL) item26 && ((leftPass book paymentL 15 flagL) item27 && ((leftPass book paymentL 15 flagL) item28 && ((leftPass book paymentL 15 flagL) item29)))))))))) = true := by decide +kernel
private theorem itemOk20 : (leftPass book paymentL 15 flagL) item20 = true := firstBool train20
private theorem itemOk21 : (leftPass book paymentL 15 flagL) item21 = true := firstBool (sndBool train20)
private theorem itemOk22 : (leftPass book paymentL 15 flagL) item22 = true := firstBool (sndBool (sndBool train20))
private theorem itemOk23 : (leftPass book paymentL 15 flagL) item23 = true := firstBool (sndBool (sndBool (sndBool train20)))
private theorem itemOk24 : (leftPass book paymentL 15 flagL) item24 = true := firstBool (sndBool (sndBool (sndBool (sndBool train20))))
private theorem itemOk25 : (leftPass book paymentL 15 flagL) item25 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))
private theorem itemOk26 : (leftPass book paymentL 15 flagL) item26 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))
private theorem itemOk27 : (leftPass book paymentL 15 flagL) item27 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))
private theorem itemOk28 : (leftPass book paymentL 15 flagL) item28 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20))))))))
private theorem itemOk29 : (leftPass book paymentL 15 flagL) item29 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train20)))))))))
private theorem train30 : ((leftPass book paymentL 15 flagL) item30 && ((leftPass book paymentL 15 flagL) item31 && ((leftPass book paymentL 15 flagL) item32 && ((leftPass book paymentL 15 flagL) item33 && ((leftPass book paymentL 15 flagL) item34 && ((leftPass book paymentL 15 flagL) item35 && ((leftPass book paymentL 15 flagL) item36 && ((leftPass book paymentL 15 flagL) item37 && ((leftPass book paymentL 15 flagL) item38 && ((leftPass book paymentL 15 flagL) item39)))))))))) = true := by decide +kernel
private theorem itemOk30 : (leftPass book paymentL 15 flagL) item30 = true := firstBool train30
private theorem itemOk31 : (leftPass book paymentL 15 flagL) item31 = true := firstBool (sndBool train30)
private theorem itemOk32 : (leftPass book paymentL 15 flagL) item32 = true := firstBool (sndBool (sndBool train30))
private theorem itemOk33 : (leftPass book paymentL 15 flagL) item33 = true := firstBool (sndBool (sndBool (sndBool train30)))
private theorem itemOk34 : (leftPass book paymentL 15 flagL) item34 = true := firstBool (sndBool (sndBool (sndBool (sndBool train30))))
private theorem itemOk35 : (leftPass book paymentL 15 flagL) item35 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))
private theorem itemOk36 : (leftPass book paymentL 15 flagL) item36 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))
private theorem itemOk37 : (leftPass book paymentL 15 flagL) item37 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))
private theorem itemOk38 : (leftPass book paymentL 15 flagL) item38 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30))))))))
private theorem itemOk39 : (leftPass book paymentL 15 flagL) item39 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train30)))))))))
private theorem train40 : ((leftPass book paymentL 15 flagL) item40 && ((leftPass book paymentL 15 flagL) item41 && ((leftPass book paymentL 15 flagL) item42 && ((leftPass book paymentL 15 flagL) item43 && ((leftPass book paymentL 15 flagL) item44 && ((leftPass book paymentL 15 flagL) item45 && ((leftPass book paymentL 15 flagL) item46 && ((leftPass book paymentL 15 flagL) item47 && ((leftPass book paymentL 15 flagL) item48 && ((leftPass book paymentL 15 flagL) item49)))))))))) = true := by decide +kernel
private theorem itemOk40 : (leftPass book paymentL 15 flagL) item40 = true := firstBool train40
private theorem itemOk41 : (leftPass book paymentL 15 flagL) item41 = true := firstBool (sndBool train40)
private theorem itemOk42 : (leftPass book paymentL 15 flagL) item42 = true := firstBool (sndBool (sndBool train40))
private theorem itemOk43 : (leftPass book paymentL 15 flagL) item43 = true := firstBool (sndBool (sndBool (sndBool train40)))
private theorem itemOk44 : (leftPass book paymentL 15 flagL) item44 = true := firstBool (sndBool (sndBool (sndBool (sndBool train40))))
private theorem itemOk45 : (leftPass book paymentL 15 flagL) item45 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))
private theorem itemOk46 : (leftPass book paymentL 15 flagL) item46 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))
private theorem itemOk47 : (leftPass book paymentL 15 flagL) item47 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))
private theorem itemOk48 : (leftPass book paymentL 15 flagL) item48 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40))))))))
private theorem itemOk49 : (leftPass book paymentL 15 flagL) item49 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train40)))))))))
private theorem train50 : ((leftPass book paymentL 15 flagL) item50 && ((leftPass book paymentL 15 flagL) item51 && ((leftPass book paymentL 15 flagL) item52 && ((leftPass book paymentL 15 flagL) item53 && ((leftPass book paymentL 15 flagL) item54 && ((leftPass book paymentL 15 flagL) item55 && ((leftPass book paymentL 15 flagL) item56 && ((leftPass book paymentL 15 flagL) item57 && ((leftPass book paymentL 15 flagL) item58 && ((leftPass book paymentL 15 flagL) item59)))))))))) = true := by decide +kernel
private theorem itemOk50 : (leftPass book paymentL 15 flagL) item50 = true := firstBool train50
private theorem itemOk51 : (leftPass book paymentL 15 flagL) item51 = true := firstBool (sndBool train50)
private theorem itemOk52 : (leftPass book paymentL 15 flagL) item52 = true := firstBool (sndBool (sndBool train50))
private theorem itemOk53 : (leftPass book paymentL 15 flagL) item53 = true := firstBool (sndBool (sndBool (sndBool train50)))
private theorem itemOk54 : (leftPass book paymentL 15 flagL) item54 = true := firstBool (sndBool (sndBool (sndBool (sndBool train50))))
private theorem itemOk55 : (leftPass book paymentL 15 flagL) item55 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))
private theorem itemOk56 : (leftPass book paymentL 15 flagL) item56 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))
private theorem itemOk57 : (leftPass book paymentL 15 flagL) item57 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))
private theorem itemOk58 : (leftPass book paymentL 15 flagL) item58 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50))))))))
private theorem itemOk59 : (leftPass book paymentL 15 flagL) item59 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train50)))))))))
private theorem train60 : ((leftPass book paymentL 15 flagL) item60 && ((leftPass book paymentL 15 flagL) item61 && ((leftPass book paymentL 15 flagL) item62 && ((leftPass book paymentL 15 flagL) item63 && ((leftPass book paymentL 15 flagL) item64 && ((leftPass book paymentL 15 flagL) item65 && ((leftPass book paymentL 15 flagL) item66 && ((leftPass book paymentL 15 flagL) item67 && ((leftPass book paymentL 15 flagL) item68 && ((leftPass book paymentL 15 flagL) item69)))))))))) = true := by decide +kernel
private theorem itemOk60 : (leftPass book paymentL 15 flagL) item60 = true := firstBool train60
private theorem itemOk61 : (leftPass book paymentL 15 flagL) item61 = true := firstBool (sndBool train60)
private theorem itemOk62 : (leftPass book paymentL 15 flagL) item62 = true := firstBool (sndBool (sndBool train60))
private theorem itemOk63 : (leftPass book paymentL 15 flagL) item63 = true := firstBool (sndBool (sndBool (sndBool train60)))
private theorem itemOk64 : (leftPass book paymentL 15 flagL) item64 = true := firstBool (sndBool (sndBool (sndBool (sndBool train60))))
private theorem itemOk65 : (leftPass book paymentL 15 flagL) item65 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))
private theorem itemOk66 : (leftPass book paymentL 15 flagL) item66 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))
private theorem itemOk67 : (leftPass book paymentL 15 flagL) item67 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))
private theorem itemOk68 : (leftPass book paymentL 15 flagL) item68 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60))))))))
private theorem itemOk69 : (leftPass book paymentL 15 flagL) item69 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train60)))))))))
private theorem train70 : ((leftPass book paymentL 15 flagL) item70 && ((leftPass book paymentL 15 flagL) item71 && ((leftPass book paymentL 15 flagL) item72 && ((leftPass book paymentL 15 flagL) item73 && ((leftPass book paymentL 15 flagL) item74 && ((leftPass book paymentL 15 flagL) item75 && ((leftPass book paymentL 15 flagL) item76 && ((leftPass book paymentL 15 flagL) item77 && ((leftPass book paymentL 15 flagL) item78 && ((leftPass book paymentL 15 flagL) item79)))))))))) = true := by decide +kernel
private theorem itemOk70 : (leftPass book paymentL 15 flagL) item70 = true := firstBool train70
private theorem itemOk71 : (leftPass book paymentL 15 flagL) item71 = true := firstBool (sndBool train70)
private theorem itemOk72 : (leftPass book paymentL 15 flagL) item72 = true := firstBool (sndBool (sndBool train70))
private theorem itemOk73 : (leftPass book paymentL 15 flagL) item73 = true := firstBool (sndBool (sndBool (sndBool train70)))
private theorem itemOk74 : (leftPass book paymentL 15 flagL) item74 = true := firstBool (sndBool (sndBool (sndBool (sndBool train70))))
private theorem itemOk75 : (leftPass book paymentL 15 flagL) item75 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))
private theorem itemOk76 : (leftPass book paymentL 15 flagL) item76 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))
private theorem itemOk77 : (leftPass book paymentL 15 flagL) item77 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))
private theorem itemOk78 : (leftPass book paymentL 15 flagL) item78 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70))))))))
private theorem itemOk79 : (leftPass book paymentL 15 flagL) item79 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train70)))))))))
private theorem train80 : ((leftPass book paymentL 15 flagL) item80 && ((leftPass book paymentL 15 flagL) item81 && ((leftPass book paymentL 15 flagL) item82 && ((leftPass book paymentL 15 flagL) item83 && ((leftPass book paymentL 15 flagL) item84 && ((leftPass book paymentL 15 flagL) item85 && ((leftPass book paymentL 15 flagL) item86 && ((leftPass book paymentL 15 flagL) item87 && ((leftPass book paymentL 15 flagL) item88 && ((leftPass book paymentL 15 flagL) item89)))))))))) = true := by decide +kernel
private theorem itemOk80 : (leftPass book paymentL 15 flagL) item80 = true := firstBool train80
private theorem itemOk81 : (leftPass book paymentL 15 flagL) item81 = true := firstBool (sndBool train80)
private theorem itemOk82 : (leftPass book paymentL 15 flagL) item82 = true := firstBool (sndBool (sndBool train80))
private theorem itemOk83 : (leftPass book paymentL 15 flagL) item83 = true := firstBool (sndBool (sndBool (sndBool train80)))
private theorem itemOk84 : (leftPass book paymentL 15 flagL) item84 = true := firstBool (sndBool (sndBool (sndBool (sndBool train80))))
private theorem itemOk85 : (leftPass book paymentL 15 flagL) item85 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))
private theorem itemOk86 : (leftPass book paymentL 15 flagL) item86 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))
private theorem itemOk87 : (leftPass book paymentL 15 flagL) item87 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))
private theorem itemOk88 : (leftPass book paymentL 15 flagL) item88 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80))))))))
private theorem itemOk89 : (leftPass book paymentL 15 flagL) item89 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train80)))))))))
private theorem train90 : ((leftPass book paymentL 15 flagL) item90 && ((leftPass book paymentL 15 flagL) item91 && ((leftPass book paymentL 15 flagL) item92 && ((leftPass book paymentL 15 flagL) item93 && ((leftPass book paymentL 15 flagL) item94 && ((leftPass book paymentL 15 flagL) item95 && ((leftPass book paymentL 15 flagL) item96 && ((leftPass book paymentL 15 flagL) item97 && ((leftPass book paymentL 15 flagL) item98 && ((leftPass book paymentL 15 flagL) item99)))))))))) = true := by decide +kernel
private theorem itemOk90 : (leftPass book paymentL 15 flagL) item90 = true := firstBool train90
private theorem itemOk91 : (leftPass book paymentL 15 flagL) item91 = true := firstBool (sndBool train90)
private theorem itemOk92 : (leftPass book paymentL 15 flagL) item92 = true := firstBool (sndBool (sndBool train90))
private theorem itemOk93 : (leftPass book paymentL 15 flagL) item93 = true := firstBool (sndBool (sndBool (sndBool train90)))
private theorem itemOk94 : (leftPass book paymentL 15 flagL) item94 = true := firstBool (sndBool (sndBool (sndBool (sndBool train90))))
private theorem itemOk95 : (leftPass book paymentL 15 flagL) item95 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))
private theorem itemOk96 : (leftPass book paymentL 15 flagL) item96 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90))))))
private theorem itemOk97 : (leftPass book paymentL 15 flagL) item97 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))))
private theorem itemOk98 : (leftPass book paymentL 15 flagL) item98 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90))))))))
private theorem itemOk99 : (leftPass book paymentL 15 flagL) item99 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train90)))))))))
private theorem train100 : ((leftPass book paymentL 15 flagL) item100 && ((leftPass book paymentL 15 flagL) item101 && ((leftPass book paymentL 15 flagL) item102 && ((leftPass book paymentL 15 flagL) item103 && ((leftPass book paymentL 15 flagL) item104 && ((leftPass book paymentL 15 flagL) item105 && ((leftPass book paymentL 15 flagL) item106 && ((leftPass book paymentL 15 flagL) item107 && ((leftPass book paymentL 15 flagL) item108 && ((leftPass book paymentL 15 flagL) item109)))))))))) = true := by decide +kernel
private theorem itemOk100 : (leftPass book paymentL 15 flagL) item100 = true := firstBool train100
private theorem itemOk101 : (leftPass book paymentL 15 flagL) item101 = true := firstBool (sndBool train100)
private theorem itemOk102 : (leftPass book paymentL 15 flagL) item102 = true := firstBool (sndBool (sndBool train100))
private theorem itemOk103 : (leftPass book paymentL 15 flagL) item103 = true := firstBool (sndBool (sndBool (sndBool train100)))
private theorem itemOk104 : (leftPass book paymentL 15 flagL) item104 = true := firstBool (sndBool (sndBool (sndBool (sndBool train100))))
private theorem itemOk105 : (leftPass book paymentL 15 flagL) item105 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train100)))))
private theorem itemOk106 : (leftPass book paymentL 15 flagL) item106 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train100))))))
private theorem itemOk107 : (leftPass book paymentL 15 flagL) item107 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train100)))))))
private theorem itemOk108 : (leftPass book paymentL 15 flagL) item108 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train100))))))))
private theorem itemOk109 : (leftPass book paymentL 15 flagL) item109 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train100)))))))))
private theorem train110 : ((leftPass book paymentL 15 flagL) item110 && ((leftPass book paymentL 15 flagL) item111 && ((leftPass book paymentL 15 flagL) item112 && ((leftPass book paymentL 15 flagL) item113 && ((leftPass book paymentL 15 flagL) item114 && ((leftPass book paymentL 15 flagL) item115 && ((leftPass book paymentL 15 flagL) item116 && ((leftPass book paymentL 15 flagL) item117 && ((leftPass book paymentL 15 flagL) item118))))))))) = true := by decide +kernel
private theorem itemOk110 : (leftPass book paymentL 15 flagL) item110 = true := firstBool train110
private theorem itemOk111 : (leftPass book paymentL 15 flagL) item111 = true := firstBool (sndBool train110)
private theorem itemOk112 : (leftPass book paymentL 15 flagL) item112 = true := firstBool (sndBool (sndBool train110))
private theorem itemOk113 : (leftPass book paymentL 15 flagL) item113 = true := firstBool (sndBool (sndBool (sndBool train110)))
private theorem itemOk114 : (leftPass book paymentL 15 flagL) item114 = true := firstBool (sndBool (sndBool (sndBool (sndBool train110))))
private theorem itemOk115 : (leftPass book paymentL 15 flagL) item115 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool train110)))))
private theorem itemOk116 : (leftPass book paymentL 15 flagL) item116 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train110))))))
private theorem itemOk117 : (leftPass book paymentL 15 flagL) item117 = true := firstBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train110)))))))
private theorem itemOk118 : (leftPass book paymentL 15 flagL) item118 = true := (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool (sndBool train110))))))))
theorem okbranch69 : LeftTag (leftPass book paymentL 15 flagL) branch69 := (tagTree (k:=6) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item0 6007 p5 itemOk0) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item5 7239 p9 itemOk5) (@leafOk (leftPass book paymentL 15 flagL) item13 6161 p12 itemOk13))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item118 7239 p9 itemOk118) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item117 7239 p9 itemOk117) (@leafOk (leftPass book paymentL 15 flagL) item107 5391 p16 itemOk107)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item80 6007 p5 itemOk80) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item102 6007 p36 itemOk102) (@leafOk (leftPass book paymentL 15 flagL) item79 6623 p38 itemOk79))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item93 9091 p57 itemOk93) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item89 5391 p16 itemOk89) (@leafOk (leftPass book paymentL 15 flagL) item109 8473 p68 itemOk109)))))
theorem okbranch231 : LeftTag (leftPass book paymentL 15 flagL) branch231 := (tagTree (k:=3714) (tagTree (k:=13) (tagTree (k:=5) (@leafOk (leftPass book paymentL 15 flagL) item110 7856 p96 itemOk110) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item90 6615 p110 itemOk90) (@leafOk (leftPass book paymentL 15 flagL) item108 4160 p139 itemOk108))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item88 6757 p149 itemOk88) (tagTree (k:=3690) (@leafOk (leftPass book paymentL 15 flagL) item73 4161 p182 itemOk73) (@leafOk (leftPass book paymentL 15 flagL) item106 3834 p208 itemOk106)))) (tagTree (k:=1829) (tagTree (k:=598) (@leafOk (leftPass book paymentL 15 flagL) item72 2312 p215 itemOk72) (tagTree (k:=1224) (@leafOk (leftPass book paymentL 15 flagL) item111 2465 p220 itemOk111) (@leafOk (leftPass book paymentL 15 flagL) item105 1695 p223 itemOk105))) (tagTree (k:=610) (tagTree (k:=604) (@leafOk (leftPass book paymentL 15 flagL) item94 2926 p227 itemOk94) (@leafOk (leftPass book paymentL 15 flagL) item2 463 p13 itemOk2)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item81 771 p229 itemOk81) (@leafOk (leftPass book paymentL 15 flagL) item101 463 p13 itemOk101)))))
theorem okbranch232 : LeftTag (leftPass book paymentL 15 flagL) branch232 := (tagTree (k:=13) okbranch69 okbranch231)
theorem okbranch290 : LeftTag (leftPass book paymentL 15 flagL) branch290 := (tagTree (k:=756) (tagTree (k:=597) (tagTree (k:=9) (@leafOk (leftPass book paymentL 15 flagL) item92 2298 p235 itemOk92) (tagTree (k:=128) (@leafOk (leftPass book paymentL 15 flagL) item48 3550 p256 itemOk48) (@leafOk (leftPass book paymentL 15 flagL) item14 925 p58 itemOk14))) (tagTree (k:=7) (@leafOk (leftPass book paymentL 15 flagL) item4 463 p13 itemOk4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item99 925 p259 itemOk99) (@leafOk (leftPass book paymentL 15 flagL) item86 463 p262 itemOk86)))) (tagTree (k:=459) (tagTree (k:=457) (@leafOk (leftPass book paymentL 15 flagL) item103 925 p264 itemOk103) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item3 463 p13 itemOk3) (@leafOk (leftPass book paymentL 15 flagL) item6 463 p13 itemOk6))) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item12 1233 p267 itemOk12) (@leafOk (leftPass book paymentL 15 flagL) item115 1 1 itemOk115)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item114 463 p13 itemOk114) (@leafOk (leftPass book paymentL 15 flagL) item87 2319 p286 itemOk87)))))
theorem okbranch300 : LeftTag (leftPass book paymentL 15 flagL) branch300 := (tagTree (k:=613) (tagTree (k:=610) (tagTree (k:=149) (@leafOk (leftPass book paymentL 15 flagL) item85 2320 p295 itemOk85) (tagTree (k:=460) (@leafOk (leftPass book paymentL 15 flagL) item113 309 p1 itemOk113) (@leafOk (leftPass book paymentL 15 flagL) item7 463 p13 itemOk7))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item11 463 p13 itemOk11) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item116 463 p13 itemOk116) (@leafOk (leftPass book paymentL 15 flagL) item101 463 p263 itemOk101)))) (tagTree (k:=614) (tagTree (k:=9) (@leafOk (leftPass book paymentL 15 flagL) item112 463 p13 itemOk112) (tagTree (k:=144) (@leafOk (leftPass book paymentL 15 flagL) item98 464 p65 itemOk98) (@leafOk (leftPass book paymentL 15 flagL) item97 155 p0 itemOk97))) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item10 463 p13 itemOk10) (@leafOk (leftPass book paymentL 15 flagL) item17 463 p13 itemOk17)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item22 463 p13 itemOk22) (@leafOk (leftPass book paymentL 15 flagL) item95 463 p13 itemOk95)))))
theorem okbranch301 : LeftTag (leftPass book paymentL 15 flagL) branch301 := (tagTree (k:=1221) okbranch290 okbranch300)
theorem okbranch302 : LeftTag (leftPass book paymentL 15 flagL) branch302 := (tagTree (k:=6179) okbranch232 okbranch301)
theorem okbranch427 : LeftTag (leftPass book paymentL 15 flagL) branch427 := (tagTree (k:=617) (tagTree (k:=610) (tagTree (k:=146) (@leafOk (leftPass book paymentL 15 flagL) item78 1695 p307 itemOk78) (tagTree (k:=463) (@leafOk (leftPass book paymentL 15 flagL) item8 309 p1 itemOk8) (@leafOk (leftPass book paymentL 15 flagL) item9 463 p13 itemOk9))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item18 1079 p39 itemOk18) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item21 463 p13 itemOk21) (@leafOk (leftPass book paymentL 15 flagL) item28 463 p13 itemOk28)))) (tagTree (k:=610) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item75 1693 p318 itemOk75) (tagTree (k:=150) (@leafOk (leftPass book paymentL 15 flagL) item84 1075 p321 itemOk84) (@leafOk (leftPass book paymentL 15 flagL) item82 309 p43 itemOk82))) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item19 463 p13 itemOk19) (@leafOk (leftPass book paymentL 15 flagL) item29 309 p43 itemOk29)) (tagTree (k:=24) (@leafOk (leftPass book paymentL 15 flagL) item33 1541 p323 itemOk33) (@leafOk (leftPass book paymentL 15 flagL) item46 5398 p419 itemOk46)))))
theorem okbranch471 : LeftTag (leftPass book paymentL 15 flagL) branch471 := (tagTree (k:=461) (tagTree (k:=160) (tagTree (k:=4) (@leafOk (leftPass book paymentL 15 flagL) item27 771 p265 itemOk27) (tagTree (k:=21) (@leafOk (leftPass book paymentL 15 flagL) item76 317 p422 itemOk76) (@leafOk (leftPass book paymentL 15 flagL) item47 2150 p437 itemOk47))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item71 1395 p455 itemOk71) (tagTree (k:=147) (@leafOk (leftPass book paymentL 15 flagL) item77 157 p151 itemOk77) (@leafOk (leftPass book paymentL 15 flagL) item26 925 p456 itemOk26)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item20 463 p13 itemOk20) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item23 463 p263 itemOk23) (@leafOk (leftPass book paymentL 15 flagL) item32 1233 p458 itemOk32))) (tagTree (k:=152) (tagTree (k:=6) (@leafOk (leftPass book paymentL 15 flagL) item39 1849 p460 itemOk39) (@leafOk (leftPass book paymentL 15 flagL) item74 468 p462 itemOk74)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item25 771 p265 itemOk25) (@leafOk (leftPass book paymentL 15 flagL) item38 1 1 itemOk38)))))
theorem okbranch472 : LeftTag (leftPass book paymentL 15 flagL) branch472 := (tagTree (k:=1382) okbranch427 okbranch471)
theorem okbranch496 : LeftTag (leftPass book paymentL 15 flagL) branch496 := (tagTree (k:=463) (tagTree (k:=306) (tagTree (k:=152) (@leafOk (leftPass book paymentL 15 flagL) item70 771 p216 itemOk70) (tagTree (k:=153) (@leafOk (leftPass book paymentL 15 flagL) item34 1849 p465 itemOk34) (@leafOk (leftPass book paymentL 15 flagL) item30 1233 p466 itemOk30))) (tagTree (k:=155) (@leafOk (leftPass book paymentL 15 flagL) item35 1 1 itemOk35) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item42 1849 p467 itemOk42) (@leafOk (leftPass book paymentL 15 flagL) item54 1541 p468 itemOk54)))) (tagTree (k:=152) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item62 1695 p470 itemOk62) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item67 1080 p478 itemOk67) (@leafOk (leftPass book paymentL 15 flagL) item68 1085 p482 itemOk68))) (tagTree (k:=307) (tagTree (k:=305) (@leafOk (leftPass book paymentL 15 flagL) item40 2157 p485 itemOk40) (@leafOk (leftPass book paymentL 15 flagL) item24 1 1 itemOk24)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item36 1 1 itemOk36) (@leafOk (leftPass book paymentL 15 flagL) item49 1 1 itemOk49)))))
theorem okbranch514 : LeftTag (leftPass book paymentL 15 flagL) branch514 := (tagTree (k:=307) (tagTree (k:=7) (tagTree (k:=5) (@leafOk (leftPass book paymentL 15 flagL) item51 1849 p460 itemOk51) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item63 4159 p487 itemOk63) (@leafOk (leftPass book paymentL 15 flagL) item56 4159 p487 itemOk56))) (tagTree (k:=22) (@leafOk (leftPass book paymentL 15 flagL) item58 4160 p498 itemOk58) (tagTree (k:=122) (@leafOk (leftPass book paymentL 15 flagL) item45 3543 p8 itemOk45) (@leafOk (leftPass book paymentL 15 flagL) item31 155 p0 itemOk31)))) (tagTree (k:=311) (tagTree (k:=153) (@leafOk (leftPass book paymentL 15 flagL) item41 1233 p466 itemOk41) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item37 617 p459 itemOk37) (@leafOk (leftPass book paymentL 15 flagL) item50 1849 p460 itemOk50))) (tagTree (k:=5) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item65 2927 p4 itemOk65) (@leafOk (leftPass book paymentL 15 flagL) item66 3543 p502 itemOk66)) (tagTree (k:=23) (@leafOk (leftPass book paymentL 15 flagL) item55 3543 p8 itemOk55) (@leafOk (leftPass book paymentL 15 flagL) item44 2311 p40 itemOk44)))))
theorem okbranch515 : LeftTag (leftPass book paymentL 15 flagL) branch515 := (tagTree (k:=1078) okbranch496 okbranch514)
theorem okbranch516 : LeftTag (leftPass book paymentL 15 flagL) branch516 := (tagTree (k:=2002) okbranch472 okbranch515)
theorem okbranch517 : LeftTag (leftPass book paymentL 15 flagL) branch517 := (tagTree (k:=8634) okbranch302 okbranch516)
theorem okbranch526 : LeftTag (leftPass book paymentL 15 flagL) branch526 := (tagTree (k:=9229) (tagTree (k:=2467) (tagTree (k:=153) (@leafOk (leftPass book paymentL 15 flagL) item59 1695 p7 itemOk59) (tagTree (k:=154) (@leafOk (leftPass book paymentL 15 flagL) item52 771 p216 itemOk52) (@leafOk (leftPass book paymentL 15 flagL) item53 1 1 itemOk53))) (tagTree (k:=5) (@leafOk (leftPass book paymentL 15 flagL) item64 463 p13 itemOk64) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item57 465 p252 itemOk57) (@leafOk (leftPass book paymentL 15 flagL) item43 479 p507 itemOk43)))) (tagTree (k:=4) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item2 463 p13 itemOk2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item14 1079 p39 itemOk14) (@leafOk (leftPass book paymentL 15 flagL) item118 1079 p39 itemOk118))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item117 1079 p509 itemOk117) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item104 463 p13 itemOk104) (@leafOk (leftPass book paymentL 15 flagL) item86 1079 p510 itemOk86)))))
theorem okbranch616 : LeftTag (leftPass book paymentL 15 flagL) branch616 := (tagTree (k:=6) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item99 1702 p513 itemOk99) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item79 2330 p516 itemOk79) (@leafOk (leftPass book paymentL 15 flagL) item93 2931 p528 itemOk93))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item90 1093 p545 itemOk90) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item109 2312 p553 itemOk109) (@leafOk (leftPass book paymentL 15 flagL) item94 2310 p562 itemOk94)))) (tagTree (k:=13) (tagTree (k:=7) (@leafOk (leftPass book paymentL 15 flagL) item110 1387 p565 itemOk110) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item106 463 p13 itemOk106) (@leafOk (leftPass book paymentL 15 flagL) item92 1079 p569 itemOk92))) (tagTree (k:=590) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item88 1071 p572 itemOk88) (@leafOk (leftPass book paymentL 15 flagL) item48 3550 p597 itemOk48)) (tagTree (k:=5) (@leafOk (leftPass book paymentL 15 flagL) item4 1079 p598 itemOk4) (@leafOk (leftPass book paymentL 15 flagL) item91 1079 p599 itemOk91)))))
theorem okbranch617 : LeftTag (leftPass book paymentL 15 flagL) branch617 := (tagTree (k:=9236) okbranch526 okbranch616)
theorem okbranch645 : LeftTag (leftPass book paymentL 15 flagL) branch645 := (tagTree (k:=596) (tagTree (k:=141) (tagTree (k:=128) (@leafOk (leftPass book paymentL 15 flagL) item83 925 p600 itemOk83) (tagTree (k:=4) (@leafOk (leftPass book paymentL 15 flagL) item1 309 p1 itemOk1) (@leafOk (leftPass book paymentL 15 flagL) item114 925 p469 itemOk114))) (tagTree (k:=451) (@leafOk (leftPass book paymentL 15 flagL) item100 925 p601 itemOk100) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item12 1695 p603 itemOk12) (@leafOk (leftPass book paymentL 15 flagL) item115 463 p13 itemOk115)))) (tagTree (k:=613) (tagTree (k:=156) (@leafOk (leftPass book paymentL 15 flagL) item87 2319 p614 itemOk87) (tagTree (k:=455) (@leafOk (leftPass book paymentL 15 flagL) item85 2166 p625 itemOk85) (@leafOk (leftPass book paymentL 15 flagL) item7 463 p13 itemOk7))) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item116 463 p13 itemOk116) (@leafOk (leftPass book paymentL 15 flagL) item96 1 1 itemOk96)) (tagTree (k:=9) (@leafOk (leftPass book paymentL 15 flagL) item112 463 p13 itemOk112) (@leafOk (leftPass book paymentL 15 flagL) item98 464 p626 itemOk98)))))
theorem okbranch658 : LeftTag (leftPass book paymentL 15 flagL) branch658 := (tagTree (k:=465) (tagTree (k:=462) (tagTree (k:=154) (@leafOk (leftPass book paymentL 15 flagL) item16 1 1 itemOk16) (tagTree (k:=154) (@leafOk (leftPass book paymentL 15 flagL) item15 1 1 itemOk15) (@leafOk (leftPass book paymentL 15 flagL) item101 1 1 itemOk101))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item17 463 p13 itemOk17) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item22 463 p13 itemOk22) (@leafOk (leftPass book paymentL 15 flagL) item95 463 p13 itemOk95)))) (tagTree (k:=149) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item84 1696 p631 itemOk84) (tagTree (k:=18) (@leafOk (leftPass book paymentL 15 flagL) item78 1539 p638 itemOk78) (@leafOk (leftPass book paymentL 15 flagL) item74 463 p263 itemOk74))) (tagTree (k:=465) (tagTree (k:=463) (@leafOk (leftPass book paymentL 15 flagL) item8 155 p0 itemOk8) (@leafOk (leftPass book paymentL 15 flagL) item9 463 p13 itemOk9)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item21 463 p13 itemOk21) (@leafOk (leftPass book paymentL 15 flagL) item28 463 p13 itemOk28)))))
theorem okbranch659 : LeftTag (leftPass book paymentL 15 flagL) branch659 := (tagTree (k:=1364) okbranch645 okbranch658)
theorem okbranch660 : LeftTag (leftPass book paymentL 15 flagL) branch660 := (tagTree (k:=9871) okbranch617 okbranch659)
theorem okbranch786 : LeftTag (leftPass book paymentL 15 flagL) branch786 := (tagTree (k:=482) (tagTree (k:=458) (tagTree (k:=455) (@leafOk (leftPass book paymentL 15 flagL) item75 1539 p650 itemOk75) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item18 463 p13 itemOk18) (@leafOk (leftPass book paymentL 15 flagL) item29 309 p43 itemOk29))) (tagTree (k:=7) (@leafOk (leftPass book paymentL 15 flagL) item33 463 p13 itemOk33) (tagTree (k:=16) (@leafOk (leftPass book paymentL 15 flagL) item77 459 p653 itemOk77) (@leafOk (leftPass book paymentL 15 flagL) item47 2303 p666 itemOk47)))) (tagTree (k:=437) (tagTree (k:=129) (@leafOk (leftPass book paymentL 15 flagL) item46 5398 p759 itemOk46) (tagTree (k:=4) (@leafOk (leftPass book paymentL 15 flagL) item27 1 1 itemOk27) (@leafOk (leftPass book paymentL 15 flagL) item76 317 p763 itemOk76))) (tagTree (k:=155) (tagTree (k:=153) (@leafOk (leftPass book paymentL 15 flagL) item26 925 p456 itemOk26) (@leafOk (leftPass book paymentL 15 flagL) item20 463 p13 itemOk20)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item32 155 p0 itemOk32) (@leafOk (leftPass book paymentL 15 flagL) item39 617 p463 itemOk39)))))
theorem okbranch808 : LeftTag (leftPass book paymentL 15 flagL) branch808 := (tagTree (k:=459) (tagTree (k:=154) (tagTree (k:=4) (@leafOk (leftPass book paymentL 15 flagL) item71 1089 p774 itemOk71) (tagTree (k:=148) (@leafOk (leftPass book paymentL 15 flagL) item74 468 p462 itemOk74) (@leafOk (leftPass book paymentL 15 flagL) item38 1 1 itemOk38))) (tagTree (k:=151) (@leafOk (leftPass book paymentL 15 flagL) item70 771 p464 itemOk70) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item31 1 1 itemOk31) (@leafOk (leftPass book paymentL 15 flagL) item34 617 p463 itemOk34)))) (tagTree (k:=158) (tagTree (k:=156) (@leafOk (leftPass book paymentL 15 flagL) item30 1 1 itemOk30) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item42 771 p775 itemOk42) (@leafOk (leftPass book paymentL 15 flagL) item54 1541 p468 itemOk54))) (tagTree (k:=2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item61 463 p263 itemOk61) (@leafOk (leftPass book paymentL 15 flagL) item69 9 p452 itemOk69)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item68 1087 p780 itemOk68) (@leafOk (leftPass book paymentL 15 flagL) item67 1079 p784 itemOk67)))))
theorem okbranch809 : LeftTag (leftPass book paymentL 15 flagL) branch809 := (tagTree (k:=1077) okbranch786 okbranch808)
theorem okbranch830 : LeftTag (leftPass book paymentL 15 flagL) branch830 := (tagTree (k:=463) (tagTree (k:=307) (tagTree (k:=151) (@leafOk (leftPass book paymentL 15 flagL) item40 2157 p785 itemOk40) (tagTree (k:=154) (@leafOk (leftPass book paymentL 15 flagL) item25 1 1 itemOk25) (@leafOk (leftPass book paymentL 15 flagL) item24 1 1 itemOk24))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item36 1 1 itemOk36) (tagTree (k:=151) (@leafOk (leftPass book paymentL 15 flagL) item49 1 1 itemOk49) (@leafOk (leftPass book paymentL 15 flagL) item32 1 1 itemOk32)))) (tagTree (k:=6) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item51 617 p459 itemOk51) (tagTree (k:=4) (@leafOk (leftPass book paymentL 15 flagL) item62 463 p13 itemOk62) (@leafOk (leftPass book paymentL 15 flagL) item63 4159 p487 itemOk63))) (tagTree (k:=23) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item56 4159 p788 itemOk56) (@leafOk (leftPass book paymentL 15 flagL) item58 4160 p802 itemOk58)) (tagTree (k:=122) (@leafOk (leftPass book paymentL 15 flagL) item45 3543 p804 itemOk45) (@leafOk (leftPass book paymentL 15 flagL) item31 155 p0 itemOk31)))))
theorem okbranch851 : LeftTag (leftPass book paymentL 15 flagL) branch851 := (tagTree (k:=312) (tagTree (k:=307) (tagTree (k:=152) (@leafOk (leftPass book paymentL 15 flagL) item41 1 1 itemOk41) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item30 1 1 itemOk30) (@leafOk (leftPass book paymentL 15 flagL) item50 617 p459 itemOk50))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item39 1 1 itemOk39) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item59 2311 p806 itemOk59) (@leafOk (leftPass book paymentL 15 flagL) item65 2927 p808 itemOk65)))) (tagTree (k:=149) (tagTree (k:=4) (@leafOk (leftPass book paymentL 15 flagL) item66 3543 p815 itemOk66) (tagTree (k:=13) (@leafOk (leftPass book paymentL 15 flagL) item55 3543 p8 itemOk55) (@leafOk (leftPass book paymentL 15 flagL) item43 473 p824 itemOk43))) (tagTree (k:=463) (tagTree (k:=308) (@leafOk (leftPass book paymentL 15 flagL) item34 155 p0 itemOk34) (@leafOk (leftPass book paymentL 15 flagL) item37 1 1 itemOk37)) (tagTree (k:=31) (@leafOk (leftPass book paymentL 15 flagL) item42 1 1 itemOk42) (@leafOk (leftPass book paymentL 15 flagL) item44 2311 p40 itemOk44)))))
theorem okbranch852 : LeftTag (leftPass book paymentL 15 flagL) branch852 := (tagTree (k:=770) okbranch830 okbranch851)
theorem okbranch853 : LeftTag (leftPass book paymentL 15 flagL) branch853 := (tagTree (k:=1846) okbranch809 okbranch852)
theorem okbranch854 : LeftTag (leftPass book paymentL 15 flagL) branch854 := (tagTree (k:=12474) okbranch660 okbranch853)
theorem okbranch855 : LeftTag (leftPass book paymentL 15 flagL) branch855 := (tagTree (k:=12947) okbranch517 okbranch854)
theorem okbranch858 : LeftTag (leftPass book paymentL 15 flagL) branch858 := (tagTree (k:=8923) (tagTree (k:=771) (tagTree (k:=309) (@leafOk (leftPass book paymentL 15 flagL) item41 1 1 itemOk41) (tagTree (k:=154) (@leafOk (leftPass book paymentL 15 flagL) item51 1 1 itemOk51) (@leafOk (leftPass book paymentL 15 flagL) item52 155 p0 itemOk52))) (tagTree (k:=1395) (@leafOk (leftPass book paymentL 15 flagL) item50 1 1 itemOk50) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item57 465 p252 itemOk57) (@leafOk (leftPass book paymentL 15 flagL) item43 479 p507 itemOk43)))) (tagTree (k:=5) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item2 463 p13 itemOk2) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item118 1079 p39 itemOk118) (@leafOk (leftPass book paymentL 15 flagL) item117 1079 p509 itemOk117))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item104 463 p13 itemOk104) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item86 1079 p39 itemOk86) (@leafOk (leftPass book paymentL 15 flagL) item99 1702 p826 itemOk99)))))
theorem okbranch900 : LeftTag (leftPass book paymentL 15 flagL) branch900 := (tagTree (k:=12) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item79 2330 p516 itemOk79) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item93 2931 p829 itemOk93) (@leafOk (leftPass book paymentL 15 flagL) item90 1093 p837 itemOk90))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item109 2312 p842 itemOk109) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item94 2310 p846 itemOk94) (@leafOk (leftPass book paymentL 15 flagL) item110 1387 p565 itemOk110)))) (tagTree (k:=10) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item106 463 p13 itemOk106) (tagTree (k:=5) (@leafOk (leftPass book paymentL 15 flagL) item92 1079 p848 itemOk92) (@leafOk (leftPass book paymentL 15 flagL) item88 1071 p849 itemOk88))) (tagTree (k:=591) (tagTree (k:=586) (@leafOk (leftPass book paymentL 15 flagL) item48 3548 p867 itemOk48) (@leafOk (leftPass book paymentL 15 flagL) item4 1079 p598 itemOk4)) (tagTree (k:=21) (@leafOk (leftPass book paymentL 15 flagL) item91 1079 p39 itemOk91) (@leafOk (leftPass book paymentL 15 flagL) item83 617 p2 itemOk83)))))
theorem okbranch901 : LeftTag (leftPass book paymentL 15 flagL) branch901 := (tagTree (k:=8931) okbranch858 okbranch900)
theorem okbranch902 : LeftTag (leftPass book paymentL 15 flagL) branch902 := (tagTree (k:=1079) (tagTree (k:=465) (tagTree (k:=4) (@leafOk (leftPass book paymentL 15 flagL) item1 309 p1 itemOk1) (tagTree (k:=9) (@leafOk (leftPass book paymentL 15 flagL) item114 925 p469 itemOk114) (@leafOk (leftPass book paymentL 15 flagL) item100 925 p601 itemOk100))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item115 463 p13 itemOk115) (tagTree (k:=156) (@leafOk (leftPass book paymentL 15 flagL) item87 2319 p614 itemOk87) (@leafOk (leftPass book paymentL 15 flagL) item85 2166 p625 itemOk85)))) (tagTree (k:=13) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item7 463 p13 itemOk7) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item96 1 1 itemOk96) (@leafOk (leftPass book paymentL 15 flagL) item112 463 p13 itemOk112))) (tagTree (k:=298) (tagTree (k:=144) (@leafOk (leftPass book paymentL 15 flagL) item98 464 p626 itemOk98) (@leafOk (leftPass book paymentL 15 flagL) item16 1 1 itemOk16)) (tagTree (k:=154) (@leafOk (leftPass book paymentL 15 flagL) item97 1 1 itemOk97) (@leafOk (leftPass book paymentL 15 flagL) item101 1 1 itemOk101)))))
theorem okbranch903 : LeftTag (leftPass book paymentL 15 flagL) branch903 := (tagTree (k:=154) (tagTree (k:=5) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item12 463 p263 itemOk12) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item22 463 p13 itemOk22) (@leafOk (leftPass book paymentL 15 flagL) item95 463 p13 itemOk95))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item84 1696 p631 itemOk84) (tagTree (k:=18) (@leafOk (leftPass book paymentL 15 flagL) item78 1539 p638 itemOk78) (@leafOk (leftPass book paymentL 15 flagL) item74 463 p263 itemOk74)))) (tagTree (k:=625) (tagTree (k:=463) (@leafOk (leftPass book paymentL 15 flagL) item8 155 p0 itemOk8) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item9 463 p13 itemOk9) (@leafOk (leftPass book paymentL 15 flagL) item28 463 p13 itemOk28))) (tagTree (k:=458) (tagTree (k:=455) (@leafOk (leftPass book paymentL 15 flagL) item75 1539 p650 itemOk75) (@leafOk (leftPass book paymentL 15 flagL) item18 463 p13 itemOk18)) (tagTree (k:=7) (@leafOk (leftPass book paymentL 15 flagL) item33 463 p13 itemOk33) (@leafOk (leftPass book paymentL 15 flagL) item77 459 p653 itemOk77)))))
theorem okbranch904 : LeftTag (leftPass book paymentL 15 flagL) branch904 := (tagTree (k:=1696) okbranch902 okbranch903)
theorem okbranch905 : LeftTag (leftPass book paymentL 15 flagL) branch905 := (tagTree (k:=9693) okbranch901 okbranch904)
theorem okbranch1000 : LeftTag (leftPass book paymentL 15 flagL) branch1000 := (tagTree (k:=598) (tagTree (k:=589) (tagTree (k:=132) (@leafOk (leftPass book paymentL 15 flagL) item46 5397 p938 itemOk46) (tagTree (k:=21) (@leafOk (leftPass book paymentL 15 flagL) item76 317 p763 itemOk76) (@leafOk (leftPass book paymentL 15 flagL) item47 2148 p951 itemOk47))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item20 463 p13 itemOk20) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item39 463 p263 itemOk39) (@leafOk (leftPass book paymentL 15 flagL) item71 1089 p961 itemOk71)))) (tagTree (k:=302) (tagTree (k:=148) (@leafOk (leftPass book paymentL 15 flagL) item74 468 p462 itemOk74) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item38 1 1 itemOk38) (@leafOk (leftPass book paymentL 15 flagL) item70 771 p464 itemOk70))) (tagTree (k:=309) (tagTree (k:=306) (@leafOk (leftPass book paymentL 15 flagL) item34 1 1 itemOk34) (@leafOk (leftPass book paymentL 15 flagL) item26 155 p0 itemOk26)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item42 463 p221 itemOk42) (@leafOk (leftPass book paymentL 15 flagL) item54 925 p456 itemOk54)))))
theorem okbranch1010 : LeftTag (leftPass book paymentL 15 flagL) branch1010 := (tagTree (k:=303) (tagTree (k:=5) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item61 463 p263 itemOk61) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item68 1087 p964 itemOk68) (@leafOk (leftPass book paymentL 15 flagL) item67 1079 p969 itemOk67))) (tagTree (k:=147) (@leafOk (leftPass book paymentL 15 flagL) item69 5 p211 itemOk69) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item40 1 1 itemOk40) (@leafOk (leftPass book paymentL 15 flagL) item62 925 p970 itemOk62)))) (tagTree (k:=309) (tagTree (k:=154) (@leafOk (leftPass book paymentL 15 flagL) item25 1 1 itemOk25) (tagTree (k:=4) (@leafOk (leftPass book paymentL 15 flagL) item24 1 1 itemOk24) (@leafOk (leftPass book paymentL 15 flagL) item49 1 1 itemOk49))) (tagTree (k:=8) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item32 1 1 itemOk32) (@leafOk (leftPass book paymentL 15 flagL) item51 1 1 itemOk51)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item63 3543 p8 itemOk63) (@leafOk (leftPass book paymentL 15 flagL) item56 4159 p788 itemOk56)))))
theorem okbranch1011 : LeftTag (leftPass book paymentL 15 flagL) branch1011 := (tagTree (k:=1211) okbranch1000 okbranch1010)
theorem okbranch1022 : LeftTag (leftPass book paymentL 15 flagL) branch1022 := (tagTree (k:=610) (tagTree (k:=452) (tagTree (k:=22) (@leafOk (leftPass book paymentL 15 flagL) item58 4160 p802 itemOk58) (tagTree (k:=122) (@leafOk (leftPass book paymentL 15 flagL) item45 3543 p804 itemOk45) (@leafOk (leftPass book paymentL 15 flagL) item31 155 p0 itemOk31))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item30 1 1 itemOk30) (tagTree (k:=152) (@leafOk (leftPass book paymentL 15 flagL) item50 1 1 itemOk50) (@leafOk (leftPass book paymentL 15 flagL) item39 1 1 itemOk39)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item59 463 p13 itemOk59) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item65 1079 p39 itemOk65) (@leafOk (leftPass book paymentL 15 flagL) item66 3543 p976 itemOk66))) (tagTree (k:=8) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item64 309 p1 itemOk64) (@leafOk (leftPass book paymentL 15 flagL) item55 3543 p8 itemOk55)) (tagTree (k:=140) (@leafOk (leftPass book paymentL 15 flagL) item43 481 p980 itemOk43) (@leafOk (leftPass book paymentL 15 flagL) item34 155 p0 itemOk34)))))
theorem okbranch1023 : LeftTag (leftPass book paymentL 15 flagL) branch1023 := (tagTree (k:=926) (tagTree (k:=309) (tagTree (k:=155) (@leafOk (leftPass book paymentL 15 flagL) item37 1 1 itemOk37) (tagTree (k:=31) (@leafOk (leftPass book paymentL 15 flagL) item42 1 1 itemOk42) (@leafOk (leftPass book paymentL 15 flagL) item44 2311 p40 itemOk44))) (tagTree (k:=154) (@leafOk (leftPass book paymentL 15 flagL) item40 309 p43 itemOk40) (tagTree (k:=309) (@leafOk (leftPass book paymentL 15 flagL) item41 1 1 itemOk41) (@leafOk (leftPass book paymentL 15 flagL) item51 1 1 itemOk51)))) (tagTree (k:=1080) (tagTree (k:=308) (@leafOk (leftPass book paymentL 15 flagL) item52 155 p0 itemOk52) (tagTree (k:=155) (@leafOk (leftPass book paymentL 15 flagL) item50 1 1 itemOk50) (@leafOk (leftPass book paymentL 15 flagL) item59 463 p13 itemOk59))) (tagTree (k:=626) (tagTree (k:=623) (@leafOk (leftPass book paymentL 15 flagL) item65 463 p13 itemOk65) (@leafOk (leftPass book paymentL 15 flagL) item57 465 p252 itemOk57)) (tagTree (k:=6138) (@leafOk (leftPass book paymentL 15 flagL) item43 479 p507 itemOk43) (@leafOk (leftPass book paymentL 15 flagL) item0 463 p13 itemOk0)))))
theorem okbranch1024 : LeftTag (leftPass book paymentL 15 flagL) branch1024 := (tagTree (k:=1069) okbranch1022 okbranch1023)
theorem okbranch1025 : LeftTag (leftPass book paymentL 15 flagL) branch1025 := (tagTree (k:=1833) okbranch1011 okbranch1024)
theorem okbranch1026 : LeftTag (leftPass book paymentL 15 flagL) branch1026 := (tagTree (k:=12651) okbranch905 okbranch1025)
theorem okbranch1046 : LeftTag (leftPass book paymentL 15 flagL) branch1046 := (tagTree (k:=7) (tagTree (k:=4) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item5 1695 p7 itemOk5) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item118 1695 p7 itemOk118) (@leafOk (leftPass book paymentL 15 flagL) item117 1695 p7 itemOk117))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item105 1695 p223 itemOk105) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item80 463 p13 itemOk80) (@leafOk (leftPass book paymentL 15 flagL) item102 463 p13 itemOk102)))) (tagTree (k:=3) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item79 1079 p39 itemOk79) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item93 3547 p988 itemOk93) (@leafOk (leftPass book paymentL 15 flagL) item90 1387 p994 itemOk90))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item109 2929 p998 itemOk109) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item94 2926 p227 itemOk94) (@leafOk (leftPass book paymentL 15 flagL) item111 1233 p999 itemOk111)))))
theorem okbranch1079 : LeftTag (leftPass book paymentL 15 flagL) branch1079 := (tagTree (k:=609) (tagTree (k:=14) (tagTree (k:=6) (@leafOk (leftPass book paymentL 15 flagL) item110 2311 p1006 itemOk110) (tagTree (k:=6) (@leafOk (leftPass book paymentL 15 flagL) item106 1988 p1014 itemOk106) (@leafOk (leftPass book paymentL 15 flagL) item88 1213 p147 itemOk88))) (tagTree (k:=588) (@leafOk (leftPass book paymentL 15 flagL) item72 467 p1016 itemOk72) (tagTree (k:=6) (@leafOk (leftPass book paymentL 15 flagL) item2 463 p13 itemOk2) (@leafOk (leftPass book paymentL 15 flagL) item81 771 p229 itemOk81)))) (tagTree (k:=609) (tagTree (k:=12) (@leafOk (leftPass book paymentL 15 flagL) item101 463 p13 itemOk101) (tagTree (k:=9) (@leafOk (leftPass book paymentL 15 flagL) item92 2298 p1019 itemOk92) (@leafOk (leftPass book paymentL 15 flagL) item48 3550 p1031 itemOk48))) (tagTree (k:=8) (tagTree (k:=7) (@leafOk (leftPass book paymentL 15 flagL) item4 463 p13 itemOk4) (@leafOk (leftPass book paymentL 15 flagL) item99 925 p259 itemOk99)) (tagTree (k:=151) (@leafOk (leftPass book paymentL 15 flagL) item86 463 p262 itemOk86) (@leafOk (leftPass book paymentL 15 flagL) item103 925 p264 itemOk103)))))
theorem okbranch1080 : LeftTag (leftPass book paymentL 15 flagL) branch1080 := (tagTree (k:=13) okbranch1046 okbranch1079)
theorem okbranch1081 : LeftTag (leftPass book paymentL 15 flagL) branch1081 := (tagTree (k:=157) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item3 463 p13 itemOk3) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item6 463 p13 itemOk6) (@leafOk (leftPass book paymentL 15 flagL) item115 1 1 itemOk115))) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item114 463 p13 itemOk114) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item87 2319 p286 itemOk87) (@leafOk (leftPass book paymentL 15 flagL) item85 2320 p295 itemOk85)))) (tagTree (k:=463) (tagTree (k:=460) (@leafOk (leftPass book paymentL 15 flagL) item113 309 p1 itemOk113) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item7 463 p13 itemOk7) (@leafOk (leftPass book paymentL 15 flagL) item11 463 p13 itemOk11))) (tagTree (k:=10) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item101 463 p263 itemOk101) (@leafOk (leftPass book paymentL 15 flagL) item112 463 p13 itemOk112)) (tagTree (k:=144) (@leafOk (leftPass book paymentL 15 flagL) item98 464 p65 itemOk98) (@leafOk (leftPass book paymentL 15 flagL) item97 155 p0 itemOk97)))))
theorem okbranch1091 : LeftTag (leftPass book paymentL 15 flagL) branch1091 := (tagTree (k:=617) (tagTree (k:=4) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item12 1 1 itemOk12) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item10 463 p13 itemOk10) (@leafOk (leftPass book paymentL 15 flagL) item22 463 p13 itemOk22))) (tagTree (k:=4) (@leafOk (leftPass book paymentL 15 flagL) item95 463 p13 itemOk95) (tagTree (k:=146) (@leafOk (leftPass book paymentL 15 flagL) item78 1539 p1040 itemOk78) (@leafOk (leftPass book paymentL 15 flagL) item8 309 p1 itemOk8)))) (tagTree (k:=8) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item9 463 p13 itemOk9) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item18 1079 p39 itemOk18) (@leafOk (leftPass book paymentL 15 flagL) item28 463 p13 itemOk28))) (tagTree (k:=151) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item75 1693 p318 itemOk75) (@leafOk (leftPass book paymentL 15 flagL) item84 1075 p321 itemOk84)) (tagTree (k:=459) (@leafOk (leftPass book paymentL 15 flagL) item82 309 p43 itemOk82) (@leafOk (leftPass book paymentL 15 flagL) item19 463 p13 itemOk19)))))
theorem okbranch1092 : LeftTag (leftPass book paymentL 15 flagL) branch1092 := (tagTree (k:=1234) okbranch1081 okbranch1091)
theorem okbranch1093 : LeftTag (leftPass book paymentL 15 flagL) branch1093 := (tagTree (k:=1847) okbranch1080 okbranch1092)
theorem okbranch1189 : LeftTag (leftPass book paymentL 15 flagL) branch1189 := (tagTree (k:=614) (tagTree (k:=157) (tagTree (k:=10) (@leafOk (leftPass book paymentL 15 flagL) item33 1541 p323 itemOk33) (tagTree (k:=14) (@leafOk (leftPass book paymentL 15 flagL) item77 461 p1044 itemOk77) (@leafOk (leftPass book paymentL 15 flagL) item46 5397 p1123 itemOk46))) (tagTree (k:=21) (@leafOk (leftPass book paymentL 15 flagL) item76 317 p422 itemOk76) (tagTree (k:=135) (@leafOk (leftPass book paymentL 15 flagL) item47 2150 p1133 itemOk47) (@leafOk (leftPass book paymentL 15 flagL) item71 1395 p455 itemOk71)))) (tagTree (k:=9) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item20 463 p13 itemOk20) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item23 463 p263 itemOk23) (@leafOk (leftPass book paymentL 15 flagL) item39 1 1 itemOk39))) (tagTree (k:=148) (tagTree (k:=146) (@leafOk (leftPass book paymentL 15 flagL) item74 468 p1135 itemOk74) (@leafOk (leftPass book paymentL 15 flagL) item25 771 p265 itemOk25)) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item38 1 1 itemOk38) (@leafOk (leftPass book paymentL 15 flagL) item70 771 p216 itemOk70)))))
theorem okbranch1192 : LeftTag (leftPass book paymentL 15 flagL) branch1192 := (tagTree (k:=313) (tagTree (k:=308) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item27 1 1 itemOk27) (tagTree (k:=154) (@leafOk (leftPass book paymentL 15 flagL) item34 1 1 itemOk34) (@leafOk (leftPass book paymentL 15 flagL) item35 1 1 itemOk35))) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item26 155 p0 itemOk26) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item42 1849 p1137 itemOk42) (@leafOk (leftPass book paymentL 15 flagL) item54 925 p456 itemOk54)))) (tagTree (k:=152) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item62 1079 p599 itemOk62) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item67 1080 p478 itemOk67) (@leafOk (leftPass book paymentL 15 flagL) item68 1085 p482 itemOk68))) (tagTree (k:=306) (tagTree (k:=305) (@leafOk (leftPass book paymentL 15 flagL) item40 1 1 itemOk40) (@leafOk (leftPass book paymentL 15 flagL) item24 1 1 itemOk24)) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item30 617 p459 itemOk30) (@leafOk (leftPass book paymentL 15 flagL) item49 1 1 itemOk49)))))
theorem okbranch1193 : LeftTag (leftPass book paymentL 15 flagL) branch1193 := (tagTree (k:=923) okbranch1189 okbranch1192)
theorem okbranch1198 : LeftTag (leftPass book paymentL 15 flagL) branch1198 := (tagTree (k:=32) (tagTree (k:=8) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item32 1 1 itemOk32) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item39 617 p459 itemOk39) (@leafOk (leftPass book paymentL 15 flagL) item51 1 1 itemOk51))) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item63 3543 p8 itemOk63) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item56 4159 p487 itemOk56) (@leafOk (leftPass book paymentL 15 flagL) item58 4160 p498 itemOk58)))) (tagTree (k:=431) (tagTree (k:=122) (@leafOk (leftPass book paymentL 15 flagL) item45 3543 p1140 itemOk45) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item31 155 p0 itemOk31) (@leafOk (leftPass book paymentL 15 flagL) item34 771 p464 itemOk34))) (tagTree (k:=157) (tagTree (k:=2) (@leafOk (leftPass book paymentL 15 flagL) item37 617 p459 itemOk37) (@leafOk (leftPass book paymentL 15 flagL) item50 1 1 itemOk50)) (tagTree (k:=1) (@leafOk (leftPass book paymentL 15 flagL) item60 463 p13 itemOk60) (@leafOk (leftPass book paymentL 15 flagL) item65 2927 p1141 itemOk65)))))
theorem okbranch1207 : LeftTag (leftPass book paymentL 15 flagL) branch1207 := (tagTree (k:=767) (tagTree (k:=150) (tagTree (k:=4) (@leafOk (leftPass book paymentL 15 flagL) item66 3543 p1149 itemOk66) (tagTree (k:=23) (@leafOk (leftPass book paymentL 15 flagL) item55 3543 p8 itemOk55) (@leafOk (leftPass book paymentL 15 flagL) item44 1695 p7 itemOk44))) (tagTree (k:=154) (@leafOk (leftPass book paymentL 15 flagL) item40 925 p484 itemOk40) (tagTree (k:=309) (@leafOk (leftPass book paymentL 15 flagL) item41 617 p459 itemOk41) (@leafOk (leftPass book paymentL 15 flagL) item51 617 p459 itemOk51)))) (tagTree (k:=463) (tagTree (k:=154) (@leafOk (leftPass book paymentL 15 flagL) item52 771 p216 itemOk52) (tagTree (k:=154) (@leafOk (leftPass book paymentL 15 flagL) item53 1 1 itemOk53) (@leafOk (leftPass book paymentL 15 flagL) item50 617 p459 itemOk50))) (tagTree (k:=1856) (tagTree (k:=1851) (@leafOk (leftPass book paymentL 15 flagL) item59 1079 p39 itemOk59) (@leafOk (leftPass book paymentL 15 flagL) item64 463 p13 itemOk64)) (tagTree (k:=3) (@leafOk (leftPass book paymentL 15 flagL) item57 465 p252 itemOk57) (@leafOk (leftPass book paymentL 15 flagL) item43 479 p507 itemOk43)))))
theorem okbranch1208 : LeftTag (leftPass book paymentL 15 flagL) branch1208 := (tagTree (k:=622) okbranch1198 okbranch1207)
theorem okbranch1209 : LeftTag (leftPass book paymentL 15 flagL) branch1209 := (tagTree (k:=1848) okbranch1193 okbranch1208)
theorem okbranch1210 : LeftTag (leftPass book paymentL 15 flagL) branch1210 := (tagTree (k:=4318) okbranch1093 okbranch1209)
theorem okbranch1211 : LeftTag (leftPass book paymentL 15 flagL) branch1211 := (tagTree (k:=24324) okbranch1026 okbranch1210)
theorem okbranch1212 : LeftTag (leftPass book paymentL 15 flagL) branch1212 := (tagTree (k:=29269) okbranch855 okbranch1211)
theorem okforest : LeftTag (leftPass book paymentL 15 flagL) forest := (tagShift (k:=77) okbranch1212)
theorem side0to4 : RegionTag forest book 15 flagR c1531 0 4 := ⟨by decide +kernel⟩
theorem side4to6 : RegionTag forest book 15 flagR c1531 4 2 := ⟨by decide +kernel⟩
theorem side6to10 : RegionTag forest book 15 flagR c1531 6 4 := ⟨by decide +kernel⟩
theorem side4to10 : RegionTag forest book 15 flagR c1531 4 6 := tagJoin side4to6 side6to10
theorem side0to10 : RegionTag forest book 15 flagR c1531 0 10 := tagJoin side0to4 side4to10
theorem side10to14 : RegionTag forest book 15 flagR c1531 10 4 := ⟨by decide +kernel⟩
theorem side14to16 : RegionTag forest book 15 flagR c1531 14 2 := ⟨by decide +kernel⟩
theorem side16to20 : RegionTag forest book 15 flagR c1531 16 4 := ⟨by decide +kernel⟩
theorem side14to20 : RegionTag forest book 15 flagR c1531 14 6 := tagJoin side14to16 side16to20
theorem side10to20 : RegionTag forest book 15 flagR c1531 10 10 := tagJoin side10to14 side14to20
theorem side0to20 : RegionTag forest book 15 flagR c1531 0 20 := tagJoin side0to10 side10to20
theorem side20to24 : RegionTag forest book 15 flagR c1531 20 4 := ⟨by decide +kernel⟩
theorem side24to26 : RegionTag forest book 15 flagR c1531 24 2 := ⟨by decide +kernel⟩
theorem side26to30 : RegionTag forest book 15 flagR c1531 26 4 := ⟨by decide +kernel⟩
theorem side24to30 : RegionTag forest book 15 flagR c1531 24 6 := tagJoin side24to26 side26to30
theorem side20to30 : RegionTag forest book 15 flagR c1531 20 10 := tagJoin side20to24 side24to30
theorem side30to32 : RegionTag forest book 15 flagR c1531 30 2 := ⟨by decide +kernel⟩
theorem side32to36 : RegionTag forest book 15 flagR c1531 32 4 := ⟨by decide +kernel⟩
theorem side30to36 : RegionTag forest book 15 flagR c1531 30 6 := tagJoin side30to32 side32to36
theorem side36to38 : RegionTag forest book 15 flagR c1531 36 2 := ⟨by decide +kernel⟩
theorem side38to42 : RegionTag forest book 15 flagR c1531 38 4 := ⟨by decide +kernel⟩
theorem side36to42 : RegionTag forest book 15 flagR c1531 36 6 := tagJoin side36to38 side38to42
theorem side30to42 : RegionTag forest book 15 flagR c1531 30 12 := tagJoin side30to36 side36to42
theorem side20to42 : RegionTag forest book 15 flagR c1531 20 22 := tagJoin side20to30 side30to42
theorem side0to42 : RegionTag forest book 15 flagR c1531 0 42 := tagJoin side0to20 side20to42
theorem side42to46 : RegionTag forest book 15 flagR c1531 42 4 := ⟨by decide +kernel⟩
theorem side46to48 : RegionTag forest book 15 flagR c1531 46 2 := ⟨by decide +kernel⟩
theorem side48to52 : RegionTag forest book 15 flagR c1531 48 4 := ⟨by decide +kernel⟩
theorem side46to52 : RegionTag forest book 15 flagR c1531 46 6 := tagJoin side46to48 side48to52
theorem side42to52 : RegionTag forest book 15 flagR c1531 42 10 := tagJoin side42to46 side46to52
theorem side52to56 : RegionTag forest book 15 flagR c1531 52 4 := ⟨by decide +kernel⟩
theorem side56to58 : RegionTag forest book 15 flagR c1531 56 2 := ⟨by decide +kernel⟩
theorem side58to62 : RegionTag forest book 15 flagR c1531 58 4 := ⟨by decide +kernel⟩
theorem side56to62 : RegionTag forest book 15 flagR c1531 56 6 := tagJoin side56to58 side58to62
theorem side52to62 : RegionTag forest book 15 flagR c1531 52 10 := tagJoin side52to56 side56to62
theorem side42to62 : RegionTag forest book 15 flagR c1531 42 20 := tagJoin side42to52 side52to62
theorem side62to66 : RegionTag forest book 15 flagR c1531 62 4 := ⟨by decide +kernel⟩
theorem side66to68 : RegionTag forest book 15 flagR c1531 66 2 := ⟨by decide +kernel⟩
theorem side68to72 : RegionTag forest book 15 flagR c1531 68 4 := ⟨by decide +kernel⟩
theorem side66to72 : RegionTag forest book 15 flagR c1531 66 6 := tagJoin side66to68 side68to72
theorem side62to72 : RegionTag forest book 15 flagR c1531 62 10 := tagJoin side62to66 side66to72
theorem side72to74 : RegionTag forest book 15 flagR c1531 72 2 := ⟨by decide +kernel⟩
theorem side74to78 : RegionTag forest book 15 flagR c1531 74 4 := ⟨by decide +kernel⟩
theorem side72to78 : RegionTag forest book 15 flagR c1531 72 6 := tagJoin side72to74 side74to78
theorem side78to80 : RegionTag forest book 15 flagR c1531 78 2 := ⟨by decide +kernel⟩
theorem side80to84 : RegionTag forest book 15 flagR c1531 80 4 := ⟨by decide +kernel⟩
theorem side78to84 : RegionTag forest book 15 flagR c1531 78 6 := tagJoin side78to80 side80to84
theorem side72to84 : RegionTag forest book 15 flagR c1531 72 12 := tagJoin side72to78 side78to84
theorem side62to84 : RegionTag forest book 15 flagR c1531 62 22 := tagJoin side62to72 side72to84
theorem side42to84 : RegionTag forest book 15 flagR c1531 42 42 := tagJoin side42to62 side62to84
theorem side0to84 : RegionTag forest book 15 flagR c1531 0 84 := tagJoin side0to42 side42to84
theorem side84to88 : RegionTag forest book 15 flagR c1531 84 4 := ⟨by decide +kernel⟩
theorem side88to90 : RegionTag forest book 15 flagR c1531 88 2 := ⟨by decide +kernel⟩
theorem side90to94 : RegionTag forest book 15 flagR c1531 90 4 := ⟨by decide +kernel⟩
theorem side88to94 : RegionTag forest book 15 flagR c1531 88 6 := tagJoin side88to90 side90to94
theorem side84to94 : RegionTag forest book 15 flagR c1531 84 10 := tagJoin side84to88 side88to94
theorem side94to98 : RegionTag forest book 15 flagR c1531 94 4 := ⟨by decide +kernel⟩
theorem side98to100 : RegionTag forest book 15 flagR c1531 98 2 := ⟨by decide +kernel⟩
theorem side100to104 : RegionTag forest book 15 flagR c1531 100 4 := ⟨by decide +kernel⟩
theorem side98to104 : RegionTag forest book 15 flagR c1531 98 6 := tagJoin side98to100 side100to104
theorem side94to104 : RegionTag forest book 15 flagR c1531 94 10 := tagJoin side94to98 side98to104
theorem side84to104 : RegionTag forest book 15 flagR c1531 84 20 := tagJoin side84to94 side94to104
theorem side104to108 : RegionTag forest book 15 flagR c1531 104 4 := ⟨by decide +kernel⟩
theorem side108to110 : RegionTag forest book 15 flagR c1531 108 2 := ⟨by decide +kernel⟩
theorem side110to114 : RegionTag forest book 15 flagR c1531 110 4 := ⟨by decide +kernel⟩
theorem side108to114 : RegionTag forest book 15 flagR c1531 108 6 := tagJoin side108to110 side110to114
theorem side104to114 : RegionTag forest book 15 flagR c1531 104 10 := tagJoin side104to108 side108to114
theorem side114to116 : RegionTag forest book 15 flagR c1531 114 2 := ⟨by decide +kernel⟩
theorem side116to120 : RegionTag forest book 15 flagR c1531 116 4 := ⟨by decide +kernel⟩
theorem side114to120 : RegionTag forest book 15 flagR c1531 114 6 := tagJoin side114to116 side116to120
theorem side120to122 : RegionTag forest book 15 flagR c1531 120 2 := ⟨by decide +kernel⟩
theorem side122to126 : RegionTag forest book 15 flagR c1531 122 4 := ⟨by decide +kernel⟩
theorem side120to126 : RegionTag forest book 15 flagR c1531 120 6 := tagJoin side120to122 side122to126
theorem side114to126 : RegionTag forest book 15 flagR c1531 114 12 := tagJoin side114to120 side120to126
theorem side104to126 : RegionTag forest book 15 flagR c1531 104 22 := tagJoin side104to114 side114to126
theorem side84to126 : RegionTag forest book 15 flagR c1531 84 42 := tagJoin side84to104 side104to126
theorem side126to130 : RegionTag forest book 15 flagR c1531 126 4 := ⟨by decide +kernel⟩
theorem side130to132 : RegionTag forest book 15 flagR c1531 130 2 := ⟨by decide +kernel⟩
theorem side132to136 : RegionTag forest book 15 flagR c1531 132 4 := ⟨by decide +kernel⟩
theorem side130to136 : RegionTag forest book 15 flagR c1531 130 6 := tagJoin side130to132 side132to136
theorem side126to136 : RegionTag forest book 15 flagR c1531 126 10 := tagJoin side126to130 side130to136
theorem side136to140 : RegionTag forest book 15 flagR c1531 136 4 := ⟨by decide +kernel⟩
theorem side140to142 : RegionTag forest book 15 flagR c1531 140 2 := ⟨by decide +kernel⟩
theorem side142to146 : RegionTag forest book 15 flagR c1531 142 4 := ⟨by decide +kernel⟩
theorem side140to146 : RegionTag forest book 15 flagR c1531 140 6 := tagJoin side140to142 side142to146
theorem side136to146 : RegionTag forest book 15 flagR c1531 136 10 := tagJoin side136to140 side140to146
theorem side126to146 : RegionTag forest book 15 flagR c1531 126 20 := tagJoin side126to136 side136to146
theorem side146to150 : RegionTag forest book 15 flagR c1531 146 4 := ⟨by decide +kernel⟩
theorem side150to152 : RegionTag forest book 15 flagR c1531 150 2 := ⟨by decide +kernel⟩
theorem side152to156 : RegionTag forest book 15 flagR c1531 152 4 := ⟨by decide +kernel⟩
theorem side150to156 : RegionTag forest book 15 flagR c1531 150 6 := tagJoin side150to152 side152to156
theorem side146to156 : RegionTag forest book 15 flagR c1531 146 10 := tagJoin side146to150 side150to156
theorem side156to158 : RegionTag forest book 15 flagR c1531 156 2 := ⟨by decide +kernel⟩
theorem side158to162 : RegionTag forest book 15 flagR c1531 158 4 := ⟨by decide +kernel⟩
theorem side156to162 : RegionTag forest book 15 flagR c1531 156 6 := tagJoin side156to158 side158to162
theorem side162to164 : RegionTag forest book 15 flagR c1531 162 2 := ⟨by decide +kernel⟩
theorem side164to168 : RegionTag forest book 15 flagR c1531 164 4 := ⟨by decide +kernel⟩
theorem side162to168 : RegionTag forest book 15 flagR c1531 162 6 := tagJoin side162to164 side164to168
theorem side156to168 : RegionTag forest book 15 flagR c1531 156 12 := tagJoin side156to162 side162to168
theorem side146to168 : RegionTag forest book 15 flagR c1531 146 22 := tagJoin side146to156 side156to168
theorem side126to168 : RegionTag forest book 15 flagR c1531 126 42 := tagJoin side126to146 side146to168
theorem side84to168 : RegionTag forest book 15 flagR c1531 84 84 := tagJoin side84to126 side126to168
theorem side0to168 : RegionTag forest book 15 flagR c1531 0 168 := tagJoin side0to84 side84to168
theorem side168to172 : RegionTag forest book 15 flagR c1531 168 4 := ⟨by decide +kernel⟩
theorem side172to174 : RegionTag forest book 15 flagR c1531 172 2 := ⟨by decide +kernel⟩
theorem side174to178 : RegionTag forest book 15 flagR c1531 174 4 := ⟨by decide +kernel⟩
theorem side172to178 : RegionTag forest book 15 flagR c1531 172 6 := tagJoin side172to174 side174to178
theorem side168to178 : RegionTag forest book 15 flagR c1531 168 10 := tagJoin side168to172 side172to178
theorem side178to182 : RegionTag forest book 15 flagR c1531 178 4 := ⟨by decide +kernel⟩
theorem side182to184 : RegionTag forest book 15 flagR c1531 182 2 := ⟨by decide +kernel⟩
theorem side184to188 : RegionTag forest book 15 flagR c1531 184 4 := ⟨by decide +kernel⟩
theorem side182to188 : RegionTag forest book 15 flagR c1531 182 6 := tagJoin side182to184 side184to188
theorem side178to188 : RegionTag forest book 15 flagR c1531 178 10 := tagJoin side178to182 side182to188
theorem side168to188 : RegionTag forest book 15 flagR c1531 168 20 := tagJoin side168to178 side178to188
theorem side188to192 : RegionTag forest book 15 flagR c1531 188 4 := ⟨by decide +kernel⟩
theorem side192to194 : RegionTag forest book 15 flagR c1531 192 2 := ⟨by decide +kernel⟩
theorem side194to198 : RegionTag forest book 15 flagR c1531 194 4 := ⟨by decide +kernel⟩
theorem side192to198 : RegionTag forest book 15 flagR c1531 192 6 := tagJoin side192to194 side194to198
theorem side188to198 : RegionTag forest book 15 flagR c1531 188 10 := tagJoin side188to192 side192to198
theorem side198to200 : RegionTag forest book 15 flagR c1531 198 2 := ⟨by decide +kernel⟩
theorem side200to204 : RegionTag forest book 15 flagR c1531 200 4 := ⟨by decide +kernel⟩
theorem side198to204 : RegionTag forest book 15 flagR c1531 198 6 := tagJoin side198to200 side200to204
theorem side204to206 : RegionTag forest book 15 flagR c1531 204 2 := ⟨by decide +kernel⟩
theorem side206to210 : RegionTag forest book 15 flagR c1531 206 4 := ⟨by decide +kernel⟩
theorem side204to210 : RegionTag forest book 15 flagR c1531 204 6 := tagJoin side204to206 side206to210
theorem side198to210 : RegionTag forest book 15 flagR c1531 198 12 := tagJoin side198to204 side204to210
theorem side188to210 : RegionTag forest book 15 flagR c1531 188 22 := tagJoin side188to198 side198to210
theorem side168to210 : RegionTag forest book 15 flagR c1531 168 42 := tagJoin side168to188 side188to210
theorem side210to214 : RegionTag forest book 15 flagR c1531 210 4 := ⟨by decide +kernel⟩
theorem side214to216 : RegionTag forest book 15 flagR c1531 214 2 := ⟨by decide +kernel⟩
theorem side216to220 : RegionTag forest book 15 flagR c1531 216 4 := ⟨by decide +kernel⟩
theorem side214to220 : RegionTag forest book 15 flagR c1531 214 6 := tagJoin side214to216 side216to220
theorem side210to220 : RegionTag forest book 15 flagR c1531 210 10 := tagJoin side210to214 side214to220
theorem side220to224 : RegionTag forest book 15 flagR c1531 220 4 := ⟨by decide +kernel⟩
theorem side224to226 : RegionTag forest book 15 flagR c1531 224 2 := ⟨by decide +kernel⟩
theorem side226to230 : RegionTag forest book 15 flagR c1531 226 4 := ⟨by decide +kernel⟩
theorem side224to230 : RegionTag forest book 15 flagR c1531 224 6 := tagJoin side224to226 side226to230
theorem side220to230 : RegionTag forest book 15 flagR c1531 220 10 := tagJoin side220to224 side224to230
theorem side210to230 : RegionTag forest book 15 flagR c1531 210 20 := tagJoin side210to220 side220to230
theorem side230to234 : RegionTag forest book 15 flagR c1531 230 4 := ⟨by decide +kernel⟩
theorem side234to236 : RegionTag forest book 15 flagR c1531 234 2 := ⟨by decide +kernel⟩
theorem side236to240 : RegionTag forest book 15 flagR c1531 236 4 := ⟨by decide +kernel⟩
theorem side234to240 : RegionTag forest book 15 flagR c1531 234 6 := tagJoin side234to236 side236to240
theorem side230to240 : RegionTag forest book 15 flagR c1531 230 10 := tagJoin side230to234 side234to240
theorem side240to242 : RegionTag forest book 15 flagR c1531 240 2 := ⟨by decide +kernel⟩
theorem side242to246 : RegionTag forest book 15 flagR c1531 242 4 := ⟨by decide +kernel⟩
theorem side240to246 : RegionTag forest book 15 flagR c1531 240 6 := tagJoin side240to242 side242to246
theorem side246to248 : RegionTag forest book 15 flagR c1531 246 2 := ⟨by decide +kernel⟩
theorem side248to252 : RegionTag forest book 15 flagR c1531 248 4 := ⟨by decide +kernel⟩
theorem side246to252 : RegionTag forest book 15 flagR c1531 246 6 := tagJoin side246to248 side248to252
theorem side240to252 : RegionTag forest book 15 flagR c1531 240 12 := tagJoin side240to246 side246to252
theorem side230to252 : RegionTag forest book 15 flagR c1531 230 22 := tagJoin side230to240 side240to252
theorem side210to252 : RegionTag forest book 15 flagR c1531 210 42 := tagJoin side210to230 side230to252
theorem side168to252 : RegionTag forest book 15 flagR c1531 168 84 := tagJoin side168to210 side210to252
theorem side252to256 : RegionTag forest book 15 flagR c1531 252 4 := ⟨by decide +kernel⟩
theorem side256to258 : RegionTag forest book 15 flagR c1531 256 2 := ⟨by decide +kernel⟩
theorem side258to262 : RegionTag forest book 15 flagR c1531 258 4 := ⟨by decide +kernel⟩
theorem side256to262 : RegionTag forest book 15 flagR c1531 256 6 := tagJoin side256to258 side258to262
theorem side252to262 : RegionTag forest book 15 flagR c1531 252 10 := tagJoin side252to256 side256to262
theorem side262to266 : RegionTag forest book 15 flagR c1531 262 4 := ⟨by decide +kernel⟩
theorem side266to268 : RegionTag forest book 15 flagR c1531 266 2 := ⟨by decide +kernel⟩
theorem side268to272 : RegionTag forest book 15 flagR c1531 268 4 := ⟨by decide +kernel⟩
theorem side266to272 : RegionTag forest book 15 flagR c1531 266 6 := tagJoin side266to268 side268to272
theorem side262to272 : RegionTag forest book 15 flagR c1531 262 10 := tagJoin side262to266 side266to272
theorem side252to272 : RegionTag forest book 15 flagR c1531 252 20 := tagJoin side252to262 side262to272
theorem side272to276 : RegionTag forest book 15 flagR c1531 272 4 := ⟨by decide +kernel⟩
theorem side276to278 : RegionTag forest book 15 flagR c1531 276 2 := ⟨by decide +kernel⟩
theorem side278to282 : RegionTag forest book 15 flagR c1531 278 4 := ⟨by decide +kernel⟩
theorem side276to282 : RegionTag forest book 15 flagR c1531 276 6 := tagJoin side276to278 side278to282
theorem side272to282 : RegionTag forest book 15 flagR c1531 272 10 := tagJoin side272to276 side276to282
theorem side282to284 : RegionTag forest book 15 flagR c1531 282 2 := ⟨by decide +kernel⟩
theorem side284to288 : RegionTag forest book 15 flagR c1531 284 4 := ⟨by decide +kernel⟩
theorem side282to288 : RegionTag forest book 15 flagR c1531 282 6 := tagJoin side282to284 side284to288
theorem side288to290 : RegionTag forest book 15 flagR c1531 288 2 := ⟨by decide +kernel⟩
theorem side290to294 : RegionTag forest book 15 flagR c1531 290 4 := ⟨by decide +kernel⟩
theorem side288to294 : RegionTag forest book 15 flagR c1531 288 6 := tagJoin side288to290 side290to294
theorem side282to294 : RegionTag forest book 15 flagR c1531 282 12 := tagJoin side282to288 side288to294
theorem side272to294 : RegionTag forest book 15 flagR c1531 272 22 := tagJoin side272to282 side282to294
theorem side252to294 : RegionTag forest book 15 flagR c1531 252 42 := tagJoin side252to272 side272to294
theorem side294to298 : RegionTag forest book 15 flagR c1531 294 4 := ⟨by decide +kernel⟩
theorem side298to300 : RegionTag forest book 15 flagR c1531 298 2 := ⟨by decide +kernel⟩
theorem side300to304 : RegionTag forest book 15 flagR c1531 300 4 := ⟨by decide +kernel⟩
theorem side298to304 : RegionTag forest book 15 flagR c1531 298 6 := tagJoin side298to300 side300to304
theorem side294to304 : RegionTag forest book 15 flagR c1531 294 10 := tagJoin side294to298 side298to304
theorem side304to308 : RegionTag forest book 15 flagR c1531 304 4 := ⟨by decide +kernel⟩
theorem side308to310 : RegionTag forest book 15 flagR c1531 308 2 := ⟨by decide +kernel⟩
theorem side310to314 : RegionTag forest book 15 flagR c1531 310 4 := ⟨by decide +kernel⟩
theorem side308to314 : RegionTag forest book 15 flagR c1531 308 6 := tagJoin side308to310 side310to314
theorem side304to314 : RegionTag forest book 15 flagR c1531 304 10 := tagJoin side304to308 side308to314
theorem side294to314 : RegionTag forest book 15 flagR c1531 294 20 := tagJoin side294to304 side304to314
theorem side314to318 : RegionTag forest book 15 flagR c1531 314 4 := ⟨by decide +kernel⟩
theorem side318to320 : RegionTag forest book 15 flagR c1531 318 2 := ⟨by decide +kernel⟩
theorem side320to324 : RegionTag forest book 15 flagR c1531 320 4 := ⟨by decide +kernel⟩
theorem side318to324 : RegionTag forest book 15 flagR c1531 318 6 := tagJoin side318to320 side320to324
theorem side314to324 : RegionTag forest book 15 flagR c1531 314 10 := tagJoin side314to318 side318to324
theorem side324to326 : RegionTag forest book 15 flagR c1531 324 2 := ⟨by decide +kernel⟩
theorem side326to330 : RegionTag forest book 15 flagR c1531 326 4 := ⟨by decide +kernel⟩
theorem side324to330 : RegionTag forest book 15 flagR c1531 324 6 := tagJoin side324to326 side326to330
theorem side330to332 : RegionTag forest book 15 flagR c1531 330 2 := ⟨by decide +kernel⟩
theorem side332to336 : RegionTag forest book 15 flagR c1531 332 4 := ⟨by decide +kernel⟩
theorem side330to336 : RegionTag forest book 15 flagR c1531 330 6 := tagJoin side330to332 side332to336
theorem side324to336 : RegionTag forest book 15 flagR c1531 324 12 := tagJoin side324to330 side330to336
theorem side314to336 : RegionTag forest book 15 flagR c1531 314 22 := tagJoin side314to324 side324to336
theorem side294to336 : RegionTag forest book 15 flagR c1531 294 42 := tagJoin side294to314 side314to336
theorem side252to336 : RegionTag forest book 15 flagR c1531 252 84 := tagJoin side252to294 side294to336
theorem side168to336 : RegionTag forest book 15 flagR c1531 168 168 := tagJoin side168to252 side252to336
theorem side0to336 : RegionTag forest book 15 flagR c1531 0 336 := tagJoin side0to168 side168to336

theorem complete : Complete forest book 15 paymentL paymentR flagL flagR c1531 :=
  tagFinish colsCount clean funds okforest side0to336

end EdenSeven.R15310
#print axioms EdenSeven.R15310.complete
