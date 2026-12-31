import FiveOptima7

/- One common addition to two finite systems. -/
namespace ExtraGates7
open Signed1329 Arithmetic1329
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 30000

private theorem third {m : ℕ} {A : Lags} (h : NoExit.row m A) : ¬ A 3 := by
  intro f
  exact (by decide : ¬ ((3:ℤ)<3)) (h 3 f).2.1

private theorem emptyRow {m : ℕ} {A : Lags} (h : NoExit.row m A)
    (a : ¬ A 0) (b : ¬ A 1) (c : ¬ A 2) (k : ℤ) : ¬ A k := by
  intro f
  have t := h k f
  rcases (show k=0 ∨ k=1 ∨ k=2 by omega) with rfl|rfl|rfl
  · exact a f
  · exact b f
  · exact c f

theorem pass17 : allowed 1 8 8 38673 35953 := by
  change NoExit.window 1 8 8 9 10 1 (-11) (-2) (-14)
  intro A B C E ab cd ac ca k
  have no02 : ¬ A 2 := fun f => (third cd.1) ((ac 2 f).2 (by decide +kernel))
  have no01 : ¬ A 1 := fun f => no02 ((ab.1 1 f).2.2.2.2 (by decide +kernel))
  have no00 : ¬ A 0 := fun f => no01 ((ab.1 0 f).2.2.2.2 (by decide +kernel))
  have no11 : ¬ B 1 := fun f => no00 ((ab.2.2.2.1 1 f).2 (by decide +kernel))
  have no10 : ¬ B 0 := fun f => no11 ((ab.2.1 0 f).2.2.2.2 (by decide +kernel))
  have no12 : ¬ B 2 := fun f => no01 ((ab.2.2.2.1 2 f).2 (by decide +kernel))
  have no21 : ¬ C 1 := fun f => no00 ((ca 1 f).2 (by decide +kernel))
  have no20 : ¬ C 0 := fun f => no21 ((cd.1 0 f).2.2.2.2 (by decide +kernel))
  have no22 : ¬ C 2 := fun f => no01 ((ca 2 f).2 (by decide +kernel))
  have no30 : ¬ E 0 := fun f => no22 ((cd.2.2.2.1 0 f).2 (by decide +kernel))
  have no31 : ¬ E 1 := fun f => (third cd.1) ((cd.2.2.2.1 1 f).2 (by decide +kernel))
  have no32 : ¬ E 2 := fun f => (by decide +kernel : ¬(occupied 10 2 = true)) (cd.2.1 2 f).2.2.1
  exact ⟨emptyRow ab.1 no00 no01 no02 k,
    emptyRow ab.2.1 no10 no11 no12 k,
    emptyRow cd.1 no20 no21 no22 k,
    emptyRow cd.2.1 no30 no31 no32 k⟩
#print axioms pass17

theorem pass18 : allowed 0 8 8 37807 37162 := by
  change NoExit.window 0 8 8 1 1 0 (-10) (-1) (-3)
  intro A B C E ab cd ac ca k
  have no02 : ¬ A 2 := fun f => (third ab.1) ((ab.1 2 f).2.2.2.2 (by decide +kernel))
  have no01 : ¬ A 1 := fun f => no02 ((ab.1 1 f).2.2.2.2 (by decide +kernel))
  have no00 : ¬ A 0 := fun f => no01 ((ab.1 0 f).2.2.2.2 (by decide +kernel))
  have no10 : ¬ B 0 := fun f => no00 ((ab.2.2.2.1 0 f).2 (by decide +kernel))
  have no11 : ¬ B 1 := fun f => (by decide +kernel : ¬(occupied 1 1 = true)) (ab.2.1 1 f).2.2.1
  have no12 : ¬ B 2 := fun f => no02 ((ab.2.2.2.1 2 f).2 (by decide +kernel))
  have no20 : ¬ C 0 := fun f => no00 ((ca 0 f).2 (by decide +kernel))
  have no21 : ¬ C 1 := fun f => no01 ((ca 1 f).2 (by decide +kernel))
  have no22 : ¬ C 2 := fun f => no02 ((ca 2 f).2 (by decide +kernel))
  have no30 : ¬ E 0 := fun f => (by decide +kernel : ¬(-(0 : ℤ) > (-3:ℤ)+3)) (cd.2.2.2.2 0 f)
  have no31 : ¬ E 1 := fun f => (by decide +kernel : ¬(occupied 1 1 = true)) (cd.2.1 1 f).2.2.1
  have no32 : ¬ E 2 := fun f => (by decide +kernel : ¬(-(2 : ℤ) > (-3:ℤ)+3)) (cd.2.2.2.2 2 f)
  exact ⟨emptyRow ab.1 no00 no01 no02 k,
    emptyRow ab.2.1 no10 no11 no12 k,
    emptyRow cd.1 no20 no21 no22 k,
    emptyRow cd.2.1 no30 no31 no32 k⟩
#print axioms pass18

theorem pass19 : allowed 1 1 2 39378 35314 := by
  change NoExit.window 1 1 2 9 1 1 (-5) (-3) (-6)
  intro A B C E ab cd ac ca k
  have no01 : ¬ A 1 := fun f => (by decide +kernel : ¬(occupied 1 1 = true)) (ab.1 1 f).2.2.1
  have no02 : ¬ A 2 := fun f => (third cd.1) ((ac 2 f).2 (by decide +kernel))
  have no12 : ¬ B 2 := fun f => (by decide +kernel : ¬(-(2 : ℤ) > (-5:ℤ)+3)) (ab.2.2.2.2 2 f)
  have no11 : ¬ B 1 := fun f => no12 ((ab.2.1 1 f).2.2.2.2 (by decide +kernel))
  have no00 : ¬ A 0 := fun f => no11 ((ab.2.2.1 0 f).2 (by decide +kernel))
  have no10 : ¬ B 0 := fun f => no11 ((ab.2.1 0 f).2.2.2.2 (by decide +kernel))
  have no21 : ¬ C 1 := fun f => no00 ((ca 1 f).2 (by decide +kernel))
  have no20 : ¬ C 0 := fun f => no21 ((cd.1 0 f).2.2.2.2 (by decide +kernel))
  have no22 : ¬ C 2 := fun f => (by decide +kernel : ¬(occupied 2 2 = true)) (cd.1 2 f).2.2.1
  have no30 : ¬ E 0 := fun f => (third cd.1) ((cd.2.2.2.1 0 f).2 (by decide +kernel))
  have no31 : ¬ E 1 := fun f => (by decide +kernel : ¬(occupied 1 1 = true)) (cd.2.1 1 f).2.2.1
  have no32 : ¬ E 2 := fun f => (by decide +kernel : ¬((2:ℤ) + (3) < 4)) (cd.2.2.2.1 2 f).1
  exact ⟨emptyRow ab.1 no00 no01 no02 k,
    emptyRow ab.2.1 no10 no11 no12 k,
    emptyRow cd.1 no20 no21 no22 k,
    emptyRow cd.2.1 no30 no31 no32 k⟩
#print axioms pass19

end ExtraGates7
namespace Port7
def contact17 : Box7.Row := ⟨4899528289304276694489640915311665181186142912981079536030437740854212229319372981395251443870903127733999416390268161721740883417767633792687228918194812896050255537237908019484719280049258806093945,
  -96186788709531935557569493541773428872737933145881101283390092318968776365698414693193669783001133395629051555809397302953871081502059981192451012664687555137761027457101400000000000000000,
  -183694099027691921297179847413962426330541960614114230133805205623697325809172988728251835282865493050394696097041721185988843801767005850551108751392043756204907467541765110000000000000000,
  -240851223787009797368038906812374125780566201816061890834545437033702231824329092746990794185359436031421216844366664209489018714075236506467176166697358428141670301344721270000000000000000,
  -275381041392632989588802707351605527922378507009947256718427019531002619546263359952588469804014182474887137778793057884541661325919105996441472111104983005213027866549681190000000000000000,
  -296197909833863881035949537225148848006199135343444493899692309296004507707252707704950112594321123842177566001575590538411784716839548025904768585982139099204036783111453430000000000000000,
  -309009169465946866942231057584660626479857301043901276157046822699127602847582429825665223603495100701970122266634821802139109007074256736871920635481810793102920302005443240000000000000000,
  -316842442963790153975656095036120200751688800010145818611892483292385495652942227626397330002557514950209280404370638103250391584869219062217014503398832690002752642587694850000000000000000,
  -320970982872360213533857278578789213693742488677478300830240063677905789941135288951721490679362717221468027397798528754281669730264395466688957361740384779127524515831798640000000000000000,
  -86696118193610721810901241167859728946320071338265351011419946844765686733981788578560484839969097617301794519818035118594369315103789116628637952013829612597984256339401998703816140527722,
  -163799687701856851229708173227779330359217491392579837822806019689236796844407980000483601395889505975439225329949512254754120108792209605545217474609751953509087473994342770120532521092677,
  -222253488093070239590335581896232522794332611518735519476350947705109094685707017409655836942538933184586762872999116040034668806458244684022723200746772121037326010795876830765700977654108,
  -262141635284178818501546141011937269871594529312164144904103212937336973436536215477009940212856839103251127999811630208109771293732471576660725285940214674639742759051293665877000004328781⟩
end Port7
