import BatchAPI
import Zone0384
import Zone0385
import Zone0386
import Zone0387
import Zone0388
import Zone0389
import Zone0390
import Zone0391
import Zone0392
import Zone0393
import Zone0394
import Zone0395
import Zone0396
import Zone0397
import Zone0398
import Zone0399
import Zone0400
import Zone0401
import Zone0402
import Zone0403
import Zone0404
import Zone0405
import Zone0406
import Zone0407
import Zone0408
import Zone0409
import Zone0410
import Zone0411
import Zone0412
import Zone0413
import Zone0414
import Zone0415

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group12 : Covered 3072 3328 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone384.ready Zone385.ready) (EdenBatch.merge Zone386.ready Zone387.ready)) (EdenBatch.merge (EdenBatch.merge Zone388.ready Zone389.ready) (EdenBatch.merge Zone390.ready Zone391.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone392.ready Zone393.ready) (EdenBatch.merge Zone394.ready Zone395.ready)) (EdenBatch.merge (EdenBatch.merge Zone396.ready Zone397.ready) (EdenBatch.merge Zone398.ready Zone399.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone400.ready Zone401.ready) (EdenBatch.merge Zone402.ready Zone403.ready)) (EdenBatch.merge (EdenBatch.merge Zone404.ready Zone405.ready) (EdenBatch.merge Zone406.ready Zone407.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone408.ready Zone409.ready) (EdenBatch.merge Zone410.ready Zone411.ready)) (EdenBatch.merge (EdenBatch.merge Zone412.ready Zone413.ready) (EdenBatch.merge Zone414.ready Zone415.ready)))))
end EdenBatch
#print axioms EdenBatch.Group12
