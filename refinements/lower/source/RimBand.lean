import RimMask
namespace EdenStencil
open EdenBaseFast Wide LatticeNums
set_option maxHeartbeats 1500000
variable {k a i j n d t : Nat}

theorem loop_safe (hk : k < 6) (ha : a ≤ cut k) (hj : j ≤ cut k - t) :
    safe k (rimLoop k t (band k a (G k)) (band k a (U k)) j) j := by
  induction j with
  | zero =>
    intro i hi
    rw [rimLoop,band_lane hi,Nat.mul_zero,Nat.sub_zero,Nat.add_zero]
    exact usmall hk (index_lt ha hi)
  | succ m ih => exact (bump hk ha (show t+(m+1) ≤ cut k by omega) (ih (by omega))).1

theorem descent_stop (g : Data) (k n step d : Nat) (v : Int) (t m : Nat) (h : m ≤ t) :
    descent g k n step d v t m = 0 := by
  cases m with
  | zero => rfl
  | succ l => rw [descent,if_neg (by omega : ¬t ≤ l)]

theorem loop_paid (hk : k < 6) (ha : a ≤ cut k) (hi : i < stride k 0)
    (hj : j ≤ cut k - t) :
    let n := a*stride k 0+i
    let d := i%(cut k+1)
    let rest := descent (read G) k n 1 d (read G k n) t
    (lane (rimLoop k t (band k a (G k)) (band k a (U k)) j) i : Int) + 2 * rest (d-j) =
      (lane (U k) n : Int) + 2 * rest d := by
  dsimp only
  induction j with
  | zero =>
    rw [rimLoop,band_lane hi,Nat.sub_zero]
  | succ m ih =>
    have prev := ih (by omega)
    have hs : t+(m+1) ≤ cut k := by omega
    have pay := (bump hk ha hs (loop_safe hk ha (show m ≤ cut k-t by omega))).2 i hi
    rw [rimLoop,← firstAdd,← firstSub]
    rw [pay,add_lane hi hs,sub_lane hi hs]
    split
    next yes =>
      have le : m+1 ≤ i := le_trans (by omega : m+1 ≤ i%(cut k+1)) (Nat.mod_le ..)
      have pred : i%(cut k+1)-m = i%(cut k+1)-(m+1)+1 := by omega
      rw [pred,descent,if_pos (by omega : t ≤ i%(cut k+1)-(m+1)),
        show i%(cut k+1) - (i%(cut k+1)-(m+1)) = m+1 by omega,Nat.mul_one,
        show a*stride k 0+i-(m+1) = a*stride k 0+(i-(m+1)) by omega] at prev
      rw [band_lane (show i-(m+1) < stride k 0 by omega),band_lane hi]
      unfold LatticeNums.read at prev ⊢
      omega
    next no =>
      rw [descent_stop _ _ _ _ _ _ _ _ (by omega : i%(cut k+1)-m ≤ t)] at prev
      rw [descent_stop _ _ _ _ _ _ _ _ (by omega : i%(cut k+1)-(m+1) ≤ t)]
      omega

theorem rimB_lane (hk : k < 6) (ha : a ≤ cut k) (hi : i < stride k 0) (t : Nat) :
    (lane (rimB k a t (G k) (U k)) i : Int) - 2^46 =
      EdenLowWire.rim (read G) (read U) k (a*stride k 0 + i) t := by
  have h := loop_paid hk ha hi (show cut k-t ≤ cut k-t from le_rfl)
  dsimp only at h
  have le : i%(cut k+1) ≤ cut k := Nat.le_of_lt_succ (Nat.mod_lt _ (Nat.succ_pos _))
  rw [descent_stop _ _ _ _ _ _ _ _ (by omega : i%(cut k+1)-(cut k-t) ≤ t)] at h
  rw [EdenLowWire.rim,last_digit k a i,show stride k (5+k) = 1 by simp [stride],rimB]
  unfold LatticeNums.read at h ⊢
  omega

theorem rimB_lt47 (hk : k < 6) (ha : a ≤ cut k) (hi : i < stride k 0) (t : Nat) :
    lane (rimB k a t (G k) (U k)) i < 2^47 := by
  have h := (loop_safe hk ha (show cut k-t ≤ cut k-t from le_rfl) _ hi).2
  have := max_cut hk
  unfold rimB
  omega
#print axioms EdenStencil.rimB_lane
#print axioms EdenStencil.rimB_lt47
end EdenStencil
