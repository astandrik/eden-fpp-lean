import RouteLink
import WordPages

/-! Any vector cut from the canonical pages, concatenated and routed by
validated switches contains only genuine global words. Out-of-range fields
are shortened before use, and never provide evidence for an alien word. -/
namespace WideRoute
open EdenWorld

set_option exponentiation.threshold 1024
def Belongs (n x : Nat) : Prop :=
  ∀ i < n, ∃ j < 13448351, word j = lane 640 x i

theorem member_join {n m x y : Nat} (a : Belongs n x) (b : Belongs m y) :
    Belongs (n+m) (join 640 n x y) := by
  intro i hi
  by_cases lt : i < n
  · rw [join_left _ _ _ lt]
    exact a i lt
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_gt lt)
    rw [join_right]
    exact b j (by omega)

theorem member_part {n x s t : Nat} (a : Belongs n x) (h : s+t ≤ n) :
    Belongs t (part 640 s t x) := by
  intro i hi
  rw [part_lane _ hi]
  exact a _ (by omega)

theorem member_after {p x y : Nat} {s : Plan} (a : Belongs (2^p) x)
    (ok : verify 640 p x y s = true) : Belongs (2^p) y := by
  rw [verify,Bool.and_eq_true] at ok
  rw [← eq_of_beq ok.2]
  intro i hi
  obtain ⟨j,hj,e⟩ := route_source _ ok.1 hi
  rw [Plan.run,e x]
  exact a j hj

set_option exponentiation.threshold 1400000 in
theorem block_lane (b i : Nat) (hi : i < 2048) :
    lane 640 (block b) i = word (2048*b+i) := by
  have eq : block b = part 640 (2048*(b%32)) 2048 (page (b/32)) := by
    rw [block,part,trim,Nat.shiftLeft_eq 1,Nat.one_mul,Nat.mul_assoc]
  rw [eq,part_lane _ hi,word,
    show (2048*b+i)/65536 = b/32 by omega,
    show (2048*b+i)%65536 = 2048*(b%32)+i by omega]
  rfl

structure Piece where
  size : Nat
  data : Nat

def Piece.sound (v : Piece) := Belongs v.size v.data

noncomputable def piece (a n : Nat) : Piece :=
  let k := min n (min (2048-a%2048) (13448351-a))
  if k = 0 then ⟨0,0⟩
  else ⟨k,part 640 (a%2048) k (block (a/2048))⟩

theorem piece_sound (a n : Nat) : (piece a n).sound := by
  unfold piece
  dsimp only
  split
  · exact fun i hi ↦ False.elim (Nat.not_lt_zero i hi)
  · intro i hi
    dsimp only at hi ⊢
    refine ⟨a+i,by omega,?_⟩
    rw [part_lane _ hi, block_lane _ _ (by omega),← Nat.add_assoc,Nat.div_add_mod]

def merge (l r : Piece) : Piece :=
  ⟨l.size+r.size,join 640 l.size l.data r.data⟩

/-- Each slot encodes a 24-bit base and a 16-bit length. No value is assumed
to be truthful. A base outside the global array contributes an empty piece. -/
noncomputable def collect (bank : Nat) : Nat → Nat → Piece
  | 0,i =>
    let z := bank >>> (40*i)
    piece (z % 16777216) ((z >>> 24) % 65536)
  | d+1,i => merge (collect bank d (2*i)) (collect bank d (2*i+1))

theorem collect_sound (bank d i : Nat) : (collect bank d i).sound := by
  induction d generalizing i with
  | zero => exact piece_sound _ _
  | succ d ih =>
    rw [collect]
    exact member_join (ih (2*i)) (ih (2*i+1))

noncomputable def source (p d bank : Nat) : Nat :=
  let v := collect bank d 0
  part 640 0 (2^p) (join 640 v.size v.data (fill 640 p (word 0)))

theorem source_sound (p d bank : Nat) : Belongs (2^p) (source p d bank) := by
  have hz : Belongs (2^p) (fill 640 p (word 0)) := by
    intro i hi
    refine ⟨0,by decide,?_⟩
    rw [lane_fill _ _ _ _ _ hi]
    exact Nat.mod_lt _ (Nat.two_pow_pos _)
  exact member_part (member_join (collect_sound bank d 0) hz) (by omega)

theorem source_check {p d bank y : Nat} {s : Plan}
    (ok : verify 640 p (source p d bank) y s = true) :
    Belongs (2^p) y :=
  member_after (source_sound p d bank) ok

theorem columns {y : Nat} (h : Belongs 65536 y) {g i : Nat} (hg : g < 32) (hi : i < 2048) :
    ∃ j < 13448351, word j = Wide.Width.lane 639 (part 640 (2048*g) 2048 y) i :=
  member_part (s:=2048*g) (t:=2048) h (by omega) i hi

end WideRoute
#check WideRoute.source_check
#print axioms WideRoute.source_sound
#print axioms WideRoute.source_check
#print axioms WideRoute.columns
