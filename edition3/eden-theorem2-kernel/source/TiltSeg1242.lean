import TiltDB
import TiltImport
import Zone0621
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1242

private noncomputable def pk4968 : Packet EdenMoment.prices 4968 Bundle0621.v0 :=
  witness% EdenMoment.prices 4968 Zone621.valid0 Bundle0621.v0
private theorem check4968 : test 4968 Bundle0621.v0 (EdenMoment.prices 4968) pk4968.result = true := by decide +kernel
theorem ok4968 : Done EdenMoment.prices 4968 := ⟨Bundle0621.v0,pk4968,check4968⟩

private noncomputable def pk4969 : Packet EdenMoment.prices 4969 Bundle0621.v1 :=
  witness% EdenMoment.prices 4969 Zone621.valid1 Bundle0621.v1
private theorem check4969 : test 4969 Bundle0621.v1 (EdenMoment.prices 4969) pk4969.result = true := by decide +kernel
theorem ok4969 : Done EdenMoment.prices 4969 := ⟨Bundle0621.v1,pk4969,check4969⟩

private noncomputable def pk4970 : Packet EdenMoment.prices 4970 Bundle0621.v2 :=
  witness% EdenMoment.prices 4970 Zone621.valid2 Bundle0621.v2
private theorem check4970 : test 4970 Bundle0621.v2 (EdenMoment.prices 4970) pk4970.result = true := by decide +kernel
theorem ok4970 : Done EdenMoment.prices 4970 := ⟨Bundle0621.v2,pk4970,check4970⟩

private noncomputable def pk4971 : Packet EdenMoment.prices 4971 Bundle0621.v3 :=
  witness% EdenMoment.prices 4971 Zone621.valid3 Bundle0621.v3
private theorem check4971 : test 4971 Bundle0621.v3 (EdenMoment.prices 4971) pk4971.result = true := by decide +kernel
theorem ok4971 : Done EdenMoment.prices 4971 := ⟨Bundle0621.v3,pk4971,check4971⟩
theorem ready : Complete prices 4968 4972 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4968) (EdenMoment.single ok4969)) (EdenMoment.merge (EdenMoment.single ok4970) (EdenMoment.single ok4971)))
end TiltSeg1242
#print axioms TiltSeg1242.ready
