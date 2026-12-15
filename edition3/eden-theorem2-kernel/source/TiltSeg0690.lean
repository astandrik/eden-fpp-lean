import TiltDB
import TiltImport
import Zone0345
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0690

private noncomputable def pk2760 : Packet EdenMoment.prices 2760 Bundle0345.v0 :=
  witness% EdenMoment.prices 2760 Zone345.valid0 Bundle0345.v0
private theorem check2760 : test 2760 Bundle0345.v0 (EdenMoment.prices 2760) pk2760.result = true := by decide +kernel
theorem ok2760 : Done EdenMoment.prices 2760 := ⟨Bundle0345.v0,pk2760,check2760⟩

private noncomputable def pk2761 : Packet EdenMoment.prices 2761 Bundle0345.v1 :=
  witness% EdenMoment.prices 2761 Zone345.valid1 Bundle0345.v1
private theorem check2761 : test 2761 Bundle0345.v1 (EdenMoment.prices 2761) pk2761.result = true := by decide +kernel
theorem ok2761 : Done EdenMoment.prices 2761 := ⟨Bundle0345.v1,pk2761,check2761⟩

private noncomputable def pk2762 : Packet EdenMoment.prices 2762 Bundle0345.v2 :=
  witness% EdenMoment.prices 2762 Zone345.valid2 Bundle0345.v2
private theorem check2762 : test 2762 Bundle0345.v2 (EdenMoment.prices 2762) pk2762.result = true := by decide +kernel
theorem ok2762 : Done EdenMoment.prices 2762 := ⟨Bundle0345.v2,pk2762,check2762⟩

private noncomputable def pk2763 : Packet EdenMoment.prices 2763 Bundle0345.v3 :=
  witness% EdenMoment.prices 2763 Zone345.valid3 Bundle0345.v3
private theorem check2763 : test 2763 Bundle0345.v3 (EdenMoment.prices 2763) pk2763.result = true := by decide +kernel
theorem ok2763 : Done EdenMoment.prices 2763 := ⟨Bundle0345.v3,pk2763,check2763⟩
theorem ready : Complete prices 2760 2764 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2760) (EdenMoment.single ok2761)) (EdenMoment.merge (EdenMoment.single ok2762) (EdenMoment.single ok2763)))
end TiltSeg0690
#print axioms TiltSeg0690.ready
