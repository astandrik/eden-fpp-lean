import X6Digits

/-! Every translated catalogue member is checked in the same multiplication.
Prices are arbitrary capped unsigned digits. No property of the price search,
its pivot choice, or its partition is used. -/
namespace Signed1184.Screen
open Finset Poly Scan Digits
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 24000
set_option exponentiation.threshold 20000000

def lanes : ℕ := 148*828
def bias : ℕ := rep 160 (1 <<< 159) lanes
def signMask (d : ℕ) : ℕ :=
  rep (160*148) (rep 160 (1 <<< 159) (78+d) <<< (160*25)) 828
def pass (d : ℕ) (p : ℤ) : Bool :=
  ((p+bias).toNat &&& signMask d) == signMask d

theorem bias_eq : (bias : ℤ) = plane 828 (fun _ _ ↦ 2^159) := by
  unfold bias lanes
  rw [rep_eq (by decide) (by decide),place_plane (by decide)]
  rfl

theorem flag {d s t : ℕ} (hd : d ≤ 20) (hs : s < 78+d) (ht : t < 828) :
    (signMask d).testBit (160*(148*t+(25+s)) + 159) = true := by
  have h : (1:ℕ) <<< 159 < 2^160 := by decide
  have e : Packed1184.place 160 (1 <<< 159) (78+d) <<< (160*25) < 2^(160*148) := by
    rw [Nat.shiftLeft_eq]
    refine (Nat.mul_lt_mul_of_pos_right (Packed1184.place_size _ _ _ h)
      (by positivity : 0 < (2:ℕ)^(160*25))).trans_le ?_
    rw [← pow_add]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  rw [signMask,rep_eq (by decide) h,rep_eq (by decide) e]
  conv => lhs;arg 2;rw [show 160*(148*t+(25+s))+159=160*148*t+(160*25+(160*s+159))by omega]
  apply has _ _ _ _ _ ht
  rw [Nat.testBit_shiftLeft,decide_eq_true (by omega),Bool.true_and]
  rw [show 160*25+(160*s+159)-160*25 = 160*s+159 by omega]
  exact has _ _ _ _ _ hs (by decide)

theorem safe {d : ℕ} {p : ℤ} {f : Family} (hd : d ≤ 20)
    (bound : ∀ s < 148, ∀ t < 828, |f s t| < 2^159)
    (eq : p = plane 828 f)
    (ok : pass d p = true) : ∀ t < 828, ∀ s < 78+d, 0 ≤ f (25+s) t := by
  intro t ht s hs
  let e : Plane.Expansion 160 148 828 (p+bias).toNat :=
    Series.expansion _ _ _ _ (by decide) f bound (by rw [eq,bias_eq];rfl)
  have hit : (p+bias).toNat &&& signMask d = signMask d := eq_of_beq ok
  have h := high_bit (by decide : 0 < 160) hit (flag hd hs ht)
  rw [Nat.mul_add, ← Nat.mul_assoc] at h
  have z := Plane.transfer (by decide) e (25+s) t (by omega) ht h
  change 0 ≤ f ((148*t+(25+s))%148) ((148*t+(25+s))/148) at z
  rw [Nat.add_comm (148*t),Nat.add_mul_mod_self_left,
    Nat.mod_eq_of_lt (by omega),Nat.add_mul_div_left _ _ (by decide),
    Nat.div_eq_of_lt (by omega : 25+s<148),zero_add] at z
  exact z

def pay (v : ℕ) : ℕ := v &&& rep 160 (2^92-1) lanes
def charge (v s t : ℕ) : ℤ := digit 160 (pay v) (148*t+s)

theorem charge_pos (v s t : ℕ) : 0 ≤ charge v s t := Int.natCast_nonneg _

theorem charge_bound (v s t : ℕ) (hs : s < 148) (ht : t < 828) :
    |charge v s t| ≤ 2^92 := by
  have h : 148*t+s < lanes := by unfold lanes;omega
  have e := masked_digit (by decide : 0 < 160) (by decide : 2^92-1 < (2:ℕ)^160) v h
  rw [abs_of_nonneg (charge_pos _ _ _)]
  unfold charge pay
  omega

private theorem masked_plane (n v : ℕ) :
    ((v &&& rep 160 (2^92-1) (148*n) : ℕ):ℤ) =
      plane n (fun s t ↦ (digit 160 (v &&& rep 160 (2^92-1) (148*n)) (148*t+s):ℤ)) :=
  as_plane (masked_size (by decide) (by decide) _ _)

theorem pay_eq (v : ℕ) : (pay v : ℤ) = plane 828 (charge v) :=
  masked_plane 828 v

def val (bits n i : ℕ) : ℤ :=
  if n == 0 then 0 else (digit (bits+1) n i : ℤ) - 2^bits

theorem val_bound (bits n i : ℕ) : |val bits n i| ≤ 2^bits := by
  have h : digit (bits+1) n i < 2^(bits+1) := Nat.mod_lt _ (by positivity)
  have g : (digit (bits+1) n i:ℤ) < 2^(bits+1) := by exact_mod_cast h
  rw [pow_succ] at g
  have j : 0 < (2:ℤ)^bits := by positivity
  rw [abs_le,val]
  split <;> omega

theorem tested_vector {E : Ink} (he : Valid 0 828 E) {b : ℕ}
    (test : pass 0 (photo E 0 (val 53 b)) = true) : Ray.eligible 0 (val 53 b) := by
  have h : Tiny 0 (val 53 b) := fun i _ ↦ (val_bound _ _ i).trans (by decide)
  have u := safe (by decide) (fun s _ t _ ↦ (pixel_bound h 0 s t).trans_lt (by decide))
    (photo_eq he 0 _) test
  apply admissible_lower
  intro t ht s hs
  have e := u t ht s hs
  rw [pixel_eq _ _ _ _ _ (by omega),zero_add] at e
  exact e

end Signed1184.Screen
#print axioms Signed1184.Screen.bias_eq
#print axioms Signed1184.Screen.flag
#print axioms Signed1184.Screen.safe
#print axioms Signed1184.Screen.pay_eq
#print axioms Signed1184.Screen.charge_bound
#print axioms Signed1184.Screen.val_bound
#print axioms Signed1184.Screen.tested_vector
