import RateLog
import Physical
import JointWall
import ScanCheck

/-! Six signed widths for the rate in the archived bjquinn-2 program.
These constants are used as bounds only when a finite checker proves them. -/
noncomputable section
namespace Quinn
open EdenLower
set_option maxHeartbeats 2400000

def test : ℝ := 13728492/10000000
def capSum : ℝ := 75543584820
def effective : ℝ := test - 28/(2*capSum)
def goal : ℝ := 38433408574/100000000000

def lowerZ : ℕ → ℤ
  | 0 => 3174609244
  | 1 => -1000000015
  | 2 => -99999998
  | 3 => -48000002
  | 4 => -221413
  | _ => -1595

def upperZ : ℕ → ℤ
  | 0 => 74954557419
  | 1 => 521104075
  | 2 => 56553371
  | 3 => 11369479
  | 4 => 450
  | _ => 26

def lo (k : ℕ) : ℝ := lowerZ k
def hi (k : ℕ) : ℝ := upperZ k

def Bounds (g : Tables) : Prop :=
  ∀ k < 6, ∀ x : Word k, Good x → lo k ≤ g k x ∧ g k x ≤ hi k

theorem signs (k : ℕ) (hk : k < 6) : 0 ≤ hi k ∧ (k ≠ 0 → lo k ≤ 0) := by
  interval_cases k <;> norm_num [hi,lo,upperZ,lowerZ]

theorem margins :
    ∑ k ∈ Finset.range 6, ((6:ℝ)+k)*lo k = 10813423682 ∧
    ∑ k ∈ Finset.range 6, hi k = capSum := by
  norm_num [Finset.sum_range_succ,lo,hi,lowerZ,upperZ,capSum]

theorem rate_eq : effective = 12963743746408643/9442948102500000 := by
  norm_num [effective,test,capSum]

theorem rate_pos : 0 < effective := by rw [rate_eq]; norm_num

/-- An independent bracket using thirteen positive terms. -/
theorem logarithm :
    38433408574925/100000000000000 < Real.log (100/59) / effective ∧
    Real.log (100/59) / effective < 38433408574926/100000000000000 := by
  have h := Real.sum_range_le_log_div (x := 41/159) (by norm_num) (by norm_num) 13
  have H := Real.log_div_le_sum_range_add (x := 41/159) (by norm_num) (by norm_num) 13
  rw [show (1+(41:ℝ)/159)/(1-41/159) = 100/59 by norm_num] at h H
  have l : effective * (38433408574925/100000000000000)/2 <
      ∑ i ∈ Finset.range 13, (41/159:ℝ)^(2*i+1)/(2*(i:ℝ)+1) := by
    norm_num [rate_eq,Finset.sum_range_succ]
  have u : (∑ i ∈ Finset.range 13, (41/159:ℝ)^(2*i+1)/(2*(i:ℝ)+1)) +
      (41/159:ℝ)^(2*13+1)/(1-(41/159)^2) <
      effective * (38433408574926/100000000000000)/2 := by
    norm_num [rate_eq,Finset.sum_range_succ]
  rw [lt_div_iff₀ rate_pos,div_lt_iff₀ rate_pos]
  constructor
  · linarith only [l.trans_le h]
  · linarith only [H.trans_lt u]

theorem target : goal < Real.log (100/59) / effective :=
  lt_trans (by norm_num [goal]) logarithm.1

theorem correction (L V mass : ℝ) (high : V ≤ capSum * mass)
    (slack : 2 * (L - test*V) ≤ -(28:ℝ)*mass) :
    L ≤ effective * V := by
  unfold effective capSum at *
  linarith only [high,slack]

end Quinn
end

#print axioms Quinn.margins
#print axioms Quinn.rate_eq
#print axioms Quinn.logarithm
#print axioms Quinn.correction
