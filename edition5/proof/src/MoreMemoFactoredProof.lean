import MoreMemoFactored
import MoreMemoLinearProof
namespace Memo897
open Arithmetic897 Accelerate897 Finset
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000

theorem k_zero (x : Int) : kernel (fun _ => 0) x = 0 := by
  simp [kernel, Packed897.tot_chan, Packed897.tot_step]

theorem k_mul (z : Int) (f : Sig) (x : Int) :
    kernel (fun i => z*f i) x = z*kernel f x := by
  simp only [kernel, Packed897.tot_chan, Packed897.tot_step, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  refine Finset.sum_congr rfl fun a _ => ?_
  split <;> ring

theorem k_add (f g : Sig) (x : Int) :
    kernel (fun i => f i+g i) x = kernel f x + kernel g x := by
  simp only [kernel, Packed897.tot_chan, Packed897.tot_step, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  refine Finset.sum_congr rfl fun a _ => ?_
  split <;> ring

theorem k_sub (f g : Sig) (x : Int) :
    kernel (fun i => f i-g i) x = kernel f x - kernel g x := by
  simp only [kernel, Packed897.tot_chan, Packed897.tot_step, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  refine Finset.sum_congr rfl fun a _ => ?_
  split <;> ring

theorem k_sum (s : Finset Int) (g : Int → Sig) (x : Int) :
    kernel (fun i => ∑ j ∈ s, g j i) x = ∑ j ∈ s, kernel (g j) x := by
  induction s using Finset.induction_on with
  | empty => simp only [Finset.sum_empty, k_zero]
  | @insert a s ha ih =>
    simp only [Finset.sum_insert ha]
    exact (k_add (g a) (fun i => ∑ j ∈ s, g j i) x).trans
      (congrArg (fun t => kernel (g a) x + t) ih)

theorem k_delta (u : Nat) (t x : Int) :
    kernel (fun i => increment u cacheP i t) x = imageDelta u t x := by
  by_cases skip : (t ≤ -(depth:Int) || occupied u (-t)) = true
  · simp only [increment,imageDelta,if_pos skip,k_zero]
  · simp only [increment,imageDelta,if_neg skip,cacheB_local,memoBTarget,
      cacheK_local,memoKTarget,cacheMove_eq,displacedP]
    exact k_sub (site u cacheP) (displaced t (add u t)) x

theorem k_vert (d u v : Nat) (x : Int) :
    kernel (vert u v (d:Int) cacheP) x = imageVert d u v x := by
  let term (j i : Int) : Int :=
    if occupied v j then increment u cacheP i ((d:Int)-j) else 0
  have h : vert u v (d:Int) cacheP =
      fun i => ∑ j ∈ Ico (0:Int) (0+(depth:Int)), term j i := by
    funext i
    unfold vert
    rw [Packed897.tot_span]
  rw [h, k_sum, imageVert, Packed897.tot_span]
  refine Finset.sum_congr rfl fun j _ => ?_
  by_cases hj : occupied v j = true
  · simp only [term, if_pos hj]
    exact k_delta _ _ _
  · simp only [term, if_neg hj, k_zero]

theorem vertical_high (d u v : Nat) (f : Sig) (i : Int)
    (hi : 21+3*(d:Int) ≤ i) : vert u v (d:Int) f i = 0 := by
  rw [vert,Packed897.tot_span]
  refine Finset.sum_eq_zero fun j hj => ?_
  have h0 := (Finset.mem_Ico.mp hj).1
  split
  · unfold increment
    split
    · rfl
    · dsimp only
      let a := 3 * max ((d:Int)-j) 0
      rw [site_high u f i (by omega),
        site_high _ _ (i-a) (by unfold a; omega),
        show (i-a)%3 = i%3 by unfold a; omega,sub_add_cancel,sub_self]
  · rfl

theorem vertical_low (d u v : Nat) (f : Sig) (i : Int)
    (hi : i < -33) : vert u v (d:Int) f i = 0 := by
  rw [vert,Packed897.tot_span]
  refine Finset.sum_eq_zero fun j _ => ?_
  split
  · unfold increment
    split
    · rfl
    · dsimp only
      rw [site,if_pos (by omega),site,if_pos (by omega),sub_self]
  · rfl

theorem vertical_window (d u v : Nat) (i : Int) (hi : i < 45+3*(d:Int)) :
    vert u v (d:Int) (lowWindow cacheP d) i = vert u v (d:Int) cacheP i := by
  rw [vert,vert,Packed897.tot_span,Packed897.tot_span]
  refine Finset.sum_congr rfl fun j hj => ?_
  have h0 := (Finset.mem_Ico.mp hj).1
  split
  · unfold increment
    split
    · rfl
    · dsimp only
      have hg := low_inside cacheP d
      rw [← site_same hg (by omega) u i (by omega)]
      apply congrArg (fun z => site u cacheP i - z)
      symm
      unfold site
      split
      · rfl
      · split
        · split
          · dsimp only
            rw [sub_add_cancel, hg i (by omega) (by omega)]
          · rfl
        · apply lin_close
          intro k hk
          have := sites_range k hk
          exact hg _ (by omega) (by omega)
  · rfl

theorem low_image (d u v : Nat) (hd : d ≠ 0) :
    cut (-33) (78+3*d) (hitFastD d u v) =
      fun i => localCore u i + Lam*b*(4*vert u v (d:Int) cacheP i) := by
  funext i
  rw [hitFastD_eq,hitD_eq,originalD,diffD_eq,cut_at]
  by_cases below : i < -33
  · rw [if_neg (by omega),localCore,if_neg (by omega),vertical_low d u v _ i below]
    ring
  by_cases above : 45+3*(d:Int) ≤ i
  · rw [if_neg (by omega),localCore,if_neg (by omega),
      vertical_high d u v _ i (by omega)]
    ring
  rw [if_pos (by omega),diff_split,vertical_window d u v i (by omega)]
  have hs : fixed u (lowWindow cacheP d) i = localCore u i := by
    unfold localCore
    split
    next h =>
      rw [cacheF_local]
      exact (static_congr (low_inside cacheP d) (by omega) u i (by omega)).symm
    next h => exact static_high u _ _ (by omega)
  rw [hs]

theorem image_high (d u v : Nat) (i : Int) (hi : 42 ≤ i) :
    imageVert d u v (i+3*(d:Int)) = 0 := by
  rw [← k_vert]
  simp only [kernel,Packed897.tot_chan,Packed897.tot_step]
  refine Finset.sum_eq_zero fun j _ => ?_
  refine Finset.sum_eq_zero fun e he => ?_
  have ht := (Finset.mem_Ico.mp he).2
  split
  · rfl
  · rw [vertical_high d u v _ _ (by omega),mul_zero]

theorem full_image (d u v : Nat) (hd : d ≠ 0) (x : Int) :
    stepK (cut (-33) (78+3*d) (hitFastD d u v)) x =
      kernel (localCore u) x + Lam*b*(4*imageVert d u v x) := by
  rw [stepK_eq,low_image d u v hd]
  let r := vert u v (d:Int) cacheP
  rw [k_add (localCore u) (fun i => Lam*b*(4*r i)) x,
      k_mul _ (fun i => 4*r i) x, k_mul 4 r x]
  exact congrArg (fun t => kernel (localCore u) x + Lam*b*(4*t)) (k_vert d u v x)

theorem factored_eq : factored = first cacheZ hitFastD := by
  funext d u v
  unfold factored
  split
  · rfl
  next hd =>
    funext i
    unfold first
    dsimp only
    rw [cut_at, cut_at]
    split
    · rw [full_image d u v hd,cacheLeft_local]
      unfold memoLeftTarget baseFirst
      split
      next hi =>
        rw [image_high d u v i hi]
        ring
      · ring
    · rfl

theorem slabFactored_eq : slabFactored = slab := by
  unfold slabFactored
  rw [factored_eq]
  exact slabFused_eq

theorem slabFactoredOldRight_eq : slabFactoredOldRight = slab := by
  unfold slabFactoredOldRight
  rw [factored_eq,hitFastD_eq]
  exact slabShared_eq

theorem batchFactored_eq : batchFactored = batch := congrArg gather slabFactored_eq
theorem batchFactoredOldRight_eq : batchFactoredOldRight = batch :=
  congrArg gather slabFactoredOldRight_eq

#print axioms k_vert
#print axioms low_image
#print axioms factored_eq
#print axioms slabFactored_eq
#print axioms batchFactored_eq
#print axioms slabFactoredOldRight_eq
#print axioms batchFactoredOldRight_eq
end Memo897
