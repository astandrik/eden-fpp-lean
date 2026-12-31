import ArticleV7

/-! Exact comparisons for the numerical statements in Table 1.
The earlier endpoints are numbers in this calculation. Their source
programs are not used by these proofs. -/
noncomputable section
namespace V7Gains
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 30000

theorem later_lower :
    (40169171120966:ℝ) / 10^14 - 8033819340853 / 20000000000000 =
      74416701 / 10^14 := by norm_num

theorem better_than_1423 :
    (8033819340853:ℝ) / 20000000000000 < EdenAxis.mu :=
  lt_of_lt_of_le (by norm_num : (8033819340853:ℝ) / 20000000000000 <
    40169171120966 / 10^14) EdenArticle7.lower

theorem earlier_lower :
    (40169171120966:ℝ) / 10^14 - 40169095996119 / 10^14 = 75124847 / 10^14 := by
  norm_num

theorem upper_margin :
    (651:ℝ) / 10^10 <
      10^17 / 244709030338783178 - 10^17 / 244709069338783178 ∧
    (10:ℝ)^17 / 244709030338783178 - 10^17 / 244709069338783178 <
      652 / 10^10 := by norm_num

theorem width :
    let old : ℝ := 10^17 / 244506386786418781 - 401430268786 / 10^12
    let now : ℝ := 10^17 / 244709069338783178 - 40169171120966 / 10^14
    0 < now ∧ now < old ∧
      7942/10^5 < 1-now/old ∧ 1-now/old < 7943/10^5 := by norm_num

end V7Gains
#check V7Gains.better_than_1423
#print axioms V7Gains.later_lower
#print axioms V7Gains.better_than_1423
#print axioms V7Gains.earlier_lower
#print axioms V7Gains.upper_margin
#print axioms V7Gains.width
