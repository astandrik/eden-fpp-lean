import PortSide7
import W7Projection

/-! The right code 64650 uses only slots 144 through 158. No tail mass is
returned at the upper edge. The two sparse signals have the original scale. -/
namespace Port7.Clip
open Signed1329 Finset
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 60000

theorem placement (k : ℕ) : Signed1329.slot 64650 k = 144 + k := by
  have h : height 64650 = 30 := by decide +kernel
  unfold Signed1329.slot location
  rw [h]
  omega

def coefficients : List (ℕ × ℤ) :=
  [(144, 1048045974022591700000000000000000),
   (145, 1229900186168787380000000000000000),
   (146, 42449627074573839808620920000000000000000),
   (147, 1049988890020587427690000000000000),
   (148, 1232180231898531055066000000000000),
   (149, 42528322152458242080881517244000000000000),
   (150, 3798835755534822685698878720000000000000),
   (151, 4457999857605684280279524608000000000000),
   (152, 153866495494532639562725034021596672000000000000),
   (153, 1301837443647883747631423020000000000000),
   (154, 1527728891661690098926647628000000000000),
   (155, 52729093345458489922738153441929352000000000000),
   (156, 464401647254418126221847320000000000000),
   (157, 544983413488107419882402648000000000000),
   (158, 18809935086247360746866453895750032000000000000)]

theorem derive :
    (List.range 15).map (fun k => (144+k, atomMass 64650 k)) = coefficients := by
  decide +kernel

def sparse (a : ℕ → Vec) (i : ℤ) : ℤ :=
  1048045974022591700000000000000000 * a 144 i +
  1229900186168787380000000000000000 * a 145 i +
  42449627074573839808620920000000000000000 * a 146 i +
  1049988890020587427690000000000000 * a 147 i +
  1232180231898531055066000000000000 * a 148 i +
  42528322152458242080881517244000000000000 * a 149 i +
  3798835755534822685698878720000000000000 * a 150 i +
  4457999857605684280279524608000000000000 * a 151 i +
  153866495494532639562725034021596672000000000000 * a 152 i +
  1301837443647883747631423020000000000000 * a 153 i +
  1527728891661690098926647628000000000000 * a 154 i +
  52729093345458489922738153441929352000000000000 * a 155 i +
  464401647254418126221847320000000000000 * a 156 i +
  544983413488107419882402648000000000000 * a 157 i +
  18809935086247360746866453895750032000000000000 * a 158 i

theorem aggregate (a : ℕ → Vec) :
    mix (nx 0) (weight 0 64650) a = sparse a := by
  funext i
  calc
    _ = ∑ j ∈ range (nx 0), ∑ k ∈ range 78,
        if Signed1329.slot 64650 k = j then atomMass 64650 k * a j i else 0 := by
      unfold mix
      apply sum_congr rfl
      intro j hj
      rw [Marked1329.weight_recover _ _ _ (mem_range.mp hj) (by decide), sum_mul]
      exact sum_congr rfl fun k _ => by split <;> simp
    _ = ∑ k ∈ range 78, if 144+k < nx 0 then atomMass 64650 k * a (144+k) i else 0 := by
      rw [sum_comm]
      refine sum_congr rfl fun k _ => ?_
      rw [sum_ite_eq, placement]
      simp only [mem_range]
    _ = ∑ k ∈ range 15, atomMass 64650 k * a (144+k) i := by
      have L : nx 0 = 159 := rfl
      rw [L, ← sum_filter]
      have r : (range 78).filter (fun k => 144+k < 159) = range 15 := by
        ext k
        simp only [mem_filter, mem_range]
        omega
      rw [r]
    _ = (coefficients.map (fun q => q.2 * a q.1 i)).sum := by
      have r : (List.range 15).toFinset = range 15 := by ext; simp
      rw [← r, List.sum_toFinset _ List.nodup_range, ← derive, List.map_map]
      rfl
    _ = _ := by simp only [coefficients, sparse, List.map_cons, List.map_nil,
        List.sum_cons, List.sum_nil, add_zero, add_assoc]

def clipOrig : Vec := sparse orig
def clipInc : Vec := sparse inc

theorem agg_orig : mix (nx 0) (weight 0 64650) orig = clipOrig := aggregate orig
theorem agg_inc : mix (nx 0) (weight 0 64650) inc = clipInc := aggregate inc

#check agg_orig
#check agg_inc
#print axioms placement
#print axioms derive
#print axioms aggregate
#print axioms agg_orig
#print axioms agg_inc
end Port7.Clip
