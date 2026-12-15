import TiltDB
import TiltImport
import Zone0559
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1118

private noncomputable def pk4472 : Packet EdenMoment.prices 4472 Bundle0559.v0 :=
  witness% EdenMoment.prices 4472 Zone559.valid0 Bundle0559.v0
private theorem check4472 : test 4472 Bundle0559.v0 (EdenMoment.prices 4472) pk4472.result = true := by decide +kernel
theorem ok4472 : Done EdenMoment.prices 4472 := ⟨Bundle0559.v0,pk4472,check4472⟩

private noncomputable def pk4473 : Packet EdenMoment.prices 4473 Bundle0559.v1 :=
  witness% EdenMoment.prices 4473 Zone559.valid1 Bundle0559.v1
private theorem check4473 : test 4473 Bundle0559.v1 (EdenMoment.prices 4473) pk4473.result = true := by decide +kernel
theorem ok4473 : Done EdenMoment.prices 4473 := ⟨Bundle0559.v1,pk4473,check4473⟩

private noncomputable def pk4474 : Packet EdenMoment.prices 4474 Bundle0559.v2 :=
  witness% EdenMoment.prices 4474 Zone559.valid2 Bundle0559.v2
private theorem check4474 : test 4474 Bundle0559.v2 (EdenMoment.prices 4474) pk4474.result = true := by decide +kernel
theorem ok4474 : Done EdenMoment.prices 4474 := ⟨Bundle0559.v2,pk4474,check4474⟩

private noncomputable def pk4475 : Packet EdenMoment.prices 4475 Bundle0559.v3 :=
  witness% EdenMoment.prices 4475 Zone559.valid3 Bundle0559.v3
private theorem check4475 : test 4475 Bundle0559.v3 (EdenMoment.prices 4475) pk4475.result = true := by decide +kernel
theorem ok4475 : Done EdenMoment.prices 4475 := ⟨Bundle0559.v3,pk4475,check4475⟩
theorem ready : Complete prices 4472 4476 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4472) (EdenMoment.single ok4473)) (EdenMoment.merge (EdenMoment.single ok4474) (EdenMoment.single ok4475)))
end TiltSeg1118
#print axioms TiltSeg1118.ready
