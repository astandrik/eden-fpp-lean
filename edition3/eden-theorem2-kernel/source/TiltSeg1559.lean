import TiltDB
import TiltImport
import Zone0779
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1559

private noncomputable def pk6236 : Packet EdenMoment.prices 6236 Bundle0779.v4 :=
  witness% EdenMoment.prices 6236 Zone779.valid4 Bundle0779.v4
private theorem check6236 : test 6236 Bundle0779.v4 (EdenMoment.prices 6236) pk6236.result = true := by decide +kernel
theorem ok6236 : Done EdenMoment.prices 6236 := ⟨Bundle0779.v4,pk6236,check6236⟩

private noncomputable def pk6237 : Packet EdenMoment.prices 6237 Bundle0779.v5 :=
  witness% EdenMoment.prices 6237 Zone779.valid5 Bundle0779.v5
private theorem check6237 : test 6237 Bundle0779.v5 (EdenMoment.prices 6237) pk6237.result = true := by decide +kernel
theorem ok6237 : Done EdenMoment.prices 6237 := ⟨Bundle0779.v5,pk6237,check6237⟩

private noncomputable def pk6238 : Packet EdenMoment.prices 6238 Bundle0779.v6 :=
  witness% EdenMoment.prices 6238 Zone779.valid6 Bundle0779.v6
private theorem check6238 : test 6238 Bundle0779.v6 (EdenMoment.prices 6238) pk6238.result = true := by decide +kernel
theorem ok6238 : Done EdenMoment.prices 6238 := ⟨Bundle0779.v6,pk6238,check6238⟩

private noncomputable def pk6239 : Packet EdenMoment.prices 6239 Bundle0779.v7 :=
  witness% EdenMoment.prices 6239 Zone779.valid7 Bundle0779.v7
private theorem check6239 : test 6239 Bundle0779.v7 (EdenMoment.prices 6239) pk6239.result = true := by decide +kernel
theorem ok6239 : Done EdenMoment.prices 6239 := ⟨Bundle0779.v7,pk6239,check6239⟩
theorem ready : Complete prices 6236 6240 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6236) (EdenMoment.single ok6237)) (EdenMoment.merge (EdenMoment.single ok6238) (EdenMoment.single ok6239)))
end TiltSeg1559
#print axioms TiltSeg1559.ready
