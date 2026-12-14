import WideTraceOps
import WideScaleProof

/-! No external discounts or upper witnesses. A true trace certifies every
positive gap up to its length and exact states for the whole band. -/
namespace Wide.Trace
open Scale Affine

variable {n x y i m : Nat} {s : State} {t : Band}

structure Clean (n x : Nat) : Prop where
  small : x < 2^(80*n)
  bound : ∀ i < n, lane x i < 2^47

theorem clip_clean (h : bounded n x = true) : Clean n (clip n x) := by
  refine ⟨(rep_clip n x).small,fun j hj ↦ ?_⟩
  rw [lane_clip x hj]
  exact (bounded_iff n x).mp h _ hj

theorem Clean.rep (h : Clean n x) : Rep n x (lane x) := Rep.of_small h.small

theorem Clean.scaled (h : Clean n x) {o : Nat} (ho : o ≤ 99) : Clean n (scale n x o) :=
  ⟨(scale_ok h.rep h.bound ho).small, scale_bound h.rep h.bound ho⟩

def safe (n : Nat) (s : State) : Prop := Clean n s.discount ∧ Clean n s.charge

def read (s : State) (i : Nat) := (value s.discount i, value s.charge i)

theorem start_ok (ok : (start t).ok = true) : safe t.size (start t) ∧
    ∀ i < t.size, read (start t) i = scalar t i 0 := by
  simp only [start,Bool.and_eq_true] at ok
  refine ⟨⟨clip_clean ok.1,clip_clean ok.2⟩,fun i hi ↦ ?_⟩
  simp only [read,start,scalar,value,signedValue,lane_clip _ hi]

/-- Auxiliary bound for nonnegative additions before the final subtraction. -/
private theorem twice (h : Clean n x) : Rep n (2*x) (fun j ↦ 2*lane x j) :=
  h.rep.mul (by intro j hj; have := h.bound j hj; omega)

private theorem add_twice (hx : Clean n x) (hy : Clean n y) :
    Rep n (x+2*y) (fun j ↦ lane x j + 2*lane y j) :=
  hx.rep.add (twice hy) (by
    intro j hj
    have := hx.bound j hj
    have := hy.bound j hj
    omega)

theorem next_arith {z : Nat} (hx : Clean n x) (hy : Clean n y) (hz : Clean n z)
    (test : leAll n (2*z) (x + 2*y) = true) (b : bounded n (x+2*y-2*z) = true) :
    Clean n (x+2*y-2*z) ∧
    ∀ i < n, value (x+2*y-2*z) i = value x i + 2 * (value y i - value z i) := by
  have a := add_twice hx hy
  have d := twice hz
  have h₁ (j) (hj : j < n) : 2*lane z j < 2^79 := by have := hz.bound j hj; omega
  have h₂ (j) (hj : j < n) : lane x j + 2*lane y j < 2^79 := by
    have := hx.bound j hj
    have := hy.bound j hj
    omega
  have cmp := (d.leAll_iff a h₁ h₂).mp test
  have sub := a.sub d cmp
  refine ⟨⟨sub.small,(bounded_iff _ _).mp b⟩,fun j hj ↦ ?_⟩
  simp only [value,sub.atLane j hj]
  have := cmp j hj
  omega

theorem next_ok (prev : safe t.size s) (ok : (next t m s).ok = true) :
    safe t.size (next t m s) ∧
    (∀ i < t.size, let p := read s i
      let d := 59 * p.1 / 100
      read (next t m s) i = (d,(59 * p.2 + 99)/100 + 2 * (value (t.raised m) i - d))) ∧
    ∀ i < t.size, lane t.active i = 2^80 - 1 →
      value (next t m s).charge i + value (t.other m) i + t.reserve m ≤ value (t.cap m) i := by
  simp only [next,Bool.and_eq_true] at ok
  obtain ⟨⟨⟨⟨⟨⟨_,hg⟩,cmp⟩,b⟩,bo⟩,bc⟩,test⟩ := ok
  have d := prev.1.scaled (by decide : 0 ≤ 99)
  have p := prev.2.scaled (by decide : 99 ≤ 99)
  have cut := next_arith p (clip_clean hg) d cmp b
  refine ⟨⟨d,cut.1⟩,?_,?_⟩
  · intro j hj
    have ds := signed_scale prev.1.rep prev.1.bound (by decide : 0 ≤ 99) hj
    have ps := signed_scale prev.2.rep prev.2.bound (by decide : 99 ≤ 99) hj
    have eq : value (clip t.size (t.raised m)) j = value (t.raised m) j := by
      rw [value,lane_clip _ hj]
      rfl
    simp only [read,next,cut.2 j hj,ds,ps,eq,Int.natCast_zero,Int.add_zero,Nat.cast_ofNat]
  · intro j hj act
    have hb : Bounded t.size [(1,(next t m s).charge),(1,t.other m),(-1,t.cap m)] := by
      rw [← inputs_iff]
      simp only [inputs,List.all_cons,List.all_nil,Bool.and_eq_true,next]
      exact ⟨b,bo,bc,trivial⟩
    have v := sound (D := t.reserve m) hb test hj act
    simp only [List.map_cons,List.sum_cons,List.map_nil,List.sum_nil,Int.add_zero,Int.one_mul,
      Int.neg_mul,Int.ofNat_eq_natCast,K] at v
    unfold value
    omega

theorem previous (ok : (next t m s).ok = true) : s.ok = true := by
  simp only [next,Bool.and_eq_true] at ok
  exact ok.1.1.1.1.1.1

theorem run_ok (ok : (run t m).ok = true) :
    safe t.size (run t m) ∧ ∀ i < t.size, read (run t m) i = scalar t i m := by
  induction m with
  | zero => exact start_ok ok
  | succ k ih =>
    rw [run] at ok ⊢
    obtain ⟨clean,eq⟩ := ih (previous ok)
    have h := next_ok clean ok
    refine ⟨h.1,fun j hj ↦ ?_⟩
    rw [h.2.1 j hj,scalar,eq j hj]
    rfl

theorem prefix_ok {j : Nat} (ok : (run t m).ok = true) (hj : j ≤ m) :
    (run t j).ok = true := by
  induction hj with
  | refl => exact ok
  | step h ih =>
    rw [run] at ok
    exact ih (previous ok)

theorem sound_all {j : Nat} (ok : (run t m).ok = true) (hp : 0 < j) (hj : j ≤ m)
    (hi : i < t.size) (act : lane t.active i = 2^80 - 1) :
    (scalar t i j).2 + value (t.other j) i + t.reserve j ≤ value (t.cap j) i := by
  obtain ⟨l,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp.ne'
  have test := prefix_ok ok hj
  rw [← (run_ok test).2 i hi]
  rw [run] at test ⊢
  exact (next_ok (run_ok (previous test)).1 test).2.2 i hi act

end Wide.Trace
