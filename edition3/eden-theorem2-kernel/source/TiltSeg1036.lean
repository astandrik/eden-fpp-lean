import TiltDB
import TiltImport
import Zone0518
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1036

private noncomputable def pk4144 : Packet EdenMoment.prices 4144 Bundle0518.v0 :=
  witness% EdenMoment.prices 4144 Zone518.valid0 Bundle0518.v0
private theorem check4144 : test 4144 Bundle0518.v0 (EdenMoment.prices 4144) pk4144.result = true := by decide +kernel
theorem ok4144 : Done EdenMoment.prices 4144 := ⟨Bundle0518.v0,pk4144,check4144⟩

private noncomputable def pk4145 : Packet EdenMoment.prices 4145 Bundle0518.v1 :=
  witness% EdenMoment.prices 4145 Zone518.valid1 Bundle0518.v1
private theorem check4145 : test 4145 Bundle0518.v1 (EdenMoment.prices 4145) pk4145.result = true := by decide +kernel
theorem ok4145 : Done EdenMoment.prices 4145 := ⟨Bundle0518.v1,pk4145,check4145⟩

private noncomputable def pk4146 : Packet EdenMoment.prices 4146 Bundle0518.v2 :=
  witness% EdenMoment.prices 4146 Zone518.valid2 Bundle0518.v2
private theorem check4146 : test 4146 Bundle0518.v2 (EdenMoment.prices 4146) pk4146.result = true := by decide +kernel
theorem ok4146 : Done EdenMoment.prices 4146 := ⟨Bundle0518.v2,pk4146,check4146⟩

private noncomputable def pk4147 : Packet EdenMoment.prices 4147 Bundle0518.v3 :=
  witness% EdenMoment.prices 4147 Zone518.valid3 Bundle0518.v3
private theorem check4147 : test 4147 Bundle0518.v3 (EdenMoment.prices 4147) pk4147.result = true := by decide +kernel
theorem ok4147 : Done EdenMoment.prices 4147 := ⟨Bundle0518.v3,pk4147,check4147⟩
theorem ready : Complete prices 4144 4148 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4144) (EdenMoment.single ok4145)) (EdenMoment.merge (EdenMoment.single ok4146) (EdenMoment.single ok4147)))
end TiltSeg1036
#print axioms TiltSeg1036.ready
