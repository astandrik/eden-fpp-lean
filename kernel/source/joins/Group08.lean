import BatchAPI
import Zone0256
import Zone0257
import Zone0258
import Zone0259
import Zone0260
import Zone0261
import Zone0262
import Zone0263
import Zone0264
import Zone0265
import Zone0266
import Zone0267
import Zone0268
import Zone0269
import Zone0270
import Zone0271
import Zone0272
import Zone0273
import Zone0274
import Zone0275
import Zone0276
import Zone0277
import Zone0278
import Zone0279
import Zone0280
import Zone0281
import Zone0282
import Zone0283
import Zone0284
import Zone0285
import Zone0286
import Zone0287

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group08 : Covered 2048 2304 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone256.ready Zone257.ready) (EdenBatch.merge Zone258.ready Zone259.ready)) (EdenBatch.merge (EdenBatch.merge Zone260.ready Zone261.ready) (EdenBatch.merge Zone262.ready Zone263.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone264.ready Zone265.ready) (EdenBatch.merge Zone266.ready Zone267.ready)) (EdenBatch.merge (EdenBatch.merge Zone268.ready Zone269.ready) (EdenBatch.merge Zone270.ready Zone271.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone272.ready Zone273.ready) (EdenBatch.merge Zone274.ready Zone275.ready)) (EdenBatch.merge (EdenBatch.merge Zone276.ready Zone277.ready) (EdenBatch.merge Zone278.ready Zone279.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone280.ready Zone281.ready) (EdenBatch.merge Zone282.ready Zone283.ready)) (EdenBatch.merge (EdenBatch.merge Zone284.ready Zone285.ready) (EdenBatch.merge Zone286.ready Zone287.ready)))))
end EdenBatch
#print axioms EdenBatch.Group08
