import BatchAPI
import Zone0064
import Zone0065
import Zone0066
import Zone0067
import Zone0068
import Zone0069
import Zone0070
import Zone0071
import Zone0072
import Zone0073
import Zone0074
import Zone0075
import Zone0076
import Zone0077
import Zone0078
import Zone0079
import Zone0080
import Zone0081
import Zone0082
import Zone0083
import Zone0084
import Zone0085
import Zone0086
import Zone0087
import Zone0088
import Zone0089
import Zone0090
import Zone0091
import Zone0092
import Zone0093
import Zone0094
import Zone0095

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group02 : Covered 512 768 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone64.ready Zone65.ready) (EdenBatch.merge Zone66.ready Zone67.ready)) (EdenBatch.merge (EdenBatch.merge Zone68.ready Zone69.ready) (EdenBatch.merge Zone70.ready Zone71.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone72.ready Zone73.ready) (EdenBatch.merge Zone74.ready Zone75.ready)) (EdenBatch.merge (EdenBatch.merge Zone76.ready Zone77.ready) (EdenBatch.merge Zone78.ready Zone79.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone80.ready Zone81.ready) (EdenBatch.merge Zone82.ready Zone83.ready)) (EdenBatch.merge (EdenBatch.merge Zone84.ready Zone85.ready) (EdenBatch.merge Zone86.ready Zone87.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone88.ready Zone89.ready) (EdenBatch.merge Zone90.ready Zone91.ready)) (EdenBatch.merge (EdenBatch.merge Zone92.ready Zone93.ready) (EdenBatch.merge Zone94.ready Zone95.ready)))))
end EdenBatch
#print axioms EdenBatch.Group02
