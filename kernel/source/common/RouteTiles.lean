import RouteFiber

/-! A small literal tile is usable only with a proof of equality to the
corresponding global slice. No property of the final page padding is needed. -/
namespace WideRoute
open EdenWorld

set_option exponentiation.threshold 1400000
structure Tile where
  index : Nat
  data : Nat
  checked : data = block index

structure Deck where
  size : Nat
  data : Nat
  ok : Belongs size data

def Deck.merge (l r : Deck) : Deck :=
  ⟨l.size+r.size,join 640 l.size l.data r.data,member_join l.ok r.ok⟩

def takeSize (idx a len : Nat) :=
  min len (min (2048-a) (13448351-(2048*idx+a)))

theorem tile_part_ok (t : Tile) (a len : Nat) :
    Belongs (takeSize t.index a len) (part 640 a (takeSize t.index a len) t.data) := by
  intro i hi
  unfold takeSize at hi ⊢
  refine ⟨2048*t.index+a+i,by omega,?_⟩
  rw [part_lane _ hi,t.checked,block_lane _ _ (by omega),Nat.add_assoc]

def Deck.cut (t : Tile) (a len : Nat) : Deck :=
  ⟨takeSize t.index a len,part 640 a (takeSize t.index a len) t.data,tile_part_ok t a len⟩

def noInput : Deck := ⟨0,0,fun _ h ↦ False.elim (Nat.not_lt_zero _ h)⟩

noncomputable def Deck.filled (v : Deck) :=
  part 640 0 65536 (join 640 v.size v.data (fill 640 16 (word 0)))

theorem filled_ok (v : Deck) : Belongs 65536 v.filled := by
  have hz : Belongs 65536 (fill 640 16 (word 0)) := by
    intro i hi
    refine ⟨0,by decide,?_⟩
    rw [lane_fill _ _ _ _ _ hi]
    exact Nat.mod_lt _ (Nat.two_pow_pos _)
  exact member_part (member_join v.ok hz) (by omega)

/-- The compact block holds all destination words and all groups in
the low 640*65536 bits, followed by one switch bank and interval selectors. -/
def stateMask : Nat :=
  let prices := repeatBits 40 3 ((1 <<< 31)-1)
  ((1 <<< 284)-1) ||| (prices <<< 320)

def stripped (packed : Nat) := packed &&& repeatBits 640 16 stateMask

def deliver (packed g : Nat) := part 640 (2048*g) 2048 (stripped packed)

def subfield (u lo len : Nat) :=
  let m := ((1 <<< len)-1) <<< lo
  repeatBits 640 11 m &&& u

def extractRest (u : Nat) : Nat → Nat
  | 0 => 0
  | j+1 =>
    let off := 36+9*j
    let shift := 351+40*j-off
    extractRest u j ||| subfield (u >>> shift) off (if j=7 then 2 else 9)

def groups (packed g : Nat) :=
  let u := part 640 (2048*g) 2048 packed
  subfield (u >>> 284) 0 36 ||| extractRest u 8 ||| subfield (u <<< 101) 101 24

def code (packed b : Nat) (program : List (Nat × Bool)) : Plan :=
  ⟨b, (packed >>> (640*65536)) % (1 <<< (80*65536)), program⟩

noncomputable def checked (v : Deck) (packed b : Nat) (program : List (Nat × Bool)) :=
  verify 640 16 v.filled (stripped packed) (code packed b program)

theorem members {v : Deck} {packed b : Nat} {program : List (Nat × Bool)}
    (ok : checked v packed b program = true) :
    Belongs 65536 (stripped packed) := member_after (filled_ok v) ok

theorem member_columns {packed : Nat} (ok : Belongs 65536 (stripped packed))
    (g i : Nat) (hg : g < 32) (hi : i < 2048) :
    ∃ j < 13448351, word j = Wide.Width.lane 639 (deliver packed g) i :=
  columns ok hg hi

end WideRoute
#print axioms WideRoute.tile_part_ok
#print axioms WideRoute.members
#print axioms WideRoute.member_columns
