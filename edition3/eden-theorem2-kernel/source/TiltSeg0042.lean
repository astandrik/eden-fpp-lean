import TiltDB
import TiltImport
import Zone0021
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0042

private noncomputable def pk168 : Packet EdenMoment.prices 168 Bundle0021.v0 :=
  witness% EdenMoment.prices 168 Zone21.valid0 Bundle0021.v0
private theorem check168 : test 168 Bundle0021.v0 (EdenMoment.prices 168) pk168.result = true := by decide +kernel
theorem ok168 : Done EdenMoment.prices 168 := ⟨Bundle0021.v0,pk168,check168⟩

private noncomputable def pk169 : Packet EdenMoment.prices 169 Bundle0021.v1 :=
  witness% EdenMoment.prices 169 Zone21.valid1 Bundle0021.v1
private theorem check169 : test 169 Bundle0021.v1 (EdenMoment.prices 169) pk169.result = true := by decide +kernel
theorem ok169 : Done EdenMoment.prices 169 := ⟨Bundle0021.v1,pk169,check169⟩

private noncomputable def pk170 : Packet EdenMoment.prices 170 Bundle0021.v2 :=
  witness% EdenMoment.prices 170 Zone21.valid2 Bundle0021.v2
private theorem check170 : test 170 Bundle0021.v2 (EdenMoment.prices 170) pk170.result = true := by decide +kernel
theorem ok170 : Done EdenMoment.prices 170 := ⟨Bundle0021.v2,pk170,check170⟩

private noncomputable def pk171 : Packet EdenMoment.prices 171 Bundle0021.v3 :=
  witness% EdenMoment.prices 171 Zone21.valid3 Bundle0021.v3
private theorem check171 : test 171 Bundle0021.v3 (EdenMoment.prices 171) pk171.result = true := by decide +kernel
theorem ok171 : Done EdenMoment.prices 171 := ⟨Bundle0021.v3,pk171,check171⟩
theorem ready : Complete prices 168 172 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok168) (EdenMoment.single ok169)) (EdenMoment.merge (EdenMoment.single ok170) (EdenMoment.single ok171)))
end TiltSeg0042
#print axioms TiltSeg0042.ready
