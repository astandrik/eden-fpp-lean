import ReadScatter

/-! Digitwise saturation from base B to base C. Expansion visits the most
significant digit first. Strided reads compress the least significant digit first. -/
namespace EdenReads

def clipAddr (B C : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | w+1, m, i => C * clipAddr B C w m (i/B) + min (C-1) (i%B + m)

def spreadGrid (B C m x : Nat) : Nat → Nat → Nat
  | _, 0 => x
  | j, w+1 =>
    let z := spreadGrid B C m x (j+1) w
    scatter B w (B^(j+1)) (B^j) (C^j)
      (fun d ↦ C^j * min (C-1) (d+m)) z B

theorem spreadGrid_lane {B C m x j w i y : Nat} (hC : 0 < C) (hCB : C ≤ B)
    (hi : i < B^w) (hy : y < C^j) :
    Wide.lane (spreadGrid B C m x j w) (B^j*i+y) =
      Wide.lane x (C^j*clipAddr B C w m i+y) := by
  have hB : 0 < B := by omega
  induction w generalizing j i y with
  | zero =>
    have : i = 0 := by simpa using hi
    simp [this,spreadGrid,clipAddr]
  | succ w ih =>
    have qi : i/B < B^w := (Nat.div_lt_iff_lt_mul hB).mpr (by rwa [← Nat.pow_succ])
    have u := Nat.mod_lt i hB
    have low : C^j * min (C-1) (i%B+m) + y < C^(j+1) := by
      have h := Nat.mul_le_mul_left (C^j)
        (show min (C-1) (i%B+m) < C by omega)
      rw [Nat.mul_succ] at h
      rw [Nat.pow_succ]
      omega
    have pos : B^j*i+y = B^(j+1)*(i/B)+(B^j*(i%B)+y) := by
      calc
        _ = B^j*(B*(i/B)+i%B)+y := by rw [Nat.div_add_mod]
        _ = _ := by ring
    rw [spreadGrid,pos,
      scatter_lane hB (Nat.pow_le_pow_left hCB j) (by rw [Nat.pow_succ]) qi u hy,
      ih qi low,clipAddr]
    congr 1
    ring

def clip (B C w m x : Nat) :=
  trim (B^w) (spreadGrid B C m (trim (C^w) x) 0 w)

theorem clipAddr_lt {B C w m i : Nat} (hC : 0 < C) :
    clipAddr B C w m i < C^w := by
  induction w generalizing i with
  | zero => simp [clipAddr]
  | succ w ih =>
    have e := Nat.mul_le_mul_left C (ih (i := i/B))
    rw [Nat.mul_succ] at e
    rw [clipAddr,Nat.pow_succ']
    omega

theorem clip_lane {B C w m x i : Nat} (hC : 0 < C) (hCB : C ≤ B) (hi : i < B^w) :
    Wide.lane (clip B C w m x) i = Wide.lane x (clipAddr B C w m i) := by
  have h := spreadGrid_lane (m := m) (x := trim (C^w) x) hC hCB hi
    (show 0 < C^0 by simp)
  simp only [Nat.pow_zero,Nat.one_mul,Nat.add_zero] at h
  exact (trim_lane _ hi).trans (h.trans (trim_lane _ (clipAddr_lt hC)))

theorem clip_rep {B C w m x : Nat} (hC : 0 < C) (hCB : C ≤ B) :
    Wide.Rep (B^w) (clip B C w m x) (fun i ↦ Wide.lane x (clipAddr B C w m i)) :=
  ⟨by rw [clip,trim,Nat.shiftLeft_eq,Nat.one_mul]; exact Nat.mod_lt _ (Nat.two_pow_pos _),
    fun _ hi ↦ clip_lane hC hCB hi⟩

def squeezeGrid (C t x : Nat) : Nat → Nat → Nat
  | 0, _ => x >>> (80*t)
  | j+1, h =>
    let z := squeezeGrid C t x j (h+1)
    scatter C h (C^(j+2)) (C^j) (C^j) (fun d ↦ C^(j+1)*d) z C

theorem squeezeGrid_lane {C t x j h i y : Nat} (hC : 0 < C)
    (hi : i < C^h) (hy : y < C^j) :
    Wide.lane (squeezeGrid C t x j h) (C^(j+1)*i+y) =
      Wide.lane x (C^(j+1)*i+(C*y+t)) := by
  induction j generalizing i y h with
  | zero =>
    have : y = 0 := by simpa using hy
    rw [squeezeGrid,Wide.lane_shift_right]
    simp [this,Nat.add_comm]
  | succ j ih =>
    let d := y/C^j
    let r := y%C^j
    have hd : d < C := (Nat.div_lt_iff_lt_mul (Nat.pow_pos hC)).mpr (by rwa [← Nat.pow_succ'])
    have hr : r < C^j := Nat.mod_lt _ (Nat.pow_pos hC)
    have ht : C*i+d < C^(h+1) := by
      have e := Nat.mul_le_mul_left C hi
      rw [Nat.mul_succ] at e
      rw [Nat.pow_succ']
      omega
    have hs : C^j*C ≤ C^(j+2) := by
      rw [← Nat.pow_succ]
      exact Nat.pow_le_pow_right hC (by omega)
    have e : y = C^j*d+r := (Nat.div_add_mod y (C^j)).symm
    rw [squeezeGrid,e,scatter_lane hC (Nat.le_refl _) hs hi hd hr,
      show C^(j+2)*i+(C^(j+1)*d+r) = C^(j+1)*(C*i+d)+r by ring,ih ht hr]
    congr 1
    ring

def thin (C w t x : Nat) := trim (C^w) (squeezeGrid C t (trim (C^(w+1)) x) w 0)

theorem thin_lane {C w t x i : Nat} (hC : 0 < C) (ht : t < C) (hi : i < C^w) :
    Wide.lane (thin C w t x) i = Wide.lane x (C*i+t) := by
  have h := squeezeGrid_lane (t := t) (x := trim (C^(w+1)) x)
    hC (show 0 < C^0 by simp) hi
  simp only [Nat.mul_zero,Nat.zero_add] at h
  have lim : C*i+t < C^(w+1) := by
    have e := Nat.mul_le_mul_left C hi
    rw [Nat.mul_succ] at e
    rw [Nat.pow_succ']
    omega
  exact (trim_lane _ hi).trans (h.trans (trim_lane _ lim))

theorem thin_rep {C w t x : Nat} (hC : 0 < C) (ht : t < C) :
    Wide.Rep (C^w) (thin C w t x) (fun i ↦ Wide.lane x (C*i+t)) :=
  ⟨by rw [thin,trim,Nat.shiftLeft_eq,Nat.one_mul]; exact Nat.mod_lt _ (Nat.two_pow_pos _),
    fun _ hi ↦ thin_lane hC ht hi⟩

end EdenReads
#check EdenReads.clip_lane
#check EdenReads.thin_lane
#print axioms EdenReads.clip_rep
#print axioms EdenReads.thin_rep
