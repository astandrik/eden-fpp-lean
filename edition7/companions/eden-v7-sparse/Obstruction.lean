import Currents

/-! Write out the meaning of sparsity and the speed numerator separately.
The finite sign predicate is the only hypothesis on the input family. -/
namespace CheckFamily
open CurrentFamily
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 20000

def size (x : Int) : Nat := if x = 0 then 0 else 1

theorem size_eq (x : Int) : flag (occupied x) = size x := by
  by_cases hx : x=0 <;> simp [flag,occupied,size,hx]

theorem at_most_four (a b c d e f g h s t u v : Int)
    (ok : tests ⟨a,b,c,d,e,f,g,h,s,t,u,v⟩)
    (small : size a + size b + size c + size d + size e + size f + size g +
       size h + size s + size t + size u + size v ≤ 4) :
    let k := a + 2*b + 3*c + 4*d + 5*e + 6*f + 7*g + 8*h + s + 2*t + 3*u + 4*v
    k ≤ 53362391267 ∧ 4086485 * (244709030338783178 + k) < 10^7 * 10^17 := by
  have r : used ⟨a,b,c,d,e,f,g,h,s,t,u,v⟩ ≤ 4 := by
    simpa only [used,count,size_eq] using small
  have q := sparse _ ok r
  simp only [gain,evaluate,price, Int.one_mul, Int.zero_add] at q
  dsimp only
  omega

theorem eight (a b c d e f g h : Int)
    (ok : tests ⟨a,b,c,d,e,f,g,h,0,0,0,0⟩) :
    a + 2*b + 3*c + 4*d + 5*e + 6*f + 7*g + 8*h ≤ 50354810892 := by
  have q := scalar _ ok rfl rfl rfl rfl
  simp only [gain,evaluate,price,Int.one_mul,Int.zero_add,Int.mul_zero,Int.add_zero] at q
  omega

end CheckFamily
#check CheckFamily.at_most_four
#check CheckFamily.eight
#print axioms CheckFamily.at_most_four
#print axioms CheckFamily.eight
