import PriceSelect

namespace EdenPay
open WideGeo
open Wide (lane)
open EdenCap (price)
set_option maxHeartbeats 2600000
set_option exponentiation.threshold 1024
set_option maxRecDepth 8192
variable {n i m j k x y a b : Nat}

theorem laneBit (hi : i < n) (hm : m < 8) (g v : Nat) (hj : j < 3) :
    lane (chargeBit n g j v) (8*i+m) = additional (item g i) m j * lane v (8*i+m) := by
  rw [chargeBit,sub_mux hi hm _ _ _ (by omega),Wide.lane_and,mark hi hm hj,zero_at,additional,
    flag_at _ 98 3 j hj]
  unfold extra
  cases (extract (item g i) 98 3).testBit j <;> cases m.testBit j <;>
    simp [Nat.and_two_pow_sub_one_of_lt_two_pow (Wide.lane_lt ..)]

theorem fullFlag : ∀ c : Fin 4, ∀ m : Fin 8,
    (if c.val.testBit 1 then
      (if c.val.testBit 0 then m.val.testBit 2 else m.val.testBit 1)
    else (if c.val.testBit 0 then m.val.testBit 0 else false)) =
      (c.val != 0 && m.val.testBit (c.val-1)) := by decide +kernel

theorem filled (hi : i < n) (hm : m < 8) (g : Nat) :
    lane (fillBits n g) (8*i+m) =
      if (fill (item g i) != 0 && m.testBit (fill (item g i)-1)) then 2^80-1 else 0 := by
  have hc : fill (item g i) < 4 := extract_lt _ _ _
  have f0 : (item g i).testBit 93 = (fill (item g i)).testBit 0 := flag_at _ 93 2 0 (by decide)
  have f1 : (item g i).testBit 94 = (fill (item g i)).testBit 1 := flag_at _ 93 2 1 (by decide)
  have r := fullFlag ⟨_,hc⟩ ⟨_,hm⟩
  dsimp only at r
  simp only [fillBits,sub_mux hi hm _ _ _ (by decide : 93<640),
    sub_mux hi hm _ _ _ (by decide : 94<640),mark hi hm (by decide : 0<3),
    mark hi hm (by decide : 1<3),mark hi hm (by decide : 2<3),zero_at,← r,f0,f1]
  split <;> split <;> simp

theorem cancelled (hi : i < n) (hm : m < 8) (g v : Nat) :
    lane (v ^^^ (v &&& fillBits n g)) (8*i+m) =
    if fill (item g i) != 0 && m.testBit (fill (item g i)-1) then 0 else lane v (8*i+m) := by
  rw [Wide.lane_xor,Wide.lane_and,filled hi hm]
  split
  · rw [Nat.and_two_pow_sub_one_of_lt_two_pow (Wide.lane_lt ..), Nat.xor_self]
  · simp

theorem binary_weight : ∀ c : Fin 8, (if c.val.testBit 0 then 1 else 0) +
    2 * (if c.val.testBit 1 then 1 else 0) + 4*(if c.val.testBit 2 then 1 else 0) = c.val :=
  by decide +kernel

theorem ordinary_eq (g : Nat) :
    (if g.testBit 95 then 1 else 0) + 2 * (if g.testBit 96 then 1 else 0) +
      4*(if g.testBit 97 then 1 else 0) = ordinary g := by
  have z := binary_weight ⟨ordinary g,extract_lt _ _ _⟩
  have eq (j : Nat) (hj : j < 3) : (ordinary g).testBit j = g.testBit (95+j) :=
    (flag_at g 95 3 _ hj).symm
  dsimp only at z
  rw [eq 0 (by decide),eq 1 (by decide),eq 2 (by decide)] at z
  exact z

def Under (n x b : Nat) := ∀ j < 8*n, lane x j ≤ b

theorem under_all {p : Nat → Prop} (h : ∀ i < n, ∀ m < 8, p (8*i+m)) :
    ∀ j < 8*n, p j := by
  intro j hj
  simpa only [Nat.div_add_mod] using h (j/8) (by omega) (j%8) (by omega)

theorem under_add (hx : Under n x a) (hy : Under n y b) (hb : a+b < 2^80) :
    Under n (x+y) (a+b) ∧ ∀ j < 8*n, lane (x+y) j = lane x j + lane y j := by
  have r (j) (hj : j < 8*n) := Wide.lane_add
    (fun z hz ↦ lt_of_le_of_lt (Nat.add_le_add (hx z hz) (hy z hz)) hb) hj
  exact ⟨fun j hj ↦ (r j hj).symm ▸ Nat.add_le_add (hx j hj) (hy j hj),r⟩

theorem under_mul (hx : Under n x a) (hb : b*a < 2^80) :
    Under n (b*x) (b*a) ∧ ∀ j < 8*n, lane (b*x) j = b * lane x j := by
  have r (j) (hj : j < 8*n) := Wide.lane_mul
    (fun z hz ↦ lt_of_le_of_lt (Nat.mul_le_mul_left b (hx z hz)) hb) hj
  refine ⟨?_,r⟩
  intro j hj
  rw [r j hj]
  exact Nat.mul_le_mul_left b (hx j hj)

theorem add_one (g m d : Nat) : additional g m d ≤ 1 := by unfold additional;split <;> decide

theorem rate_bound (g m : Nat) : rate g m ≤ 10 := by
  have h : ordinary g < 8 := extract_lt _ _ _
  have := add_one g m 0
  have := add_one g m 1
  have := add_one g m 2
  unfold rate
  split <;> omega

theorem weighted_ok {g v : Nat} (hv : Under n v (2^72)) :
    Under n (weighted n g v) (10*2^72) ∧
    ∀ i < n, ∀ m < 8, lane (weighted n g v) (8*i+m) = rate (item g i) m * lane v (8*i+m) := by
  let z := v ^^^ (v &&& fillBits n g)
  have hz : Under n z (2^72) := by
    apply under_all
    intro r hr l hl
    unfold z
    rw [cancelled hr hl]
    split
    · exact Nat.zero_le _
    · exact hv _ (by omega)
  have ord (d : Nat) (hd : d < 640) : Under n (mux n g d z 0) (2^72) := by
    apply under_all
    intro r hr l hl
    rw [sub_mux hr hl _ _ _ hd,zero_at]
    split
    · exact hz _ (by omega)
    · exact Nat.zero_le _
  have ext (d : Nat) (hd : d < 3) : Under n (chargeBit n g d z) (2^72) := by
    apply under_all
    intro r hr l hl
    rw [laneBit hr hl g z hd]
    have h := Nat.mul_le_mul (add_one (item g r) l d) (hz (8*r+l) (by omega))
    simpa using h
  have b1 := under_mul (b:=2) (ord 96 (by decide)) (by decide)
  have b2 := under_mul (b:=4) (ord 97 (by decide)) (by decide)
  have s1 := under_add (ord 95 (by decide)) b1.1 (by decide)
  have s2 := under_add s1.1 b2.1 (by decide)
  have s3 := under_add s2.1 (ext 0 (by decide)) (by decide)
  have s4 := under_add s3.1 (ext 1 (by decide)) (by decide)
  have s5 := under_add s4.1 (ext 2 (by decide)) (by decide)
  refine ⟨s5.1,?_⟩
  intro r hr l hl
  have hj : 8*r+l < 8*n := by omega
  unfold weighted
  rw [s5.2 _ hj,s4.2 _ hj,s3.2 _ hj,s2.2 _ hj,s1.2 _ hj,b1.2 _ hj,b2.2 _ hj,
    sub_mux hr hl _ _ _ (by decide : 95<640),sub_mux hr hl _ _ _ (by decide : 96<640),
    sub_mux hr hl _ _ _ (by decide : 97<640),zero_at,
    laneBit hr hl g z (by decide : 0<3),laneBit hr hl g z (by decide : 1<3),
    laneBit hr hl g z (by decide : 2<3),rate,← ordinary_eq]
  have zval : lane z (8*r+l) = _ := cancelled hr hl g v
  by_cases skip : (fill (item g r) != 0 && l.testBit (fill (item g r)-1)) = true
  · rw [zval,if_pos skip,if_pos skip]
    simp
  · rw [zval,if_neg skip,if_neg skip]
    simp only [Nat.add_mul, Nat.mul_assoc, ite_mul, Nat.one_mul,Nat.zero_mul]

#print axioms EdenPay.weighted_ok
end EdenPay
