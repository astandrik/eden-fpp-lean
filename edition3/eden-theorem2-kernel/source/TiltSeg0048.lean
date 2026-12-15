import TiltDB
import TiltImport
import Zone0024
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0048

private noncomputable def pk192 : Packet EdenMoment.prices 192 Bundle0024.v0 :=
  witness% EdenMoment.prices 192 Zone24.valid0 Bundle0024.v0
private theorem check192 : test 192 Bundle0024.v0 (EdenMoment.prices 192) pk192.result = true := by decide +kernel
theorem ok192 : Done EdenMoment.prices 192 := ⟨Bundle0024.v0,pk192,check192⟩

private noncomputable def pk193 : Packet EdenMoment.prices 193 Bundle0024.v1 :=
  witness% EdenMoment.prices 193 Zone24.valid1 Bundle0024.v1
private theorem check193 : test 193 Bundle0024.v1 (EdenMoment.prices 193) pk193.result = true := by decide +kernel
theorem ok193 : Done EdenMoment.prices 193 := ⟨Bundle0024.v1,pk193,check193⟩

private noncomputable def pk194 : Packet EdenMoment.prices 194 Bundle0024.v2 :=
  witness% EdenMoment.prices 194 Zone24.valid2 Bundle0024.v2
private theorem check194 : test 194 Bundle0024.v2 (EdenMoment.prices 194) pk194.result = true := by decide +kernel
theorem ok194 : Done EdenMoment.prices 194 := ⟨Bundle0024.v2,pk194,check194⟩

private noncomputable def pk195 : Packet EdenMoment.prices 195 Bundle0024.v3 :=
  witness% EdenMoment.prices 195 Zone24.valid3 Bundle0024.v3
private theorem check195 : test 195 Bundle0024.v3 (EdenMoment.prices 195) pk195.result = true := by decide +kernel
theorem ok195 : Done EdenMoment.prices 195 := ⟨Bundle0024.v3,pk195,check195⟩
theorem ready : Complete prices 192 196 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok192) (EdenMoment.single ok193)) (EdenMoment.merge (EdenMoment.single ok194) (EdenMoment.single ok195)))
end TiltSeg0048
#print axioms TiltSeg0048.ready
