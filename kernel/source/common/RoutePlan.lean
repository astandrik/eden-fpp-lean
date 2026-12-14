import RouteLane

/-! Compact untrusted schedules. One bank contains every switching layer
for a whole block. The validator checks the resulting masks. -/
namespace WideRoute

def repeatBits (stride : Nat) : Nat → Nat → Nat
  | 0,c => c
  | k+1,c =>
    let z := repeatBits stride k c
    z ||| (z <<< (stride * 2^k))

def spread (w b : Nat) : Nat → Nat → Nat → Nat
  | 0,_,x => x
  | j+1,k,x =>
    let d := 2^j
    let mask := repeatBits (w*d) (k+1) ((1 <<< (b*d))-1)
    spread w b j (k+1) ((x ||| (x <<< ((w-b)*d))) &&& mask)

def masks (w p b bank : Nat) (program : List (Nat × Bool)) :=
  let keys := spread w b p 0 bank
  let ones := repeatBits w p 1
  program.zipIdx.map fun entry ↦
    let bits := (keys >>> entry.2) &&& ones
    Hop.mk entry.1.1 ((bits <<< w) - bits) entry.1.2

structure Plan where
  bits : Nat
  bank : Nat
  program : List (Nat × Bool)

def Plan.layers (w p : Nat) (s : Plan) := masks w p s.bits s.bank s.program
def Plan.valid (w p : Nat) (s : Plan) := (s.layers w p).all (Hop.valid w p)
def Plan.run (w p : Nat) (s : Plan) (x : Nat) := route w (s.layers w p) x

def verify (w p x y : Nat) (s : Plan) := s.valid w p && s.run w p x == y

def tagged (w n x : Nat) (T : Nat → Nat) :=
  ∀ i < n, let z := lane w x i; z % 2^24 < 13448351 ∧ z = T (z % 2^24)

theorem tagged_after {w p x : Nat} {s : Plan} {T : Nat → Nat} (h : tagged w (2^p) x T)
    (ok : s.valid w p = true) : tagged w (2^p) (s.run w p x) T := by
  intro i hi
  obtain ⟨j,hj,e⟩ := route_source _ ok hi
  change lane w (route w _ x) i % 2^24 < _ ∧ _
  simp only [Plan.run,e x]
  exact h j hj

theorem tagged_checked {w p x y : Nat} {s : Plan} {T : Nat → Nat}
    (h : tagged w (2^p) x T) (ok : verify w p x y s = true) :
    tagged w (2^p) y T := by
  rw [verify,Bool.and_eq_true] at ok
  rw [← eq_of_beq ok.2]
  exact tagged_after h ok.1

theorem tagged_part {w n x a b : Nat} {T : Nat → Nat} (h : tagged w n x T)
    (le : a+b ≤ n) : tagged w b (part w a b x) T := by
  intro i hi
  simp only [part_lane a hi]
  exact h (a+i) (by omega)

theorem tagged_join {w n m x y : Nat} {T : Nat → Nat}
    (h : tagged w n x T) (k : tagged w m y T) :
    tagged w (n+m) (join w n x y) T := by
  intro i hi
  by_cases lt : i < n
  · simp only [join_left w x y lt]
    exact h i lt
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_gt lt)
    simp only [join_right]
    exact k j (by omega)

theorem checked_projection {w n x : Nat} {T : Nat → Nat} (h : tagged w n x T)
    (q : Nat → Nat) (links : ∀ i < n, lane w x i % 2^24 = q i)
    (project : Nat → Nat) (i : Nat) (hi : i < n) :
    q i < 13448351 ∧ project (lane w x i) = project (T (q i)) := by
  rw [← links i hi]
  exact ⟨(h i hi).1,congrArg project (h i hi).2⟩

end WideRoute
#check WideRoute.tagged_checked
#print axioms WideRoute.tagged_checked
#print axioms WideRoute.checked_projection
