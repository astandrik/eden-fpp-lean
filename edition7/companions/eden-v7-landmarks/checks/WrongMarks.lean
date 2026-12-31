import StatementMarks
open MarkStatement Scheduled7 MeasureTheory IndependentAxis
set_option maxRecDepth 30000
set_option maxHeartbeats 9000000
set_option maxErrors 40

example : ∀ s : Finset ℕ, (∀ n ∈ s, 0<n) → s.card ≤ 42 →
    conclusion s (Real.log 2 / 20) 1 := standalone

example : ∀ s : Finset ℕ, s.card ≤ 41 → conclusion s (Real.log 2 / 20) 1 := standalone

example : ∀ m u : ℝ, 0 < m → m ≤ EdenAxis.mu → EdenAxis.mu ≤ u →
    ∀ s : Finset ℕ, (∀ n ∈ s, 0<n) → s.card ≤ 41 → conclusion s m u := @general

example : ∀ m u : ℝ, 0 < m → m ≤ EdenAxis.mu → EdenAxis.mu ≤ u →
    ∀ s : Finset ℕ, (∀ n ∈ s, 0<n) → s.card ≤ 41 → conclusion s u m := @general

example : ∀ x : ℝ, 0<x → x ≤ EdenAxis.mu →
    1/2^27 ≥ EdenDistance.lower x (1/10^6) 1 := @first_threshold

example : validRow 1000000 396580 417489 := test3
example : validRow 1000000 396579 417488 := test3
example : validRow 100000000 40114550 40959675 := test5
example : Scheduled7.schedule.card = 17 := frequency

example (lo : V7Anytime.lowerRate ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ V7Anytime.upperRate) :
    ∀ s : Finset ℕ, (∀ n ∈ s, 0<n) → s.card ≤ 24 → extraEvent s := twenty_three lo hi

example : 1-1/10^5 ≤ law.real {w | MarkStatement.table w} := at_rates

example (lo : 40169171120966/10^14 ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ 10^17/244709069338783178) :
    1-1/10^6 ≤ law.real {w | MarkStatement.table w} := at_rates lo hi
