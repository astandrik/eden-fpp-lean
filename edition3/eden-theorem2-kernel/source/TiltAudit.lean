import TiltFinal
open EdenMoment
set_option maxHeartbeats 8000000
set_option maxRecDepth 8192
example : Complete prices 0 6567 := all_checked
example : ∀ i, Row (14/1000) (31441037/31250000) sites U i := rows
example : ∀ i, 1 + (14/1000)*(430000000/1000000000) ≤ U i ∧
    U i ≤ 1 + (14/1000)*(1390000000/1000000000) := rangeU
example : ∀ i, ∃ b ∈ sites i, b.1 = 0 := leader
example : ∀ b ∈ sites seed, b.2 = 0 := flat
example : EdenCap.price (EdenWorld.word 13448350) 0 = 1367870430 := seedMean
example : EdenCap.price (EdenWorld.word 13448350) 0 ≤ 1500000000 := seedMeanLe
#check EdenMoment.all_checked
#check EdenMoment.rows
#check EdenMoment.rangeU
#check EdenMoment.leader
#check EdenMoment.flat
#check EdenMoment.seedMean
#check EdenMoment.seedMeanLe
#print axioms EdenMoment.all_checked
#print axioms EdenMoment.rows
#print axioms EdenMoment.rangeU
#print axioms EdenMoment.leader
#print axioms EdenMoment.flat
#print axioms EdenMoment.seedMean
#print axioms EdenMoment.seedMeanLe
