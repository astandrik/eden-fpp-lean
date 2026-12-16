import PriceCoverData3
import PriceCoverage01

namespace EdenPrice
open Cover01
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 3000000

theorem certified_of_plan3 (A : ℕ → ℕ → ℤ)
    (tests : ∀ row ∈ plan3, ∀ k < 156, row.2.2.2.testBit k = true →
      BlockBound 3 A row.1 row.2.1 k row.2.2.1) : Certified g01 3 A := by
  apply certified_of_coverage 3 A groups3 paths3 covered3
  rw [groups3_eq]
  exact tests

end EdenPrice

#check EdenPrice.certified_of_plan3
#print axioms EdenPrice.certified_of_plan3
