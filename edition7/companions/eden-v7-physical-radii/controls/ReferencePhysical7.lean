import FiveOptima7
open Box7 Signed1329
set_option maxRecDepth 60000
set_option maxHeartbeats 8000000
#check @Port7.necessary_radii
#check (∀ (x : Change) (r : ℤ), Port7.Tests x → within r x → (10^24 < 4086485 * Port7.speedNumber x → 1008067821833 ≤ r) ∧ (244709083731903177 ≤ Port7.speedNumber x → 1010792161688 ≤ r ∧ 100000 * 1033631834952 < 102260 * r))
#check @Port7.necessary_radii
#check (∀ (x : Change) (r : ℤ), Port7.Tests x → within r x → (10^24 < 4086485 * Port7.speedNumber x → 1008067821833 ≤ r) ∧ (244709083731903178 ≤ Port7.speedNumber x → 1010792161689 ≤ r ∧ 100000 * 1033631834952 < 102260 * r))
#check @Port7.necessary_radii
#check (∀ (x : Change) (r : ℤ), Port7.Tests x → within r x → (10^24 < 4086485 * Port7.speedNumber x → 1008067821833 ≤ r) ∧ (244709083731903178 ≤ Port7.speedNumber x → 1010792161687 ≤ r ∧ 100000 * 1033631834952 < 102260 * r))
#check @Port7.necessary_radii
#check (∀ (x : Change) (r : ℤ), Port7.Tests x → within r x → (10^24 < 4086485 * Port7.speedNumber x → 1008067821833 ≤ r) ∧ (244709083731903178 ≤ Port7.speedNumber x → 1010792161688 ≤ r ∧ 100000 * 1033631834953 < 102260 * r))
#check @Port7.necessary_radii
#check (∀ (x : Change) (r : ℤ), Port7.Tests x → within r x → (10^24 < 4086485 * Port7.speedNumber x → 1008067821833 ≤ r) ∧ (244709083731903178 ≤ Port7.speedNumber x → 1010792161688 ≤ r ∧ 100000 * 1033631834952 < 102259 * r))
#check @Port7.necessary_radii
#check (∀ (x : Change) (r : ℤ), Port7.Tests x → within r x → (10^24 < 4086485 * Port7.speedNumber x → 1008067821832 ≤ r) ∧ (244709083731903178 ≤ Port7.speedNumber x → 1010792161688 ≤ r ∧ 100000 * 1033631834952 < 102260 * r))
#check @Port7.necessary_radii
#check (∀ (x : Change) (r : ℤ), Port7.Tests x → within r x → (10^24 ≤ 4086485 * Port7.speedNumber x → 1008067821833 ≤ r) ∧ (244709083731903178 ≤ Port7.speedNumber x → 1010792161688 ≤ r ∧ 100000 * 1033631834952 < 102260 * r))
#check @Port7.necessary_radii
#check (∀ (x : Change) (r : ℤ), True → within r x → (10^24 < 4086485 * Port7.speedNumber x → 1008067821833 ≤ r) ∧ (244709083731903178 ≤ Port7.speedNumber x → 1010792161688 ≤ r ∧ 100000 * 1033631834952 < 102260 * r))
#check @GateProof7.pass3
#check (allowed 6 9 8 34553 41384)
#check @GateProof7.fail3
#check (¬ allowed 6 9 8 34553 41988)
#check @Port7.speed_revised
#check (Port7.speedNumber revised = 244709069338783178)
#check @Port7.Budget.at_search
#check (∀ x : Change, Port7.Tests x → within 1035000000000 x → Port7.speedNumber x ≤ 244709083806195424)
#check @Port7.Budget.at_search
#check (∀ x : Change, Port7.Tests x → within 1035000000000 x → Port7.speedNumber x ≤ 244709083806195426)
#check @Port7.Budget.at_search
#check (∀ x : Change, Port7.Tests x → within 1033631834952 x → Port7.speedNumber x ≤ 244709083806195425)
#check @Port7.Budget.at_actual
#check (∀ x : Change, Port7.Tests x → within 1035000000000 x → Port7.speedNumber x ≤ 244709083801996617)
#check @Port7.Tight.speed
#check (∀ x : Change, Port7.Tests x → Port7.speedNumber x ≤ 244709110505787989)
#check @Port7.Tight.speed
#check (∀ x : Change, Port7.Tests x → Port7.speedNumber x ≤ 244709110505787991)
#check @Port7.Tight.speed
#check (∀ x : Change, Port7.Tests x → Port7.speedNumber x ≤ 244709111940142569)
#check @Port7.Tight.speed
#check (∀ x : Change, Port7.speedNumber x ≤ 244709110505787990)
#check @Port7.Tight.active_bound
#check (∀ x : Change, Valid Port7.Cap.freeRows x → gain x ≤ 80167004812)
#check @Port7.Cap.bound_search
#check (∀ x : Change, Port7.Tests x → within 1035000000000 x → Port7.speedNumber x ≤ 244709083802576890)
#check @Port7.Cap.bound_search
#check (∀ x : Change, Port7.Tests x → within 1033631834952 x → Port7.speedNumber x ≤ 244709083802576891)
#check @Port7.Tight.floor
#check (∀ x : Change, Port7.Tests x → 0 < Port7.speedNumber x → (40864845527537 : ℝ)/10^14 < (10:ℝ)^17 / (Port7.speedNumber x : ℝ))
#check @Port7.Tight.floor
#check (∀ x : Change, Port7.Tests x → (40864845527536 : ℝ)/10^14 < (10:ℝ)^17 / (Port7.speedNumber x : ℝ))
#check @Port7.Finite.needed
#check (∀ x : Change, Port7.Tests x → Valid Port7.Finite.pool x)
#check @Port7.Finite.high_ok
#check (Valid Port7.Finite.core Port7.Finite.high ∧ gain Port7.Finite.high = 80167004812)
#check @Port7.Boundary.right_truncated
#check (Port7.windowTest 0 64650 = true ∧ 0 < atomMass 64650 15 ∧ Signed1329.slot 64650 15 = nx 0)
#check @Port7.Tight.separation
#check (∀ x : Change, gain x = 80167004812 → ¬Port7.Tests x)
