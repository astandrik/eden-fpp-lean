import BatchAPI
import Zone0768
import Zone0769
import Zone0770
import Zone0771
import Zone0772
import Zone0773
import Zone0774
import Zone0775
import Zone0776
import Zone0777
import Zone0778
import Zone0779
import Zone0780
import Zone0781
import Zone0782
import Zone0783
import Zone0784
import Zone0785
import Zone0786
import Zone0787
import Zone0788
import Zone0789
import Zone0790
import Zone0791
import Zone0792
import Zone0793
import Zone0794
import Zone0795
import Zone0796
import Zone0797
import Zone0798
import Zone0799

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group24 : Covered 6144 6400 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone768.ready Zone769.ready) (EdenBatch.merge Zone770.ready Zone771.ready)) (EdenBatch.merge (EdenBatch.merge Zone772.ready Zone773.ready) (EdenBatch.merge Zone774.ready Zone775.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone776.ready Zone777.ready) (EdenBatch.merge Zone778.ready Zone779.ready)) (EdenBatch.merge (EdenBatch.merge Zone780.ready Zone781.ready) (EdenBatch.merge Zone782.ready Zone783.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone784.ready Zone785.ready) (EdenBatch.merge Zone786.ready Zone787.ready)) (EdenBatch.merge (EdenBatch.merge Zone788.ready Zone789.ready) (EdenBatch.merge Zone790.ready Zone791.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone792.ready Zone793.ready) (EdenBatch.merge Zone794.ready Zone795.ready)) (EdenBatch.merge (EdenBatch.merge Zone796.ready Zone797.ready) (EdenBatch.merge Zone798.ready Zone799.ready)))))
end EdenBatch
#print axioms EdenBatch.Group24
