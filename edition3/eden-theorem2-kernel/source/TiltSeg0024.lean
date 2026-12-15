import TiltDB
import TiltImport
import Zone0012
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0024

private noncomputable def pk96 : Packet EdenMoment.prices 96 Bundle0012.v0 :=
  witness% EdenMoment.prices 96 Zone12.valid0 Bundle0012.v0
private theorem check96 : test 96 Bundle0012.v0 (EdenMoment.prices 96) pk96.result = true := by decide +kernel
theorem ok96 : Done EdenMoment.prices 96 := ⟨Bundle0012.v0,pk96,check96⟩

private noncomputable def pk97 : Packet EdenMoment.prices 97 Bundle0012.v1 :=
  witness% EdenMoment.prices 97 Zone12.valid1 Bundle0012.v1
private theorem check97 : test 97 Bundle0012.v1 (EdenMoment.prices 97) pk97.result = true := by decide +kernel
theorem ok97 : Done EdenMoment.prices 97 := ⟨Bundle0012.v1,pk97,check97⟩

private noncomputable def pk98 : Packet EdenMoment.prices 98 Bundle0012.v2 :=
  witness% EdenMoment.prices 98 Zone12.valid2 Bundle0012.v2
private theorem check98 : test 98 Bundle0012.v2 (EdenMoment.prices 98) pk98.result = true := by decide +kernel
theorem ok98 : Done EdenMoment.prices 98 := ⟨Bundle0012.v2,pk98,check98⟩

private noncomputable def pk99 : Packet EdenMoment.prices 99 Bundle0012.v3 :=
  witness% EdenMoment.prices 99 Zone12.valid3 Bundle0012.v3
private theorem check99 : test 99 Bundle0012.v3 (EdenMoment.prices 99) pk99.result = true := by decide +kernel
theorem ok99 : Done EdenMoment.prices 99 := ⟨Bundle0012.v3,pk99,check99⟩
theorem ready : Complete prices 96 100 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok96) (EdenMoment.single ok97)) (EdenMoment.merge (EdenMoment.single ok98) (EdenMoment.single ok99)))
end TiltSeg0024
#print axioms TiltSeg0024.ready
