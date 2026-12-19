import X6Chunks
import X6StoneBridge

namespace Raw1184.Chunks
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000

theorem valid0_408 :
    Signed1184.Poly.Valid 0 408 (interpreted block0_408) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check0_408 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid408_420 :
    Signed1184.Poly.Valid 408 420 (interpreted block408_420) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check408_420 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid0_204 :
    Signed1184.Poly.Valid 0 204 (interpreted block0_204) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check0_204 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid204_204 :
    Signed1184.Poly.Valid 204 204 (interpreted block204_204) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check204_204 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid408_204 :
    Signed1184.Poly.Valid 408 204 (interpreted block408_204) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check408_204 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid612_216 :
    Signed1184.Poly.Valid 612 216 (interpreted block612_216) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check612_216 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid0_96 :
    Signed1184.Poly.Valid 0 96 (interpreted block0_96) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check0_96 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid96_108 :
    Signed1184.Poly.Valid 96 108 (interpreted block96_108) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check96_108 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid204_96 :
    Signed1184.Poly.Valid 204 96 (interpreted block204_96) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check204_96 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid300_108 :
    Signed1184.Poly.Valid 300 108 (interpreted block300_108) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check300_108 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid408_96 :
    Signed1184.Poly.Valid 408 96 (interpreted block408_96) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check408_96 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid504_108 :
    Signed1184.Poly.Valid 504 108 (interpreted block504_108) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check504_108 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid612_108 :
    Signed1184.Poly.Valid 612 108 (interpreted block612_108) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check612_108 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid720_108 :
    Signed1184.Poly.Valid 720 108 (interpreted block720_108) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check720_108 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid0_48 :
    Signed1184.Poly.Valid 0 48 (interpreted block0_48) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check0_48 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid48_48 :
    Signed1184.Poly.Valid 48 48 (interpreted block48_48) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check48_48 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid96_48 :
    Signed1184.Poly.Valid 96 48 (interpreted block96_48) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check96_48 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid144_60 :
    Signed1184.Poly.Valid 144 60 (interpreted block144_60) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check144_60 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid204_48 :
    Signed1184.Poly.Valid 204 48 (interpreted block204_48) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check204_48 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid252_48 :
    Signed1184.Poly.Valid 252 48 (interpreted block252_48) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check252_48 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid300_48 :
    Signed1184.Poly.Valid 300 48 (interpreted block300_48) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check300_48 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid348_60 :
    Signed1184.Poly.Valid 348 60 (interpreted block348_60) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check348_60 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid408_48 :
    Signed1184.Poly.Valid 408 48 (interpreted block408_48) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check408_48 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid456_48 :
    Signed1184.Poly.Valid 456 48 (interpreted block456_48) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check456_48 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid504_48 :
    Signed1184.Poly.Valid 504 48 (interpreted block504_48) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check504_48 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid552_60 :
    Signed1184.Poly.Valid 552 60 (interpreted block552_60) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check552_60 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid612_48 :
    Signed1184.Poly.Valid 612 48 (interpreted block612_48) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check612_48 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid660_60 :
    Signed1184.Poly.Valid 660 60 (interpreted block660_60) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check660_60 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid720_48 :
    Signed1184.Poly.Valid 720 48 (interpreted block720_48) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check720_48 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel

theorem valid768_60 :
    Signed1184.Poly.Valid 768 60 (interpreted block768_60) := by
  intro up i hi
  refine Eq.trans ?_ (Signed1184.Archive.check768_60 up i hi)
  rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl | rfl | rfl
  all_goals cases up <;> decide +kernel
end Raw1184.Chunks
#print axioms Raw1184.Chunks.valid0_408
#print axioms Raw1184.Chunks.valid408_420
#print axioms Raw1184.Chunks.valid0_204
#print axioms Raw1184.Chunks.valid204_204
#print axioms Raw1184.Chunks.valid408_204
#print axioms Raw1184.Chunks.valid612_216
#print axioms Raw1184.Chunks.valid0_96
#print axioms Raw1184.Chunks.valid96_108
#print axioms Raw1184.Chunks.valid204_96
#print axioms Raw1184.Chunks.valid300_108
#print axioms Raw1184.Chunks.valid408_96
#print axioms Raw1184.Chunks.valid504_108
#print axioms Raw1184.Chunks.valid612_108
#print axioms Raw1184.Chunks.valid720_108
#print axioms Raw1184.Chunks.valid0_48
#print axioms Raw1184.Chunks.valid48_48
#print axioms Raw1184.Chunks.valid96_48
#print axioms Raw1184.Chunks.valid144_60
#print axioms Raw1184.Chunks.valid204_48
#print axioms Raw1184.Chunks.valid252_48
#print axioms Raw1184.Chunks.valid300_48
#print axioms Raw1184.Chunks.valid348_60
#print axioms Raw1184.Chunks.valid408_48
#print axioms Raw1184.Chunks.valid456_48
#print axioms Raw1184.Chunks.valid504_48
#print axioms Raw1184.Chunks.valid552_60
#print axioms Raw1184.Chunks.valid612_48
#print axioms Raw1184.Chunks.valid660_60
#print axioms Raw1184.Chunks.valid720_48
#print axioms Raw1184.Chunks.valid768_60
