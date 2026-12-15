import TiltDB
import TiltImport
import Zone0507
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1014

private noncomputable def pk4056 : Packet EdenMoment.prices 4056 Bundle0507.v0 :=
  witness% EdenMoment.prices 4056 Zone507.valid0 Bundle0507.v0
private theorem check4056 : test 4056 Bundle0507.v0 (EdenMoment.prices 4056) pk4056.result = true := by decide +kernel
theorem ok4056 : Done EdenMoment.prices 4056 := ⟨Bundle0507.v0,pk4056,check4056⟩

private noncomputable def pk4057 : Packet EdenMoment.prices 4057 Bundle0507.v1 :=
  witness% EdenMoment.prices 4057 Zone507.valid1 Bundle0507.v1
private theorem check4057 : test 4057 Bundle0507.v1 (EdenMoment.prices 4057) pk4057.result = true := by decide +kernel
theorem ok4057 : Done EdenMoment.prices 4057 := ⟨Bundle0507.v1,pk4057,check4057⟩

private noncomputable def pk4058 : Packet EdenMoment.prices 4058 Bundle0507.v2 :=
  witness% EdenMoment.prices 4058 Zone507.valid2 Bundle0507.v2
private theorem check4058 : test 4058 Bundle0507.v2 (EdenMoment.prices 4058) pk4058.result = true := by decide +kernel
theorem ok4058 : Done EdenMoment.prices 4058 := ⟨Bundle0507.v2,pk4058,check4058⟩

private noncomputable def pk4059 : Packet EdenMoment.prices 4059 Bundle0507.v3 :=
  witness% EdenMoment.prices 4059 Zone507.valid3 Bundle0507.v3
private theorem check4059 : test 4059 Bundle0507.v3 (EdenMoment.prices 4059) pk4059.result = true := by decide +kernel
theorem ok4059 : Done EdenMoment.prices 4059 := ⟨Bundle0507.v3,pk4059,check4059⟩
theorem ready : Complete prices 4056 4060 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4056) (EdenMoment.single ok4057)) (EdenMoment.merge (EdenMoment.single ok4058) (EdenMoment.single ok4059)))
end TiltSeg1014
#print axioms TiltSeg1014.ready
