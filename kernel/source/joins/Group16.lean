import BatchAPI
import Zone0512
import Zone0513
import Zone0514
import Zone0515
import Zone0516
import Zone0517
import Zone0518
import Zone0519
import Zone0520
import Zone0521
import Zone0522
import Zone0523
import Zone0524
import Zone0525
import Zone0526
import Zone0527
import Zone0528
import Zone0529
import Zone0530
import Zone0531
import Zone0532
import Zone0533
import Zone0534
import Zone0535
import Zone0536
import Zone0537
import Zone0538
import Zone0539
import Zone0540
import Zone0541
import Zone0542
import Zone0543

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group16 : Covered 4096 4352 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone512.ready Zone513.ready) (EdenBatch.merge Zone514.ready Zone515.ready)) (EdenBatch.merge (EdenBatch.merge Zone516.ready Zone517.ready) (EdenBatch.merge Zone518.ready Zone519.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone520.ready Zone521.ready) (EdenBatch.merge Zone522.ready Zone523.ready)) (EdenBatch.merge (EdenBatch.merge Zone524.ready Zone525.ready) (EdenBatch.merge Zone526.ready Zone527.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone528.ready Zone529.ready) (EdenBatch.merge Zone530.ready Zone531.ready)) (EdenBatch.merge (EdenBatch.merge Zone532.ready Zone533.ready) (EdenBatch.merge Zone534.ready Zone535.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone536.ready Zone537.ready) (EdenBatch.merge Zone538.ready Zone539.ready)) (EdenBatch.merge (EdenBatch.merge Zone540.ready Zone541.ready) (EdenBatch.merge Zone542.ready Zone543.ready)))))
end EdenBatch
#print axioms EdenBatch.Group16
