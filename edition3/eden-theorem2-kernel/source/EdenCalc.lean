import T2Numbers

/-! Exact constants for the seven-column static strip. -/
noncomputable section
namespace EdenCalc

def η : ℝ := 14 / 1000
def s : ℝ := 737 / 100000
def t : ℝ := s / (1 - s)
def β : ℝ := 2 * η / (2 * η + s + t)
def h : ℝ := β * s
def z : ℝ := 543 / 100000
def b : ℝ := 5144 / 10000
def D : ℝ := 7
def H : ℕ := 572500
def m : ℕ := 499997
def cutoff : ℝ := 219150
def a : ℝ := 21747912 / 100
def Q : ℝ := 3047325493850366 / 10^12
def Q' : ℝ := 3047326 / 1000
def δ : ℝ := 2 * Real.exp (13728496/10000000 * cutoff - (H:ℝ) * Real.log (100/59))

end EdenCalc
end
