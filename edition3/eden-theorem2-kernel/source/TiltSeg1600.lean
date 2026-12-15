import TiltDB
import TiltImport
import Zone0800
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1600

private noncomputable def pk6400 : Packet EdenMoment.prices 6400 Bundle0800.v0 :=
  witness% EdenMoment.prices 6400 Zone800.valid0 Bundle0800.v0
private theorem check6400 : test 6400 Bundle0800.v0 (EdenMoment.prices 6400) pk6400.result = true := by decide +kernel
theorem ok6400 : Done EdenMoment.prices 6400 := ⟨Bundle0800.v0,pk6400,check6400⟩

private noncomputable def pk6401 : Packet EdenMoment.prices 6401 Bundle0800.v1 :=
  witness% EdenMoment.prices 6401 Zone800.valid1 Bundle0800.v1
private theorem check6401 : test 6401 Bundle0800.v1 (EdenMoment.prices 6401) pk6401.result = true := by decide +kernel
theorem ok6401 : Done EdenMoment.prices 6401 := ⟨Bundle0800.v1,pk6401,check6401⟩

private noncomputable def pk6402 : Packet EdenMoment.prices 6402 Bundle0800.v2 :=
  witness% EdenMoment.prices 6402 Zone800.valid2 Bundle0800.v2
private theorem check6402 : test 6402 Bundle0800.v2 (EdenMoment.prices 6402) pk6402.result = true := by decide +kernel
theorem ok6402 : Done EdenMoment.prices 6402 := ⟨Bundle0800.v2,pk6402,check6402⟩

private noncomputable def pk6403 : Packet EdenMoment.prices 6403 Bundle0800.v3 :=
  witness% EdenMoment.prices 6403 Zone800.valid3 Bundle0800.v3
private theorem check6403 : test 6403 Bundle0800.v3 (EdenMoment.prices 6403) pk6403.result = true := by decide +kernel
theorem ok6403 : Done EdenMoment.prices 6403 := ⟨Bundle0800.v3,pk6403,check6403⟩
theorem ready : Complete prices 6400 6404 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6400) (EdenMoment.single ok6401)) (EdenMoment.merge (EdenMoment.single ok6402) (EdenMoment.single ok6403)))
end TiltSeg1600
#print axioms TiltSeg1600.ready
