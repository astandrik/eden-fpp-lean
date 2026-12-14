import GeoCopies
import GeoSites

/-! A true vector transfer is a single frame supporting all required labels.
The column shift is accounted for in the position of the demand bit. -/
namespace WideGeo
open EdenUpper
open EdenBits (reflected rotated faced oriented address label)
set_option maxHeartbeats 1500000
variable {s t g v i j m k : Nat}

def angle (g p k : Nat) := if g.testBit p then k else 0
def frameCode (g : Nat) :=
  let r := (angle g 78 1 + angle g 79 2 + angle g 80 4 + angle g 81 8) % 13
  if g.testBit 82 then 13+r else r

def orientBit (g i : Nat) :=
  let x := if g.testBit 82 then reflected i else i
  rotated (rotated (rotated (rotated x (angle g 78 1)) (angle g 79 2))
    (angle g 80 4)) (angle g 81 8)

theorem orient_eq (g i : Nat) : orientBit g i = oriented i (frameCode g) := by
  have add (l a b : Nat) : rotated (rotated l a) b = rotated l (a+b) := by
    unfold rotated
    omega
  simp only [orientBit,oriented,faced,frameCode,add]
  unfold rotated
  split <;> split <;> omega

theorem turn_lt (i k : Nat) (hi : i < 65) : rotated i k < 65 := by
  unfold rotated
  omega

theorem turn_on (g p x : Nat) (hk : k<13) (hi : i<65) (on : x.testBit i = true) :
    (turn g p k x).testBit (rotated i (angle g p k)) = true := by
  unfold turn angle
  split
  · exact EdenFive.rotate5_ok x i k hi hk on
  · rw [show rotated i 0 = i by unfold rotated; omega]
    exact on

theorem spin_on (g x : Nat) (hi : i<65) (on : x.testBit i = true) :
    (spin g x).testBit (oriented i (frameCode g)) = true := by
  let a := if g.testBit 82 then reflected i else i
  have ha : a < 65 := by unfold a reflected; split <;> omega
  have bit : (if g.testBit 82 then mirror x else x).testBit a = true := by
    unfold a
    split
    · exact EdenFive.reflect5_ok x i hi on
    · exact on
  have b := turn_on g 78 _ (by decide : 1<13) ha bit
  have hb := turn_lt a (angle g 78 1) ha
  have c := turn_on g 79 _ (by decide : 2<13) hb b
  have hc := turn_lt _ (angle g 79 2) hb
  have d := turn_on g 80 _ (by decide : 4<13) hc c
  have hd := turn_lt _ (angle g 80 4) hc
  rw [← orient_eq]
  exact turn_on g 81 _ (by decide : 8<13) hd d

def index (g i : Nat) :=
  if g.testBit 83 then oriented i (frameCode g) else 13 + oriented i (frameCode g)

theorem index_lt (g : Nat) (hi : i<65) : index g i < 78 := by
  have := EdenBits.oriented_div i (frameCode g)
  unfold index
  split <;> omega

theorem required_bit (g : Nat) (hi : i<65) (x : Nat) (on : x.testBit i = true) :
    (required g x).testBit (index g i) = true := by
  unfold required index
  split
  · exact spin_on g x hi on
  have h : oriented i (frameCode g) < 65 := by
    have := EdenBits.oriented_div i (frameCode g)
    omega
  rw [Nat.testBit_shiftLeft,Nat.add_sub_cancel_left,Nat.testBit_and,spin_on g x hi on,
    show m65 = 2^65-1 by decide,Nat.testBit_two_pow_sub_one]
  simp [h]

theorem address_eq (g : Nat) (hi : i<65) :
    address (index g i) =
      rebase (if adv g then 1 else 0) (EdenFive.frame (frameCode g)) (label i) := by
  rw [index,bit_adv]
  split
  · simpa only [Nat.cast_one,Nat.mul_one,Nat.add_sub_cancel_left] using
      EdenFive.oriented_address i (frameCode g) 1 hi (by omega)
  · simpa only [Nat.cast_zero,Nat.mul_zero,Nat.sub_zero] using
      EdenFive.oriented_address i (frameCode g) 0 hi (by omega)

theorem supplied (ok : Good s t g) (live : target g ≠ 0) (m : Nat) {a : Slot}
    (targetEq : a.target = arrival g) :
    Supplied (sites s m) (sites t (move g m)) (if adv g then 1 else 0) a := by
  refine ⟨EdenFive.frame (frameCode g),?_⟩
  intro b hb
  obtain ⟨i,hi,on,rfl⟩ := (EdenFive.mem_sites _ _).mp hb
  have provided := (ok.transfer live).provide on (required_bit g hi)
  rw [← address_eq g hi]
  rw [known,Nat.testBit_or,Bool.or_eq_true] at provided
  rcases provided with old|new
  · rw [Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq] at old
    have hin := index_lt g hi
    have prior : index g i - 13 < 65 := by omega
    refine .inr ⟨label (index g i-13),(EdenFive.mem_sites ..).mpr ⟨_,prior,old.2,rfl⟩,?_⟩
    have z := EdenFive.old_address _ prior
    rwa [Nat.add_sub_of_le old.1] at z
  · rw [ok.single live,Nat.testBit_two_pow,decide_eq_true_eq] at new
    exact .inl (by rw [targetEq,arrival,new])

theorem has_leader {n src i : Nat} (h : leader n src = true) (hi : i<n) (m : Nat) :
    ∃ b ∈ sites (item src i) m, b.1 = 0 := by
  have nonzero := source_leader h hi
  have raw : EdenFive.leader (base (item src i)) = true := by
    simpa [EdenFive.leader,EdenBits.leader] using nonzero
  obtain ⟨b,hb,h0⟩ := EdenFive.leader_ok _ raw
  obtain ⟨j,hj,hbit,rfl⟩ := (EdenFive.mem_sites ..).mp hb
  exact ⟨_,(EdenFive.mem_sites ..).mpr ⟨_,hj,(member_mask ..).mpr (.inl hbit),rfl⟩,h0⟩

end WideGeo
