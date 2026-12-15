import TiltDB
import TiltImport
import Zone0492
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0984

private noncomputable def pk3936 : Packet EdenMoment.prices 3936 Bundle0492.v0 :=
  witness% EdenMoment.prices 3936 Zone492.valid0 Bundle0492.v0
private theorem check3936 : test 3936 Bundle0492.v0 (EdenMoment.prices 3936) pk3936.result = true := by decide +kernel
theorem ok3936 : Done EdenMoment.prices 3936 := ⟨Bundle0492.v0,pk3936,check3936⟩

private noncomputable def pk3937 : Packet EdenMoment.prices 3937 Bundle0492.v1 :=
  witness% EdenMoment.prices 3937 Zone492.valid1 Bundle0492.v1
private theorem check3937 : test 3937 Bundle0492.v1 (EdenMoment.prices 3937) pk3937.result = true := by decide +kernel
theorem ok3937 : Done EdenMoment.prices 3937 := ⟨Bundle0492.v1,pk3937,check3937⟩

private noncomputable def pk3938 : Packet EdenMoment.prices 3938 Bundle0492.v2 :=
  witness% EdenMoment.prices 3938 Zone492.valid2 Bundle0492.v2
private theorem check3938 : test 3938 Bundle0492.v2 (EdenMoment.prices 3938) pk3938.result = true := by decide +kernel
theorem ok3938 : Done EdenMoment.prices 3938 := ⟨Bundle0492.v2,pk3938,check3938⟩

private noncomputable def pk3939 : Packet EdenMoment.prices 3939 Bundle0492.v3 :=
  witness% EdenMoment.prices 3939 Zone492.valid3 Bundle0492.v3
private theorem check3939 : test 3939 Bundle0492.v3 (EdenMoment.prices 3939) pk3939.result = true := by decide +kernel
theorem ok3939 : Done EdenMoment.prices 3939 := ⟨Bundle0492.v3,pk3939,check3939⟩
theorem ready : Complete prices 3936 3940 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3936) (EdenMoment.single ok3937)) (EdenMoment.merge (EdenMoment.single ok3938) (EdenMoment.single ok3939)))
end TiltSeg0984
#print axioms TiltSeg0984.ready
