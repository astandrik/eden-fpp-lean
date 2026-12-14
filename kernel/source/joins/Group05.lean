import BatchAPI
import Zone0160
import Zone0161
import Zone0162
import Zone0163
import Zone0164
import Zone0165
import Zone0166
import Zone0167
import Zone0168
import Zone0169
import Zone0170
import Zone0171
import Zone0172
import Zone0173
import Zone0174
import Zone0175
import Zone0176
import Zone0177
import Zone0178
import Zone0179
import Zone0180
import Zone0181
import Zone0182
import Zone0183
import Zone0184
import Zone0185
import Zone0186
import Zone0187
import Zone0188
import Zone0189
import Zone0190
import Zone0191

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group05 : Covered 1280 1536 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone160.ready Zone161.ready) (EdenBatch.merge Zone162.ready Zone163.ready)) (EdenBatch.merge (EdenBatch.merge Zone164.ready Zone165.ready) (EdenBatch.merge Zone166.ready Zone167.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone168.ready Zone169.ready) (EdenBatch.merge Zone170.ready Zone171.ready)) (EdenBatch.merge (EdenBatch.merge Zone172.ready Zone173.ready) (EdenBatch.merge Zone174.ready Zone175.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone176.ready Zone177.ready) (EdenBatch.merge Zone178.ready Zone179.ready)) (EdenBatch.merge (EdenBatch.merge Zone180.ready Zone181.ready) (EdenBatch.merge Zone182.ready Zone183.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone184.ready Zone185.ready) (EdenBatch.merge Zone186.ready Zone187.ready)) (EdenBatch.merge (EdenBatch.merge Zone188.ready Zone189.ready) (EdenBatch.merge Zone190.ready Zone191.ready)))))
end EdenBatch
#print axioms EdenBatch.Group05
