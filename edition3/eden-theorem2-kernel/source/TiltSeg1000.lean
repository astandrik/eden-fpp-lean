import TiltDB
import TiltImport
import Zone0500
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1000

private noncomputable def pk4000 : Packet EdenMoment.prices 4000 Bundle0500.v0 :=
  witness% EdenMoment.prices 4000 Zone500.valid0 Bundle0500.v0
private theorem check4000 : test 4000 Bundle0500.v0 (EdenMoment.prices 4000) pk4000.result = true := by decide +kernel
theorem ok4000 : Done EdenMoment.prices 4000 := ⟨Bundle0500.v0,pk4000,check4000⟩

private noncomputable def pk4001 : Packet EdenMoment.prices 4001 Bundle0500.v1 :=
  witness% EdenMoment.prices 4001 Zone500.valid1 Bundle0500.v1
private theorem check4001 : test 4001 Bundle0500.v1 (EdenMoment.prices 4001) pk4001.result = true := by decide +kernel
theorem ok4001 : Done EdenMoment.prices 4001 := ⟨Bundle0500.v1,pk4001,check4001⟩

private noncomputable def pk4002 : Packet EdenMoment.prices 4002 Bundle0500.v2 :=
  witness% EdenMoment.prices 4002 Zone500.valid2 Bundle0500.v2
private theorem check4002 : test 4002 Bundle0500.v2 (EdenMoment.prices 4002) pk4002.result = true := by decide +kernel
theorem ok4002 : Done EdenMoment.prices 4002 := ⟨Bundle0500.v2,pk4002,check4002⟩

private noncomputable def pk4003 : Packet EdenMoment.prices 4003 Bundle0500.v3 :=
  witness% EdenMoment.prices 4003 Zone500.valid3 Bundle0500.v3
private theorem check4003 : test 4003 Bundle0500.v3 (EdenMoment.prices 4003) pk4003.result = true := by decide +kernel
theorem ok4003 : Done EdenMoment.prices 4003 := ⟨Bundle0500.v3,pk4003,check4003⟩
theorem ready : Complete prices 4000 4004 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4000) (EdenMoment.single ok4001)) (EdenMoment.merge (EdenMoment.single ok4002) (EdenMoment.single ok4003)))
end TiltSeg1000
#print axioms TiltSeg1000.ready
