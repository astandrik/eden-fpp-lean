import BatchAPI
import Zone0000
import Zone0001
import Zone0002
import Zone0003
import Zone0004
import Zone0005
import Zone0006
import Zone0007
import Zone0008
import Zone0009
import Zone0010
import Zone0011
import Zone0012
import Zone0013
import Zone0014
import Zone0015
import Zone0016
import Zone0017
import Zone0018
import Zone0019
import Zone0020
import Zone0021
import Zone0022
import Zone0023
import Zone0024
import Zone0025
import Zone0026
import Zone0027
import Zone0028
import Zone0029
import Zone0030
import Zone0031

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group00 : Covered 0 256 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone0.ready Zone1.ready) (EdenBatch.merge Zone2.ready Zone3.ready)) (EdenBatch.merge (EdenBatch.merge Zone4.ready Zone5.ready) (EdenBatch.merge Zone6.ready Zone7.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone8.ready Zone9.ready) (EdenBatch.merge Zone10.ready Zone11.ready)) (EdenBatch.merge (EdenBatch.merge Zone12.ready Zone13.ready) (EdenBatch.merge Zone14.ready Zone15.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone16.ready Zone17.ready) (EdenBatch.merge Zone18.ready Zone19.ready)) (EdenBatch.merge (EdenBatch.merge Zone20.ready Zone21.ready) (EdenBatch.merge Zone22.ready Zone23.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone24.ready Zone25.ready) (EdenBatch.merge Zone26.ready Zone27.ready)) (EdenBatch.merge (EdenBatch.merge Zone28.ready Zone29.ready) (EdenBatch.merge Zone30.ready Zone31.ready)))))
end EdenBatch
#print axioms EdenBatch.Group00
