import BatchAPI
import Zone0128
import Zone0129
import Zone0130
import Zone0131
import Zone0132
import Zone0133
import Zone0134
import Zone0135
import Zone0136
import Zone0137
import Zone0138
import Zone0139
import Zone0140
import Zone0141
import Zone0142
import Zone0143
import Zone0144
import Zone0145
import Zone0146
import Zone0147
import Zone0148
import Zone0149
import Zone0150
import Zone0151
import Zone0152
import Zone0153
import Zone0154
import Zone0155
import Zone0156
import Zone0157
import Zone0158
import Zone0159

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group04 : Covered 1024 1280 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone128.ready Zone129.ready) (EdenBatch.merge Zone130.ready Zone131.ready)) (EdenBatch.merge (EdenBatch.merge Zone132.ready Zone133.ready) (EdenBatch.merge Zone134.ready Zone135.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone136.ready Zone137.ready) (EdenBatch.merge Zone138.ready Zone139.ready)) (EdenBatch.merge (EdenBatch.merge Zone140.ready Zone141.ready) (EdenBatch.merge Zone142.ready Zone143.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone144.ready Zone145.ready) (EdenBatch.merge Zone146.ready Zone147.ready)) (EdenBatch.merge (EdenBatch.merge Zone148.ready Zone149.ready) (EdenBatch.merge Zone150.ready Zone151.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone152.ready Zone153.ready) (EdenBatch.merge Zone154.ready Zone155.ready)) (EdenBatch.merge (EdenBatch.merge Zone156.ready Zone157.ready) (EdenBatch.merge Zone158.ready Zone159.ready)))))
end EdenBatch
#print axioms EdenBatch.Group04
