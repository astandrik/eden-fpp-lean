import TiltDB
import TiltImport
import Zone0675
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1350

private noncomputable def pk5400 : Packet EdenMoment.prices 5400 Bundle0675.v0 :=
  witness% EdenMoment.prices 5400 Zone675.valid0 Bundle0675.v0
private theorem check5400 : test 5400 Bundle0675.v0 (EdenMoment.prices 5400) pk5400.result = true := by decide +kernel
theorem ok5400 : Done EdenMoment.prices 5400 := ⟨Bundle0675.v0,pk5400,check5400⟩

private noncomputable def pk5401 : Packet EdenMoment.prices 5401 Bundle0675.v1 :=
  witness% EdenMoment.prices 5401 Zone675.valid1 Bundle0675.v1
private theorem check5401 : test 5401 Bundle0675.v1 (EdenMoment.prices 5401) pk5401.result = true := by decide +kernel
theorem ok5401 : Done EdenMoment.prices 5401 := ⟨Bundle0675.v1,pk5401,check5401⟩

private noncomputable def pk5402 : Packet EdenMoment.prices 5402 Bundle0675.v2 :=
  witness% EdenMoment.prices 5402 Zone675.valid2 Bundle0675.v2
private theorem check5402 : test 5402 Bundle0675.v2 (EdenMoment.prices 5402) pk5402.result = true := by decide +kernel
theorem ok5402 : Done EdenMoment.prices 5402 := ⟨Bundle0675.v2,pk5402,check5402⟩

private noncomputable def pk5403 : Packet EdenMoment.prices 5403 Bundle0675.v3 :=
  witness% EdenMoment.prices 5403 Zone675.valid3 Bundle0675.v3
private theorem check5403 : test 5403 Bundle0675.v3 (EdenMoment.prices 5403) pk5403.result = true := by decide +kernel
theorem ok5403 : Done EdenMoment.prices 5403 := ⟨Bundle0675.v3,pk5403,check5403⟩
theorem ready : Complete prices 5400 5404 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5400) (EdenMoment.single ok5401)) (EdenMoment.merge (EdenMoment.single ok5402) (EdenMoment.single ok5403)))
end TiltSeg1350
#print axioms TiltSeg1350.ready
