import Radius7

/-! A consequence of the seven-contact certificate. The hypotheses describe
only that finite relaxation. Its connection to the full contact family uses
the separately checked physical rows. -/
namespace Box7
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 4000

def revised : Change :=
  ⟨-678543270769, -597025719377, -1031102891772, -948065034860,
    335266368900, -668669728912, 84769556253, 27192241245,
    1033631834952, 1033631834952, 1033631834952, 1033631834952⟩

theorem actual :
    Valid seven revised ∧ gain revised = 53393120000 ∧
    244709030338783178 + gain revised = 244709083731903178 ∧
    (10 : Int)^24 < 4086485 * (244709030338783178 + gain revised) :=
  ⟨admit_ok _ (by decide +kernel),by decide +kernel,by decide +kernel,by decide +kernel⟩

theorem size (R : Int) : within R revised ↔ 1033631834952 ≤ R := by
  constructor
  · intro h
    simp only [within,revised] at h
    omega
  · intro h
    have u : within 1033631834952 revised := by unfold within; decide +kernel
    exact u.mono h

theorem necessary_scale (R : Int) (x : Change)
    (valid : Valid seven x) (box : within R x)
    (goal : (10 : Int)^24 < 4086485 * (244709030338783178 + gain x)) :
    100000 * 1033631834952 < 102536 * R := by
  have e := (radius R).mp ⟨x,valid,box,goal⟩
  omega

theorem sharp_percentage :
    (102535 : Int)*1008067821833 < 100000*1033631834952 ∧
    (100000 : Int)*1033631834952 < 102536*1008067821833 := by
  decide +kernel
#check actual
#check size
#check necessary_scale
#print axioms actual
#print axioms size
#print axioms necessary_scale
#print axioms sharp_percentage
end Box7
