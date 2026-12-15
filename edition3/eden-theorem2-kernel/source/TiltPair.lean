import TiltOps
namespace EdenMoment
set_option exponentiation.threshold 1024
open WideRoute EdenWorld EdenBatch

abbrev Table := Nat → Nat
def atWord (q : Table) (j : Nat) := lane 640 (q (j / 2048)) (j % 2048)

def Pair (q : Table) (n x y : Nat) : Prop :=
  ∀ i < n, ∃ j < 13448351, word j = lane 640 x i ∧ atWord q j = lane 640 y i

variable {q : Table}
theorem pair_join {n m x y u v : Nat}
    (l : Pair q n x y) (r : Pair q m u v) :
    Pair q (n+m) (join 640 n x u) (join 640 n y v) := by
  intro i hi
  by_cases lt : i<n
  · rw [join_left _ _ _ lt,join_left _ _ _ lt]
    exact l i lt
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_gt lt)
    rw [join_right,join_right]
    exact r j (by omega)

theorem pair_part {n x y s t : Nat} (h : Pair q n x y) (hle : s+t ≤ n) :
    Pair q t (part 640 s t x) (part 640 s t y) := by
  intro i hi
  rw [part_lane _ hi,part_lane _ hi]
  exact h _ (by omega)

theorem pair_route {p x y out : Nat} {s : Plan} (h : Pair q (2^p) x y)
    (ok : verify 640 p x out s = true) : Pair q (2^p) out (s.run 640 p y) := by
  rw [verify,Bool.and_eq_true] at ok
  rw [← eq_of_beq ok.2]
  intro i hi
  obtain ⟨j,hj,e⟩ := route_source _ ok.1 hi
  rw [Plan.run,Plan.run,e x,e y]
  exact h j hj

structure Twin (q : Table) (v : Deck) where
  data : Nat
  ok : Pair q v.size v.data data

set_option exponentiation.threshold 1400000 in
theorem at_block (q : Table) (k i : Nat) (hi : i < 2048) :
    atWord q (2048*k+i) = lane 640 (q k) i := by
  rw [atWord,show (2048*k+i)/2048=k by omega,show (2048*k+i)%2048=i by omega]

def Twin.cut (q : Table) (t : Tile) (a len : Nat) : Twin q (Deck.cut t a len) :=
  ⟨part 640 a (takeSize t.index a len) (q t.index), by
    intro i hi
    change i < takeSize t.index a len at hi
    have r := hi
    unfold takeSize at r
    refine ⟨2048*t.index+(a+i),by omega,?_,?_⟩
    · change _ = lane 640 (part 640 _ _ _) _
      rw [part_lane _ hi,t.checked,block_lane _ _ (by omega)]
    · rw [part_lane _ hi,at_block _ _ _ (by omega)]⟩

def Twin.merge (q : Table) (l r : Deck) (u : Twin q l) (v : Twin q r) :
    Twin q (Deck.merge l r) :=
  ⟨join 640 l.size u.data v.data,pair_join u.ok v.ok⟩

def Twin.filled {v : Deck} (u : Twin q v) :=
  part 640 0 65536 (join 640 v.size u.data (fill 640 16 (atWord q 0)))

theorem pair_filled {v : Deck} (t : Twin q v) :
    Pair q 65536 v.filled t.filled := by
  have hz : Pair q 65536 (fill 640 16 (word 0)) (fill 640 16 (atWord q 0)) := by
    intro i hi
    refine ⟨0,by decide,?_,?_⟩
    · rw [lane_fill _ _ _ _ (show word 0 < 2^640 from Nat.mod_lt _ (Nat.two_pow_pos _)) hi]
    · rw [lane_fill _ _ _ _ (show atWord q 0 < 2^640 from Nat.mod_lt _ (Nat.two_pow_pos _)) hi]
  exact pair_part (pair_join t.ok hz) (by omega)

structure Packet (q : Table) (k x : Nat) where
  result : Nat
  connection : Pair q 65536 (stripped x) result
  geometry : EdenCap.accept (size k) (block k) (groups x) (deliver x) 32 = true

noncomputable def packet (q : Table) (k x : Nat) (v : Deck) (b : Nat) (prog : List (Nat × Bool))
    (t : Twin q v) (ok : checked v x b prog = true)
    (geo : EdenCap.accept (size k) (block k) (groups x) (deliver x) 32 = true) :
    Packet q k x :=
  ⟨(code x b prog).run 640 16 t.filled, pair_route (p:=16) (pair_filled t) ok,geo⟩

def Done (q : Table) (k : Nat) :=
  ∃ x : Nat, ∃ t : Packet q k x, test k x (q k) t.result = true

def Complete (q : Table) (lo hi : Nat) := ∀ j, lo ≤ j → j < hi → Done q j

theorem single {k : Nat} (h : Done q k) : Complete q k (k+1) := by
  intro i hi hj
  rwa [show i = k by omega]

theorem merge {a b c : Nat} (left : Complete q a b) (right : Complete q b c) :
    Complete q a c := by
  intro i hi hj
  rcases Nat.lt_or_ge i b with h|h
  · exact left i hi h
  · exact right i h hj

end EdenMoment
#print axioms EdenMoment.pair_route
#print axioms EdenMoment.packet
