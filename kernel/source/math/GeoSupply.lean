import GeoSpin

/-! Geometric inclusion for all destination components from one common rotation.
The proof of this step is independent of all probabilities and prices. -/
namespace WideGeo
set_option exponentiation.threshold 1024
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192
variable {n x y a b c d i j k g : Nat}

def common (s g : Nat) := (base s <<< 13) ||| target g

def choice (z a b c e : Nat) :=
  if z.testBit 2 then e else
    if z.testBit 1 then (if z.testBit 0 then c else b)
    else (if z.testBit 0 then a else m78)

def available (s g j : Nat) :=
  choice (origin g j) (common s g) (tag s 0 <<< 13) (tag s 1 <<< 13) (tag s 2 <<< 13)

def Supply (s t g : Nat) : Prop :=
  (required g (base t) &&& common s g) = required g (base t) ∧
  ∀ j < 3, (required g (tag t j) &&& available s g j) = required g (tag t j)

theorem origin_bit (g j : Nat) (hk : k < 3) :
    (origin g j).testBit k = g.testBit (84+3*j+k) := by
  simp only [origin,extract,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,hk,
    decide_true,Bool.true_and]

private theorem lt78 {a : Nat} (ha : a < 2^65) : a <<< 13 < 2^78 := by
  rw [Nat.shiftLeft_eq]
  exact Nat.mul_lt_mul_of_pos_right ha (Nat.two_pow_pos 13)

theorem common_lt (s g : Nat) : common s g < 2^78 :=
  Nat.or_lt_two_pow (lt78 (base_lt _)) (target_lt _)

theorem available_lt (s g j : Nat) : available s g j < 2^78 := by
  unfold available choice
  have ha := common_lt s g
  have hb := lt78 (tag_lt s 0)
  have hc := lt78 (tag_lt s 1)
  have hd := lt78 (tag_lt s 2)
  split
  · exact hd
  split
  · split
    · exact hc
    · exact hb
  · split
    · exact ha
    · decide

theorem item_base_shift (s : Nat) (hi : i < n) :
    item (core n s <<< 13) i = base (item s i) <<< 13 := by
  rw [item_left (by decide : 13 ≤ 640) _ hi,item_core _ hi]
  intro j hj
  rw [item_core _ hj]
  exact (base_lt _).trans (by decide)

theorem item_tag_shift (s : Nat) (hj : j < 3) (hi : i < n) :
    item (special n s j <<< 13) i = tag (item s i) j <<< 13 := by
  rw [item_left (by decide : 13 ≤ 640) _ hi,item_special _ hj hi]
  intro l hl
  rw [item_special _ hj hl]
  exact (tag_lt ..).trans (by decide)

private def availV (n s g j : Nat) :=
  allow n g j ((core n s <<< 13) ||| fields n g 0 78)
    (special n s 0 <<< 13) (special n s 1 <<< 13) (special n s 2 <<< 13)

private theorem item_availV (s g : Nat) (hj : j < 3) (hi : i < n) :
    item (availV n s g j) i = available (item s i) (item g i) j := by
  have k₂ : 84+3*j+2 < 640 := by omega
  have k₁ : 84+3*j+1 < 640 := by omega
  have k₀ : 84+3*j < 640 := by omega
  simp only [availV,allow,item_mux _ _ _ k₂ hi,item_mux _ _ _ k₁ hi,item_mux _ _ _ k₀ hi,
    item_tag_shift _ (by decide : 0<3) hi,item_tag_shift _ (by decide : 1<3) hi,
    item_tag_shift _ (by decide : 2<3) hi,item_or,item_base_shift _ hi,
    item_fields _ (by decide : 0+78 ≤ 640) hi,item_rep (by decide : m78 < 2^640) hi,
    available,choice,origin_bit _ _ (by decide : 2<3),origin_bit _ _ (by decide : 1<3),
    origin_bit _ _ (by decide : 0<3),Nat.add_zero,common,target]

private theorem active_mask (g : Nat) (hi : i < n) (live : target (item g i) ≠ 0) :
    item (m640 * hit n (fields n g 0 78)) i = m640 := by
  have b (l) (hl : l<n) : item (fields n g 0 78) l < 2^78 := by
    rw [item_fields _ (by decide : 0+78≤640) hl]
    exact extract_lt ..
  have r (l) (hl : l<n) : m640 * item (hit n (fields n g 0 78)) l < 2^640 := by
    rw [hit_item b hl,flag]
    split <;> decide
  unfold target at live
  rw [item_mul r hi,hit_item b hi,item_fields _ (by decide : 0+78≤640) hi,flag,
    if_neg live,Nat.mul_one]

private theorem item_requested (g t : Nat) (hi : i<n) (live : target (item g i) ≠ 0)
    (hj : j < 4) :
    Wide.lane (need n g t &&& (m640 * hit n (fields n g 0 78))) (8*i+j) =
      required (item g i) (part (item t i) j) := by
  rw [← lane_item _ _ (by omega : j<8),item_and,active_mask g hi live,
    Nat.and_two_pow_sub_one_of_lt_two_pow (item_lt ..),lane_item _ _ (by omega : j<8),
    sub_need g t hi hj]

theorem support_item (s t : Nat) (ok : support n s t g = true) (hi : i < n)
    (live : target (item g i) ≠ 0) :
    Supply (item s i) (item t i) (item g i) := by
  let root := (core n s <<< 13) ||| fields n g 0 78
  let request := need n g t &&& (m640 * hit n (fields n g 0 78))
  let given := quad root (availV n s g 0) (availV n s g 1) (availV n s g 2)
  have e : (request &&& given) = request := beq_iff_eq.mp ok
  have ro (l) (hl : l<n) : item root l = common (item s l) (item g l) := by
    rw [show root = _ from rfl,item_or,item_base_shift _ hl,
      item_fields _ (by decide : 0+78≤640) hl]
    rfl
  have rb (l) (hl : l<n) : item root l < 2^80 := by
    rw [ro l hl]
    exact (common_lt ..).trans (by decide)
  have ab (j : Nat) (hj : j < 3) (l) (hl : l<n) : item (availV n s g j) l < 2^80 := by
    rw [item_availV _ _ hj hl]
    exact (available_lt ..).trans (by decide)
  let si := item s i
  let ti := item t i
  let gi := item g i
  have atLane (j : Nat) (hj : j<4) :
      (required gi (part ti j) &&&
        component (common si gi) (available si gi 0) (available si gi 1) (available si gi 2) j)
        = required gi (part ti j) := by
    have eq := congrArg (fun z ↦ Wide.lane z (8*i+j)) e
    rw [Wide.lane_and] at eq
    unfold request given at eq
    rw [item_requested g t hi live hj,
      sub_quad rb (ab 0 (by decide)) (ab 1 (by decide)) (ab 2 (by decide)) hi hj,ro i hi,
      item_availV _ _ (by decide : 0<3) hi,item_availV _ _ (by decide : 1<3) hi,
      item_availV _ _ (by decide : 2<3) hi] at eq
    exact eq
  refine ⟨atLane 0 (by decide),?_⟩
  intro j hj
  have cases : j=0 ∨ j=1 ∨ j=2 := by omega
  rcases cases with rfl|rfl|rfl
  · exact atLane 1 (by decide)
  · exact atLane 2 (by decide)
  · exact atLane 3 (by decide)

end WideGeo
