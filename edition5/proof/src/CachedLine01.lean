import CurveData01A
import CurveData01B
import CurveData01C
import CurveData01D
import CurveData01E
import CurveData01F
import CurveData01G

namespace EdenForty.Packed
set_option autoImplicit false
set_option maxRecDepth 32768
set_option maxHeartbeats 80000000

def pairData (k : ℕ) : ℤ × ℤ :=
  if k < 15 then pairA (k-0) else
  if k < 30 then pairB (k-15) else
  if k < 45 then pairC (k-30) else
  if k < 60 then pairD (k-45) else
  if k < 75 then pairE (k-60) else
  if k < 90 then pairF (k-75) else
  if k < 105 then pairG (k-90) else
  (0,0)

theorem checkPair (k : ℕ) (hk : k < 105) : GoodPair k (pairData k) := by
  unfold pairData
  split
  · have h := checkA ⟨k-0,by omega⟩
    change GoodPair (0+(k-0)) (pairA (k-0)) at h
    rw [show 0+(k-0)=k by omega] at h
    exact h
  split
  · have h := checkB ⟨k-15,by omega⟩
    change GoodPair (15+(k-15)) (pairB (k-15)) at h
    rw [show 15+(k-15)=k by omega] at h
    exact h
  split
  · have h := checkC ⟨k-30,by omega⟩
    change GoodPair (30+(k-30)) (pairC (k-30)) at h
    rw [show 30+(k-30)=k by omega] at h
    exact h
  split
  · have h := checkD ⟨k-45,by omega⟩
    change GoodPair (45+(k-45)) (pairD (k-45)) at h
    rw [show 45+(k-45)=k by omega] at h
    exact h
  split
  · have h := checkE ⟨k-60,by omega⟩
    change GoodPair (60+(k-60)) (pairE (k-60)) at h
    rw [show 60+(k-60)=k by omega] at h
    exact h
  split
  · have h := checkF ⟨k-75,by omega⟩
    change GoodPair (75+(k-75)) (pairF (k-75)) at h
    rw [show 75+(k-75)=k by omega] at h
    exact h
  · have h := checkG ⟨k-90,by omega⟩
    change GoodPair (90+(k-90)) (pairG (k-90)) at h
    rw [show 90+(k-90)=k by omega] at h
    exact h


def X : Signal := get (fun k ↦ (pairData k).1)
def Y : Signal := get (fun k ↦ (pairData k).2)

theorem x_correct (a : Atm) : fwd phiSeed a ≡ X a [ZMOD period] :=
  get_correct _ _ (fwd_low phiSeed) (fwd_high phiSeed) (fun k hk ↦ (checkPair k hk).1) a

theorem y_correct (a : Atm) : back phiSeed psiSeed a ≡ Y a [ZMOD period] :=
  get_correct _ _ (back_low phiSeed psiSeed) (back_high phiSeed psiSeed)
    (fun k hk ↦ (checkPair k hk).2) a

def cachedLine (d : ℕ) (m : Terms) (a : Atm) : ℤ :=
  assemble X Y (skew (total firstTable) (-(d : ℤ))) (psi (total m)) (-(d : ℤ)) 0 a

theorem cachedLine_correct (d : ℕ) (m : Terms) (hm : spread (-(d : ℤ)) firstTable = m)
    (a : Atm) : lineTarget d a ≡ cachedLine d m a [ZMOD radix^399] :=
  (fastLine_correct d m hm a).trans (assemble_congr _ _ _ _ _ x_correct y_correct)

def cachedTarget (d : ℕ) (m : Terms) (i : ℕ) : ℤ :=
  diffZ01 (-(d : ℤ)-61) i (cachedLine d m)

theorem cachedTarget_correct (d : ℕ) (m : Terms) (hm : spread (-(d : ℤ)) firstTable = m)
    (i : ℕ) :
    target d i ≡ cachedTarget d m i [ZMOD radix^399] := by
  rw [target_diff]
  exact diff_congr _ _ (cachedLine_correct d m hm)

end EdenForty.Packed
#check EdenForty.Packed.cachedLine_correct
#print axioms EdenForty.Packed.cachedLine_correct
#print axioms EdenForty.Packed.cachedTarget_correct
