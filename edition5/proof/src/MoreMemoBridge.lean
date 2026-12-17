import MoreMemoPacket
import MoreMemoInputBridge

namespace Memo897
open Arithmetic897 Accelerate897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem cut_at (lo : Int) (n : Nat) (f : Sig) (i : Int) :
    cut lo n f i = if lo ≤ i ∧ i < lo+(n:Int) then f i else 0 :=
  congrArg (fun h : Sig → Sig => h (fun j => if lo ≤ j ∧ j < lo+(n:Int) then f j else 0) i)
    force_eq

theorem siteD_eq : siteD directK = site :=
  congrArg siteD directK_eq

theorem diffD_eq : diffD directX (siteD directK) = diff :=
  (congrArg (fun op => diffD directX op) siteD_eq).trans
    (congrArg (fun m => diffD m site) directX_eq)

theorem lin_close (A : List (List Int)) (idx : List Int) (i : Int)
    {f g : Sig} (h : ∀ j ∈ idx, f j = g j) : lin A idx f i = lin A idx g i := by
  let ev (v : Sig) (ps : List (Int × Int)) (z : Int) :=
    ps.foldl (fun x p => x + p.2 * v p.1) z
  have aux (ks ys : List Int) (z : Int) (eq : ∀ j ∈ ks, f j = g j) :
      ev f (ks.zip ys) z = ev g (ks.zip ys) z := by
    induction ks generalizing ys z with
    | nil => cases ys <;> rfl
    | cons k ks ih =>
      cases ys with
      | nil => rfl
      | cons y ys =>
        change ev f (ks.zip ys) (z+y*f k) = ev g (ks.zip ys) (z+y*g k)
        rw [eq k (by simp)]
        exact ih ys _ (fun j hj => eq j (List.mem_cons_of_mem k hj))
  exact aux idx (A.getD (idx.idxOf i) []) 0 h

theorem sites_range (q : Int) (hq : q ∈ sites) : -9 ≤ q ∧ q ≤ 18 := by
  have ok : sites.all (fun i => decide (-9 ≤ i ∧ i ≤ 18)) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp ok q hq)

theorem skew_range (q : Int) (hq : q ∈ skew) : -12 ≤ q ∧ q ≤ 24 := by
  have ok : skew.all (fun i => decide (-12 ≤ i ∧ i ≤ 24)) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp ok q hq)

theorem raw_range (q : Int) (hq : q ∈ raw) : -21 ≤ q ∧ q ≤ 32 := by
  have ok : raw.all (fun i => decide (-21 ≤ i ∧ i ≤ 32)) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp ok q hq)

def Inside (cap : Int) (f g : Sig) : Prop :=
  ∀ j : Int, -33 ≤ j → j ≤ cap → f j = g j

theorem low_inside (p : Sig) (d : Nat) : Inside (65+3*(d:Int)) p (lowWindow p d) := by
  intro i hl hu
  rw [lowWindow, cut_at, if_pos (by omega)]

theorem site_move {cap : Int} {f g : Sig} (h : Inside cap f g) (hc : 65 ≤ cap)
    (u : Nat) (i a : Int) (ha : -24 ≤ a) (hb : a ≤ 24) (hi : i+a ≤ cap) :
    site u (fun j => f (j+a)) i = site u (fun j => g (j+a)) i := by
  unfold site
  split
  · rfl
  · split
    · split
      · exact congrArg (b * ·) (h (i+a) (by omega) hi)
      · rfl
    · apply lin_close
      intro j hj
      have := sites_range j hj
      exact h (j+a) (by omega) (by omega)

theorem site_same {cap : Int} {f g : Sig} (h : Inside cap f g) (hc : 65 ≤ cap)
    (u : Nat) (i : Int) (hi : i ≤ cap) : site u f i = site u g i := by
  simpa only [add_zero] using site_move h hc u i 0 (by decide) (by decide) (by omega)

theorem hitK_eq : hitK = originalK cacheP := by
  funext d u i
  unfold hitK originalK
  rw [cacheK_local, siteD_eq, cut_at, cut_at]
  split
  next h => exact site_same (low_inside cacheP d) (by omega) u i (by omega)
  · rfl

theorem hitB_eq : hitB = originalB cacheP := by
  funext d u i
  unfold hitB originalB
  rw [cacheB_local, stepK_eq, ← hitK_eq, cut_at, cut_at]
  split
  next bound =>
    change kernel (cacheK u) (i+3*(d:Int)) = kernel (hitK d u) (i+3*(d:Int))
    simp only [kernel, Packed897.tot_chan, Packed897.tot_step]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hj' := Finset.mem_range.mp hj
    refine Finset.sum_congr rfl fun e he => ?_
    obtain ⟨hl,hu⟩ := Finset.mem_Ico.mp he
    let t := i+3*(d:Int)
    have heq : cacheK u (t - t%3 + (j:Int) - 3*e) =
        hitK d u (t - t%3 + (j:Int) - 3*e) := by
      unfold hitK
      rw [cut_at]
      split
      · rfl
      next hout =>
        have htop : t - t%3 + (j:Int) - 3*e ≤ 65+3*(d:Int) := by
          unfold t
          omega
        rw [cacheK_local]
        unfold memoKTarget
        rw [site, if_pos (by omega)]
    rw [heq]
  · rfl

theorem cacheZ_eq : cacheZ = originalZ cacheA := by
  funext u i
  rw [cacheZ_local, originalZ, directZ_eq]
  unfold memoZTarget rawZ
  apply lin_close
  intro j hj
  have := raw_range j hj
  rw [cut_at, if_pos (by omega)]

theorem diff_split (u v : Nat) (h : Int) (f : Sig) (i : Int) :
    diff u v h true f i = fixed u f i + Lam*b*(4*vert u v h f i) := by
  change Lam*b*(2*horiz u f i + 4*vert u v h f i + (-4)*flux u f i) - normTerm u f i = _
  unfold fixed
  ring

theorem static_congr {cap : Int} {f g : Sig} (h : Inside cap f g) (hc : 65 ≤ cap)
    (u : Nat) (i : Int) (hi : i+24 ≤ cap) : fixed u f i = fixed u g i := by
  have inc (t : Int) (ht : t ≤ 1) : increment u f i t = increment u g i t := by
    unfold increment
    split
    · rfl
    · dsimp only
      rw [site_same h hc u i (by omega),
        site_move h hc (add u t) (i - 3*max t 0) (3*max t 0) (by omega) (by omega) (by omega)]
  have hh : horiz u f i = horiz u g i := by
    rw [horiz,horiz,Packed897.tot_span,Packed897.tot_span]
    refine Finset.sum_congr rfl fun j hj => ?_
    have h0 := (Finset.mem_Ico.mp hj).1
    rw [inc (1-j) (by omega), inc (-1-j) (by omega)]
  have hx : flux u f i = flux u g i := by
    unfold flux
    split
    · apply lin_close
      intro j hj
      have := skew_range j hj
      exact h _ (by omega) (by omega)
    · rfl
  have hn : normTerm u f i = normTerm u g i := by
    rw [normTerm,normTerm,Packed897.tot_span,Packed897.tot_span]
    refine Finset.sum_congr rfl fun j hj => ?_
    obtain ⟨hl,hu⟩ := Finset.mem_Ico.mp hj
    have hm : site u (fun k => f (k-3*j)) i = site u (fun k => g (k-3*j)) i := by
      simpa only [sub_eq_add_neg] using
        site_move h hc u i (-(3*j)) (by omega) (by omega) (by omega)
    unfold commPart
    dsimp only
    rw [site_same h hc u (i+3*j) (by omega),site_same h hc u (i-3*j) (by omega),
      site_move h hc u i (3*j) (by omega) (by omega) (by omega),hm]
  unfold fixed
  rw [hh,hx,hn]

theorem site_high (u : Nat) (f : Sig) (i : Int) (hi : 21 ≤ i) :
    site u f i = if i%3 = 0 then b*f i else 0 := by
  rw [site,if_neg (show ¬ i < -9 by omega),if_pos hi]

theorem static_high (u : Nat) (f : Sig) (i : Int) (hi : 45 ≤ i) : fixed u f i = 0 := by
  have inc (t : Int) (ht : t ≤ 1) : increment u f i t = 0 := by
    unfold increment
    split
    · rfl
    · dsimp only
      rw [site_high u f i (by omega),
        site_high (add u t) _ (i-3*max t 0) (by omega),
        show (i-3*max t 0)%3 = i%3 by omega, sub_add_cancel, sub_self]
  have hh : horiz u f i = 0 := by
    rw [horiz,Packed897.tot_span]
    refine Finset.sum_eq_zero fun j hj => ?_
    have h0 := (Finset.mem_Ico.mp hj).1
    simp [inc (1-j) (by omega),inc (-1-j) (by omega)]
  have hx : flux u f i = 0 := by
    rw [flux,if_neg (by omega)]
  have hn : normTerm u f i = 0 := by
    rw [normTerm,Packed897.tot_span]
    refine Finset.sum_eq_zero fun j hj => ?_
    obtain ⟨hl,hu⟩ := Finset.mem_Ico.mp hj
    unfold commPart
    dsimp only
    rw [site_high u f (i+3*j) (by omega),site_high u _ i (by omega),
        site_high u _ i (by omega),site_high u f (i-3*j) (by omega),
        show (i+3*j)%3 = i%3 by omega,show (i-3*j)%3 = i%3 by omega]
    ring
  unfold fixed
  rw [hh,hx,hn]
  ring

theorem hitD_eq : hitD = originalD cacheP := by
  funext d u v i
  unfold hitD
  dsimp only
  split
  next hi =>
    rw [cacheF_local,originalD,diffD_eq,diff_split]
    unfold memoFTarget
    rw [static_congr (low_inside cacheP d) (by omega) u i (by omega)]
  · split
    next hi =>
      rw [originalD,diffD_eq,diff_split,static_high _ _ _ hi,zero_add]
    · rfl

theorem slabKB_eq : slabKB = slab := by
  unfold slabKB
  rw [hitK_eq,hitB_eq]
  exact slabInputs_eq

theorem slabKBZ_eq : slabKBZ = slab := by
  unfold slabKBZ
  rw [cacheZ_eq]
  exact slabKB_eq

theorem slabShared_eq : slabShared = slab := by
  unfold slabShared
  rw [hitD_eq]
  exact slabKBZ_eq

theorem batchKB_eq : batchKB = batch := congrArg gather slabKB_eq
theorem batchKBZ_eq : batchKBZ = batch := congrArg gather slabKBZ_eq
theorem batchShared_eq : batchShared = batch := congrArg gather slabShared_eq

#print axioms slabKB_eq
#print axioms slabKBZ_eq
#print axioms slabShared_eq
#print axioms batchKB_eq
#print axioms batchKBZ_eq
#print axioms batchShared_eq
end Memo897
