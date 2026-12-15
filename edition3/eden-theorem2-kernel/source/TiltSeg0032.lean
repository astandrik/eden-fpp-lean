import TiltDB
import TiltImport
import Zone0016
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0032

private noncomputable def pk128 : Packet EdenMoment.prices 128 Bundle0016.v0 :=
  witness% EdenMoment.prices 128 Zone16.valid0 Bundle0016.v0
private theorem check128 : test 128 Bundle0016.v0 (EdenMoment.prices 128) pk128.result = true := by decide +kernel
theorem ok128 : Done EdenMoment.prices 128 := ⟨Bundle0016.v0,pk128,check128⟩

private noncomputable def pk129 : Packet EdenMoment.prices 129 Bundle0016.v1 :=
  witness% EdenMoment.prices 129 Zone16.valid1 Bundle0016.v1
private theorem check129 : test 129 Bundle0016.v1 (EdenMoment.prices 129) pk129.result = true := by decide +kernel
theorem ok129 : Done EdenMoment.prices 129 := ⟨Bundle0016.v1,pk129,check129⟩

private noncomputable def pk130 : Packet EdenMoment.prices 130 Bundle0016.v2 :=
  witness% EdenMoment.prices 130 Zone16.valid2 Bundle0016.v2
private theorem check130 : test 130 Bundle0016.v2 (EdenMoment.prices 130) pk130.result = true := by decide +kernel
theorem ok130 : Done EdenMoment.prices 130 := ⟨Bundle0016.v2,pk130,check130⟩

private noncomputable def pk131 : Packet EdenMoment.prices 131 Bundle0016.v3 :=
  witness% EdenMoment.prices 131 Zone16.valid3 Bundle0016.v3
private theorem check131 : test 131 Bundle0016.v3 (EdenMoment.prices 131) pk131.result = true := by decide +kernel
theorem ok131 : Done EdenMoment.prices 131 := ⟨Bundle0016.v3,pk131,check131⟩
theorem ready : Complete prices 128 132 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok128) (EdenMoment.single ok129)) (EdenMoment.merge (EdenMoment.single ok130) (EdenMoment.single ok131)))
end TiltSeg0032
#print axioms TiltSeg0032.ready
