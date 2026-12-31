import LogSplit7

/-! Short and odd distance controls for the rational tests. -/
namespace V7Anytime
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 40000
set_option exponentiation.threshold 20000000

theorem plain_at_fifty :
    ¬Check 50 9 29 (4520224131731/1000000000000) (2447746856001/1000000000000)
      (1610332684123/1000000000000) 1 113 := by
  norm_num [Check, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]

theorem split_at_fifty : Bounds 50 1 113 := by
  apply splitCheck (i:=4) (k:=9) (j:=29) (p:=4520224131731/1000000000000)
    (t:=2447746856001/1000000000000) (r:=1610332684123/1000000000000)
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]

theorem odd_control :
    ¬Check 1001 13 38 (20225161866983/1000000000000) (93688502351/31250000000)
      (208657890057/500000000000) 242 733 := by
  norm_num [Check, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]

theorem odd_at_one_more : Bounds 1001 242 735 := by
  apply checked (k:=13) (j:=38) (p:=20225161866983/1000000000000)
    (t:=93688502351/31250000000) (r:=208657890057/500000000000)
  norm_num [Check, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]

end V7Anytime
#print axioms V7Anytime.plain_at_fifty
#print axioms V7Anytime.split_at_fifty
#print axioms V7Anytime.odd_control
#print axioms V7Anytime.odd_at_one_more
