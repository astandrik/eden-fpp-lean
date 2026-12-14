import BatchAPI
import Zone0320
import Zone0321
import Zone0322
import Zone0323
import Zone0324
import Zone0325
import Zone0326
import Zone0327
import Zone0328
import Zone0329
import Zone0330
import Zone0331
import Zone0332
import Zone0333
import Zone0334
import Zone0335
import Zone0336
import Zone0337
import Zone0338
import Zone0339
import Zone0340
import Zone0341
import Zone0342
import Zone0343
import Zone0344
import Zone0345
import Zone0346
import Zone0347
import Zone0348
import Zone0349
import Zone0350
import Zone0351

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group10 : Covered 2560 2816 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone320.ready Zone321.ready) (EdenBatch.merge Zone322.ready Zone323.ready)) (EdenBatch.merge (EdenBatch.merge Zone324.ready Zone325.ready) (EdenBatch.merge Zone326.ready Zone327.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone328.ready Zone329.ready) (EdenBatch.merge Zone330.ready Zone331.ready)) (EdenBatch.merge (EdenBatch.merge Zone332.ready Zone333.ready) (EdenBatch.merge Zone334.ready Zone335.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone336.ready Zone337.ready) (EdenBatch.merge Zone338.ready Zone339.ready)) (EdenBatch.merge (EdenBatch.merge Zone340.ready Zone341.ready) (EdenBatch.merge Zone342.ready Zone343.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone344.ready Zone345.ready) (EdenBatch.merge Zone346.ready Zone347.ready)) (EdenBatch.merge (EdenBatch.merge Zone348.ready Zone349.ready) (EdenBatch.merge Zone350.ready Zone351.ready)))))
end EdenBatch
#print axioms EdenBatch.Group10
