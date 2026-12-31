import ExtraStatement7
open Box7 Signed1329
set_option maxRecDepth 60000
set_option maxHeartbeats 12000000
#check @ContactAudit7.unavoidable
#check (∀ x : Change, ContactAudit7.assumptions x → ContactAudit7.speed x ≤ 244709102146826103)
#check @Port7.Extend.speed
#check (∀ x : Change, Port7.Tests x → Port7.speedNumber x ≤ 244709102146826102)
#check @Port7.Extend.speed
#check (∀ x : Change, Port7.Tests x → Port7.speedNumber x ≤ 244709102146826104)
#check @Port7.Extend.speed
#check (∀ x : Change, Port7.speedNumber x ≤ 244709102146826103)
#check @Port7.Extend.physical
#check (∀ x : Change, Port7.Tests x → gain x < 71808042925)
#check @Port7.Extend.physical
#check (∀ x : Change, Valid Port7.Finite.pool x → gain x ≤ 71808042925)
#check @Port7.Extend.mandatory
#check (∀ x : Change, Valid (Port7.Extend.addTest Port7.Finite.pool) x → 71854272726 ≤ gain x → evaluate Port7.Finite.line14 x < -(2809461700*Port7.Extend.H))
#check @Port7.Extend.mandatory
#check (∀ x : Change, Valid (Port7.Extend.addTest Port7.Finite.core) x → 71854272726 ≤ gain x → evaluate Port7.Finite.line20 x < -(2809461700*Port7.Extend.H))
#check @Port7.Extend.mandatory
#check (∀ x : Change, Valid (Port7.Extend.addTest Port7.Finite.core) x → 71854272726 ≤ gain x → evaluate Port7.Finite.line14 x < -(2809461701*Port7.Extend.H))
#check @Port7.Extend.small_ok
#check (Valid (Port7.Extend.addTest Port7.Finite.pool) Port7.Extend.smallWinner ∧ gain Port7.Extend.smallWinner = 71854272726)
#check @Port7.Extend.large_ok
#check (Valid (Port7.Extend.addTest Port7.Finite.pool) Port7.Extend.largeWinner ∧ gain Port7.Extend.largeWinner = 71854272726)
#check @Port7.Extend.low_cardinality
#check (∀ x : Change, Valid (Port7.Extend.addTest Port7.Finite.core) x → gain x ≤ 71808042925)
#check @Port7.Extend.full_list
#check (∀ x : Change, Valid (Port7.Extend.addTest Port7.Finite.pool) x → gain x ≤ 71854272726)
#check @ExtraGates7.pass17
#check (allowed 1 8 8 39548 35953)
#check @ExtraGates7.pass18
#check (allowed 0 8 8 37807 38037)
#check @ExtraGates7.pass19
#check (allowed 1 1 2 39378 36189)
#check @Port7.Extend.threshold
#check (∀ x : Change, Port7.Tests x → 0 < Port7.speedNumber x → (40864846923430 : ℝ) /10^14 < (10:ℝ)^17 / (Port7.speedNumber x : ℝ) ∧ (10:ℝ)^17/244709083731903178 - (10:ℝ)^17 / (Port7.speedNumber x : ℝ) < 30752/10^12)
