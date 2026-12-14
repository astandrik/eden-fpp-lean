import BatchAPI
import Zone0800
import Zone0801
import Zone0802
import Zone0803
import Zone0804
import Zone0805
import Zone0806
import Zone0807
import Zone0808
import Zone0809
import Zone0810
import Zone0811
import Zone0812
import Zone0813
import Zone0814
import Zone0815
import Zone0816
import Zone0817
import Zone0818
import Zone0819
import Zone0820

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group25 : Covered 6400 6567 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone800.ready Zone801.ready) (EdenBatch.merge Zone802.ready (EdenBatch.merge Zone803.ready Zone804.ready))) (EdenBatch.merge (EdenBatch.merge Zone805.ready Zone806.ready) (EdenBatch.merge Zone807.ready (EdenBatch.merge Zone808.ready Zone809.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone810.ready Zone811.ready) (EdenBatch.merge Zone812.ready (EdenBatch.merge Zone813.ready Zone814.ready))) (EdenBatch.merge (EdenBatch.merge Zone815.ready (EdenBatch.merge Zone816.ready Zone817.ready)) (EdenBatch.merge Zone818.ready (EdenBatch.merge Zone819.ready Zone820.ready)))))
end EdenBatch
#print axioms EdenBatch.Group25
