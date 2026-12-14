import BatchAPI
import Zone0224
import Zone0225
import Zone0226
import Zone0227
import Zone0228
import Zone0229
import Zone0230
import Zone0231
import Zone0232
import Zone0233
import Zone0234
import Zone0235
import Zone0236
import Zone0237
import Zone0238
import Zone0239
import Zone0240
import Zone0241
import Zone0242
import Zone0243
import Zone0244
import Zone0245
import Zone0246
import Zone0247
import Zone0248
import Zone0249
import Zone0250
import Zone0251
import Zone0252
import Zone0253
import Zone0254
import Zone0255

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group07 : Covered 1792 2048 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone224.ready Zone225.ready) (EdenBatch.merge Zone226.ready Zone227.ready)) (EdenBatch.merge (EdenBatch.merge Zone228.ready Zone229.ready) (EdenBatch.merge Zone230.ready Zone231.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone232.ready Zone233.ready) (EdenBatch.merge Zone234.ready Zone235.ready)) (EdenBatch.merge (EdenBatch.merge Zone236.ready Zone237.ready) (EdenBatch.merge Zone238.ready Zone239.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone240.ready Zone241.ready) (EdenBatch.merge Zone242.ready Zone243.ready)) (EdenBatch.merge (EdenBatch.merge Zone244.ready Zone245.ready) (EdenBatch.merge Zone246.ready Zone247.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone248.ready Zone249.ready) (EdenBatch.merge Zone250.ready Zone251.ready)) (EdenBatch.merge (EdenBatch.merge Zone252.ready Zone253.ready) (EdenBatch.merge Zone254.ready Zone255.ready)))))
end EdenBatch
#print axioms EdenBatch.Group07
