import TiltDB
import TiltImport
import Zone0348
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0697

private noncomputable def pk2788 : Packet EdenMoment.prices 2788 Bundle0348.v4 :=
  witness% EdenMoment.prices 2788 Zone348.valid4 Bundle0348.v4
private theorem check2788 : test 2788 Bundle0348.v4 (EdenMoment.prices 2788) pk2788.result = true := by decide +kernel
theorem ok2788 : Done EdenMoment.prices 2788 := ⟨Bundle0348.v4,pk2788,check2788⟩

private noncomputable def pk2789 : Packet EdenMoment.prices 2789 Bundle0348.v5 :=
  witness% EdenMoment.prices 2789 Zone348.valid5 Bundle0348.v5
private theorem check2789 : test 2789 Bundle0348.v5 (EdenMoment.prices 2789) pk2789.result = true := by decide +kernel
theorem ok2789 : Done EdenMoment.prices 2789 := ⟨Bundle0348.v5,pk2789,check2789⟩

private noncomputable def pk2790 : Packet EdenMoment.prices 2790 Bundle0348.v6 :=
  witness% EdenMoment.prices 2790 Zone348.valid6 Bundle0348.v6
private theorem check2790 : test 2790 Bundle0348.v6 (EdenMoment.prices 2790) pk2790.result = true := by decide +kernel
theorem ok2790 : Done EdenMoment.prices 2790 := ⟨Bundle0348.v6,pk2790,check2790⟩

private noncomputable def pk2791 : Packet EdenMoment.prices 2791 Bundle0348.v7 :=
  witness% EdenMoment.prices 2791 Zone348.valid7 Bundle0348.v7
private theorem check2791 : test 2791 Bundle0348.v7 (EdenMoment.prices 2791) pk2791.result = true := by decide +kernel
theorem ok2791 : Done EdenMoment.prices 2791 := ⟨Bundle0348.v7,pk2791,check2791⟩
theorem ready : Complete prices 2788 2792 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2788) (EdenMoment.single ok2789)) (EdenMoment.merge (EdenMoment.single ok2790) (EdenMoment.single ok2791)))
end TiltSeg0697
#print axioms TiltSeg0697.ready
