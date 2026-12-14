import WideOps
import BaseFast
import NumG0
import NumG1
import NumG2
import NumG3
import NumG4
import NumG5
import NumF0
import NumF1
import NumF2
import NumF3
import NumF4
import NumF5
import NumR1
import NumR2
import NumR3
import NumR4
import NumR5
import NumU0
import NumU1
import NumU2
import NumU3
import NumU4
import NumU5

namespace LatticeNums

noncomputable def G : Nat → Nat
  | 0 => g0
  | 1 => g1
  | 2 => g2
  | 3 => g3
  | 4 => g4
  | 5 => g5
  | _ => 0

noncomputable def F : Nat → Nat
  | 0 => f0
  | 1 => f1
  | 2 => f2
  | 3 => f3
  | 4 => f4
  | 5 => f5
  | _ => 0

noncomputable def R : Nat → Nat
  | 0 => Wide.splat (EdenBaseFast.count 0) (2^46)
  | 1 => R1
  | 2 => R2
  | 3 => R3
  | 4 => R4
  | 5 => R5
  | _ => 0

noncomputable def U : Nat → Nat
  | 0 => u0
  | 1 => u1
  | 2 => u2
  | 3 => u3
  | 4 => u4
  | 5 => u5
  | _ => 0

def read (A : Nat → Nat) (k n : Nat) : Int := (Wide.lane (A k) n : Int) - 2^46

end LatticeNums
#print axioms LatticeNums.G
#print axioms LatticeNums.F
#print axioms LatticeNums.R
#print axioms LatticeNums.U
