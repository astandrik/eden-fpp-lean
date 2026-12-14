import BatchAPI
import Zone0032
import Zone0033
import Zone0034
import Zone0035
import Zone0036
import Zone0037
import Zone0038
import Zone0039
import Zone0040
import Zone0041
import Zone0042
import Zone0043
import Zone0044
import Zone0045
import Zone0046
import Zone0047
import Zone0048
import Zone0049
import Zone0050
import Zone0051
import Zone0052
import Zone0053
import Zone0054
import Zone0055
import Zone0056
import Zone0057
import Zone0058
import Zone0059
import Zone0060
import Zone0061
import Zone0062
import Zone0063

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Group01 : Covered 256 512 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone32.ready Zone33.ready) (EdenBatch.merge Zone34.ready Zone35.ready)) (EdenBatch.merge (EdenBatch.merge Zone36.ready Zone37.ready) (EdenBatch.merge Zone38.ready Zone39.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone40.ready Zone41.ready) (EdenBatch.merge Zone42.ready Zone43.ready)) (EdenBatch.merge (EdenBatch.merge Zone44.ready Zone45.ready) (EdenBatch.merge Zone46.ready Zone47.ready)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone48.ready Zone49.ready) (EdenBatch.merge Zone50.ready Zone51.ready)) (EdenBatch.merge (EdenBatch.merge Zone52.ready Zone53.ready) (EdenBatch.merge Zone54.ready Zone55.ready))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge Zone56.ready Zone57.ready) (EdenBatch.merge Zone58.ready Zone59.ready)) (EdenBatch.merge (EdenBatch.merge Zone60.ready Zone61.ready) (EdenBatch.merge Zone62.ready Zone63.ready)))))
end EdenBatch
#print axioms EdenBatch.Group01
