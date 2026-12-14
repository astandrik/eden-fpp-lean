import BatchAPI
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group09
import Group10
import Group11
import Group12
import Group13
import Group14
import Group15
import Group16
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import Group23
import Group24
import Group25

namespace EdenBatch
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem AllBlocks : Covered 0 6567 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge EdenBatch.Group00 (EdenBatch.merge EdenBatch.Group01 EdenBatch.Group02)) (EdenBatch.merge EdenBatch.Group03 (EdenBatch.merge EdenBatch.Group04 EdenBatch.Group05))) (EdenBatch.merge (EdenBatch.merge EdenBatch.Group06 (EdenBatch.merge EdenBatch.Group07 EdenBatch.Group08)) (EdenBatch.merge (EdenBatch.merge EdenBatch.Group09 EdenBatch.Group10) (EdenBatch.merge EdenBatch.Group11 EdenBatch.Group12)))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge EdenBatch.Group13 (EdenBatch.merge EdenBatch.Group14 EdenBatch.Group15)) (EdenBatch.merge EdenBatch.Group16 (EdenBatch.merge EdenBatch.Group17 EdenBatch.Group18))) (EdenBatch.merge (EdenBatch.merge EdenBatch.Group19 (EdenBatch.merge EdenBatch.Group20 EdenBatch.Group21)) (EdenBatch.merge (EdenBatch.merge EdenBatch.Group22 EdenBatch.Group23) (EdenBatch.merge EdenBatch.Group24 EdenBatch.Group25)))))
end EdenBatch
#print axioms EdenBatch.AllBlocks
