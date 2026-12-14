import BatchAPI
import Zone0640
import Zone0641
import Zone0642
import Zone0643
import Zone0644
import Zone0645
import Zone0646
import Zone0647
import Zone0648
import Zone0649
import Zone0650
import Zone0651
import Zone0652
import Zone0653
import Zone0654
import Zone0655
import Zone0656
import Zone0657
import Zone0658
import Zone0659
import Zone0660
import Zone0661
import Zone0662
import Zone0663
import Zone0664
import Zone0665
import Zone0666
import Zone0667
import Zone0668
import Zone0669
import Zone0670
import Zone0671

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group20 : Covered 5120 5376 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone640.ready Zone641.ready) (EdenBatch.merge Zone642.ready Zone643.ready)) (EdenBatch.merge (EdenBatch.merge Zone644.ready Zone645.ready) (EdenBatch.merge Zone646.ready Zone647.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone648.ready Zone649.ready) (EdenBatch.merge Zone650.ready Zone651.ready)) (EdenBatch.merge (EdenBatch.merge Zone652.ready Zone653.ready) (EdenBatch.merge Zone654.ready Zone655.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone656.ready Zone657.ready) (EdenBatch.merge Zone658.ready Zone659.ready)) (EdenBatch.merge (EdenBatch.merge Zone660.ready Zone661.ready) (EdenBatch.merge Zone662.ready Zone663.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone664.ready Zone665.ready) (EdenBatch.merge Zone666.ready Zone667.ready)) (EdenBatch.merge (EdenBatch.merge Zone668.ready Zone669.ready) (EdenBatch.merge Zone670.ready Zone671.ready)))))
end EdenBatch
#print axioms EdenBatch.Group20
