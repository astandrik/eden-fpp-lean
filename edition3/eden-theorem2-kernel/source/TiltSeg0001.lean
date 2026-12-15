import TiltDB
import TiltImport
import Zone0000
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0001

private noncomputable def pk4 : Packet EdenMoment.prices 4 Bundle0000.v4 :=
  witness% EdenMoment.prices 4 Zone0.valid4 Bundle0000.v4
private theorem check4 : test 4 Bundle0000.v4 (EdenMoment.prices 4) pk4.result = true := by decide +kernel
theorem ok4 : Done EdenMoment.prices 4 := ⟨Bundle0000.v4,pk4,check4⟩

private noncomputable def pk5 : Packet EdenMoment.prices 5 Bundle0000.v5 :=
  witness% EdenMoment.prices 5 Zone0.valid5 Bundle0000.v5
private theorem check5 : test 5 Bundle0000.v5 (EdenMoment.prices 5) pk5.result = true := by decide +kernel
theorem ok5 : Done EdenMoment.prices 5 := ⟨Bundle0000.v5,pk5,check5⟩

private noncomputable def pk6 : Packet EdenMoment.prices 6 Bundle0000.v6 :=
  witness% EdenMoment.prices 6 Zone0.valid6 Bundle0000.v6
private theorem check6 : test 6 Bundle0000.v6 (EdenMoment.prices 6) pk6.result = true := by decide +kernel
theorem ok6 : Done EdenMoment.prices 6 := ⟨Bundle0000.v6,pk6,check6⟩

private noncomputable def pk7 : Packet EdenMoment.prices 7 Bundle0000.v7 :=
  witness% EdenMoment.prices 7 Zone0.valid7 Bundle0000.v7
private theorem check7 : test 7 Bundle0000.v7 (EdenMoment.prices 7) pk7.result = true := by decide +kernel
theorem ok7 : Done EdenMoment.prices 7 := ⟨Bundle0000.v7,pk7,check7⟩
theorem ready : Complete prices 4 8 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4) (EdenMoment.single ok5)) (EdenMoment.merge (EdenMoment.single ok6) (EdenMoment.single ok7)))
end TiltSeg0001
#print axioms TiltSeg0001.ready
