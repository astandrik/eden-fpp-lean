import TiltAll
import TiltLink

namespace EdenMoment
noncomputable def U := potential prices

theorem rows : ∀ i, Row (14/1000) (31441037/31250000) sites U i :=
  rows_of_complete all_checked

theorem rangeU : ∀ i, 1 + (14/1000)*(430000000/1000000000) ≤ U i ∧
    U i ≤ 1 + (14/1000)*(1390000000/1000000000) :=
  range_of_complete all_checked

end EdenMoment
