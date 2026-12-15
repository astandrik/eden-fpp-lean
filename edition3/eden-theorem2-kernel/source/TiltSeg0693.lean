import TiltDB
import TiltImport
import Zone0346
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0693

private noncomputable def pk2772 : Packet EdenMoment.prices 2772 Bundle0346.v4 :=
  witness% EdenMoment.prices 2772 Zone346.valid4 Bundle0346.v4
private theorem check2772 : test 2772 Bundle0346.v4 (EdenMoment.prices 2772) pk2772.result = true := by decide +kernel
theorem ok2772 : Done EdenMoment.prices 2772 := ⟨Bundle0346.v4,pk2772,check2772⟩

private noncomputable def pk2773 : Packet EdenMoment.prices 2773 Bundle0346.v5 :=
  witness% EdenMoment.prices 2773 Zone346.valid5 Bundle0346.v5
private theorem check2773 : test 2773 Bundle0346.v5 (EdenMoment.prices 2773) pk2773.result = true := by decide +kernel
theorem ok2773 : Done EdenMoment.prices 2773 := ⟨Bundle0346.v5,pk2773,check2773⟩

private noncomputable def pk2774 : Packet EdenMoment.prices 2774 Bundle0346.v6 :=
  witness% EdenMoment.prices 2774 Zone346.valid6 Bundle0346.v6
private theorem check2774 : test 2774 Bundle0346.v6 (EdenMoment.prices 2774) pk2774.result = true := by decide +kernel
theorem ok2774 : Done EdenMoment.prices 2774 := ⟨Bundle0346.v6,pk2774,check2774⟩

private noncomputable def pk2775 : Packet EdenMoment.prices 2775 Bundle0346.v7 :=
  witness% EdenMoment.prices 2775 Zone346.valid7 Bundle0346.v7
private theorem check2775 : test 2775 Bundle0346.v7 (EdenMoment.prices 2775) pk2775.result = true := by decide +kernel
theorem ok2775 : Done EdenMoment.prices 2775 := ⟨Bundle0346.v7,pk2775,check2775⟩
theorem ready : Complete prices 2772 2776 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2772) (EdenMoment.single ok2773)) (EdenMoment.merge (EdenMoment.single ok2774) (EdenMoment.single ok2775)))
end TiltSeg0693
#print axioms TiltSeg0693.ready
