import InverseRows7
import LogSplit7

/-! Witnesses for the spatial table. The comparison on the right is strict. -/
open V7Anytime V7Front
set_option autoImplicit false
set_option maxHeartbeats 16000000
set_option maxRecDepth 40000
set_option exponentiation.threshold 20000000
namespace FrontCalculations
theorem reached0 : Bounds 1490 (397) (1000) := by
  apply checked (k:=14) (j:=39) (p:=6168905397193/250000000000)
    (t:=3063653644133/1000000000000) (r:=347827874539/1000000000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms reached0
theorem excluded0 : Bounds 3268 (100001/100) (1907) := by
  apply checked (k:=15) (j:=41) (p:=36543992344881/1000000000000)
    (t:=797314832219/250000000000) (r:=7574521437/31250000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms excluded0
theorem position0 : Certified (1000) 1490 3267 := by
  apply two_lines reached0 excluded0 <;> norm_num
#print axioms position0
theorem reached1 : Bounds 20912 (7542) (10000) := by
  apply checked (k:=18) (j:=47) (p:=9244272786077/100000000000)
    (t:=693614521083/200000000000) (r:=12812882691/125000000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms reached1
theorem excluded1 : Bounds 27363 (1000001/100) (12853) := by
  apply checked (k:=18) (j:=48) (p:=21148852983369/200000000000)
    (t:=1753310338651/500000000000) (r:=45212256219/500000000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms excluded1
theorem position1 : Certified (10000) 20912 27362 := by
  apply two_lines reached1 excluded1 <;> norm_num
#print axioms position1
theorem reached2 : Bounds 232294 (90215) (100000) := by
  apply checked (k:=21) (j:=54) (p:=308101607005027/1000000000000)
    (t:=379936845243/100000000000) (r:=3317658589/100000000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms reached2
theorem excluded2 : Bounds 257076 (10000001/100) (110403) := by
  apply checked (k:=21) (j:=54) (p:=162059964180997/500000000000)
    (t:=381268521999/100000000000) (r:=31630201963/1000000000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms excluded2
theorem position2 : Certified (100000) 232294 257075 := by
  apply two_lines reached2 excluded2 <;> norm_num
#print axioms position2
theorem reached3 : Bounds 2404860 (955393) (1000000) := by
  apply checked (k:=25) (j:=61) (p:=198266738458941/200000000000)
    (t:=102385535077/25000000000) (r:=549627899/50000000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms reached3
theorem excluded3 : Bounds 2516545 (100000001/100) (1046057) := by
  apply checked (k:=25) (j:=61) (p:=507045954496239/500000000000)
    (t:=4100958103959/1000000000000) (r:=5379191959/500000000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms excluded3
theorem position3 : Certified (1000000) 2404860 2516544 := by
  apply two_lines reached3 excluded3 <;> norm_num
#print axioms position3
theorem reached4 : Bounds 24329038 (9737045) (10000000) := by
  apply checked (k:=28) (j:=67) (p:=3153097757692601/1000000000000)
    (t:=1092206009761/250000000000) (r:=3655831379/1000000000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms reached4
theorem excluded4 : Bounds 24984902 (1000000001/100) (10268830) := by
  apply checked (k:=28) (j:=67) (p:=3195315841215861/1000000000000)
    (t:=2185933681943/500000000000) (r:=1804866101/500000000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms excluded4
theorem position4 : Certified (10000000) 24329038 24984901 := by
  apply two_lines reached4 excluded4 <;> norm_num
#print axioms position4
theorem reached5 : Bounds 244236126 (97988581) (100000000) := by
  apply checked (k:=31) (j:=74) (p:=2497582986642541/250000000000)
    (t:=4625266218727/1000000000000) (r:=303355441/250000000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms reached5
theorem excluded5 : Bounds 249246646 (10000000001/100) (102049598) := by
  apply checked (k:=31) (j:=74) (p:=1261535980989799/125000000000)
    (t:=4627460973309/1000000000000) (r:=1201669787/1000000000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms excluded5
theorem position5 : Certified (100000000) 244236126 249246645 := by
  apply two_lines reached5 excluded5 <;> norm_num
#print axioms position5
end FrontCalculations
