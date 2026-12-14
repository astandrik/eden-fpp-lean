import BandPart1_0
import BandPart1_9
import BandPart1_18
import BandPart1_27
import BandPart1_36
import BandPart1_45
import BandPart1_54
import BandPart1_63
import BandPart1_72

namespace EdenBands

theorem all1 : Checked 1 0 81 :=
  (merge (merge (merge rows1_0 rows1_9) (merge rows1_18 rows1_27)) (merge (merge rows1_36 rows1_45) (merge rows1_54 (merge rows1_63 rows1_72))))

end EdenBands
