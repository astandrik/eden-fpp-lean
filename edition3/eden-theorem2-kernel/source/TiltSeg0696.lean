import TiltDB
import TiltImport
import Zone0348
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0696

private noncomputable def pk2784 : Packet EdenMoment.prices 2784 Bundle0348.v0 :=
  witness% EdenMoment.prices 2784 Zone348.valid0 Bundle0348.v0
private theorem check2784 : test 2784 Bundle0348.v0 (EdenMoment.prices 2784) pk2784.result = true := by decide +kernel
theorem ok2784 : Done EdenMoment.prices 2784 := ⟨Bundle0348.v0,pk2784,check2784⟩

private noncomputable def pk2785 : Packet EdenMoment.prices 2785 Bundle0348.v1 :=
  witness% EdenMoment.prices 2785 Zone348.valid1 Bundle0348.v1
private theorem check2785 : test 2785 Bundle0348.v1 (EdenMoment.prices 2785) pk2785.result = true := by decide +kernel
theorem ok2785 : Done EdenMoment.prices 2785 := ⟨Bundle0348.v1,pk2785,check2785⟩

private noncomputable def pk2786 : Packet EdenMoment.prices 2786 Bundle0348.v2 :=
  witness% EdenMoment.prices 2786 Zone348.valid2 Bundle0348.v2
private theorem check2786 : test 2786 Bundle0348.v2 (EdenMoment.prices 2786) pk2786.result = true := by decide +kernel
theorem ok2786 : Done EdenMoment.prices 2786 := ⟨Bundle0348.v2,pk2786,check2786⟩

private noncomputable def pk2787 : Packet EdenMoment.prices 2787 Bundle0348.v3 :=
  witness% EdenMoment.prices 2787 Zone348.valid3 Bundle0348.v3
private theorem check2787 : test 2787 Bundle0348.v3 (EdenMoment.prices 2787) pk2787.result = true := by decide +kernel
theorem ok2787 : Done EdenMoment.prices 2787 := ⟨Bundle0348.v3,pk2787,check2787⟩
theorem ready : Complete prices 2784 2788 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2784) (EdenMoment.single ok2785)) (EdenMoment.merge (EdenMoment.single ok2786) (EdenMoment.single ok2787)))
end TiltSeg0696
#print axioms TiltSeg0696.ready
