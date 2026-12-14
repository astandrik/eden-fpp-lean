import BatchAPI
import Zone0480
import Zone0481
import Zone0482
import Zone0483
import Zone0484
import Zone0485
import Zone0486
import Zone0487
import Zone0488
import Zone0489
import Zone0490
import Zone0491
import Zone0492
import Zone0493
import Zone0494
import Zone0495
import Zone0496
import Zone0497
import Zone0498
import Zone0499
import Zone0500
import Zone0501
import Zone0502
import Zone0503
import Zone0504
import Zone0505
import Zone0506
import Zone0507
import Zone0508
import Zone0509
import Zone0510
import Zone0511

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group15 : Covered 3840 4096 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone480.ready Zone481.ready) (EdenBatch.merge Zone482.ready Zone483.ready)) (EdenBatch.merge (EdenBatch.merge Zone484.ready Zone485.ready) (EdenBatch.merge Zone486.ready Zone487.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone488.ready Zone489.ready) (EdenBatch.merge Zone490.ready Zone491.ready)) (EdenBatch.merge (EdenBatch.merge Zone492.ready Zone493.ready) (EdenBatch.merge Zone494.ready Zone495.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone496.ready Zone497.ready) (EdenBatch.merge Zone498.ready Zone499.ready)) (EdenBatch.merge (EdenBatch.merge Zone500.ready Zone501.ready) (EdenBatch.merge Zone502.ready Zone503.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone504.ready Zone505.ready) (EdenBatch.merge Zone506.ready Zone507.ready)) (EdenBatch.merge (EdenBatch.merge Zone508.ready Zone509.ready) (EdenBatch.merge Zone510.ready Zone511.ready)))))
end EdenBatch
#print axioms EdenBatch.Group15
