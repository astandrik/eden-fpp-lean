import BatchAPI
import Zone0096
import Zone0097
import Zone0098
import Zone0099
import Zone0100
import Zone0101
import Zone0102
import Zone0103
import Zone0104
import Zone0105
import Zone0106
import Zone0107
import Zone0108
import Zone0109
import Zone0110
import Zone0111
import Zone0112
import Zone0113
import Zone0114
import Zone0115
import Zone0116
import Zone0117
import Zone0118
import Zone0119
import Zone0120
import Zone0121
import Zone0122
import Zone0123
import Zone0124
import Zone0125
import Zone0126
import Zone0127

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group03 : Covered 768 1024 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone96.ready Zone97.ready) (EdenBatch.merge Zone98.ready Zone99.ready)) (EdenBatch.merge (EdenBatch.merge Zone100.ready Zone101.ready) (EdenBatch.merge Zone102.ready Zone103.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone104.ready Zone105.ready) (EdenBatch.merge Zone106.ready Zone107.ready)) (EdenBatch.merge (EdenBatch.merge Zone108.ready Zone109.ready) (EdenBatch.merge Zone110.ready Zone111.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone112.ready Zone113.ready) (EdenBatch.merge Zone114.ready Zone115.ready)) (EdenBatch.merge (EdenBatch.merge Zone116.ready Zone117.ready) (EdenBatch.merge Zone118.ready Zone119.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone120.ready Zone121.ready) (EdenBatch.merge Zone122.ready Zone123.ready)) (EdenBatch.merge (EdenBatch.merge Zone124.ready Zone125.ready) (EdenBatch.merge Zone126.ready Zone127.ready)))))
end EdenBatch
#print axioms EdenBatch.Group03
