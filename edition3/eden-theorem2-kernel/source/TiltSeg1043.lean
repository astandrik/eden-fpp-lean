import TiltDB
import TiltImport
import Zone0521
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1043

private noncomputable def pk4172 : Packet EdenMoment.prices 4172 Bundle0521.v4 :=
  witness% EdenMoment.prices 4172 Zone521.valid4 Bundle0521.v4
private theorem check4172 : test 4172 Bundle0521.v4 (EdenMoment.prices 4172) pk4172.result = true := by decide +kernel
theorem ok4172 : Done EdenMoment.prices 4172 := ⟨Bundle0521.v4,pk4172,check4172⟩

private noncomputable def pk4173 : Packet EdenMoment.prices 4173 Bundle0521.v5 :=
  witness% EdenMoment.prices 4173 Zone521.valid5 Bundle0521.v5
private theorem check4173 : test 4173 Bundle0521.v5 (EdenMoment.prices 4173) pk4173.result = true := by decide +kernel
theorem ok4173 : Done EdenMoment.prices 4173 := ⟨Bundle0521.v5,pk4173,check4173⟩

private noncomputable def pk4174 : Packet EdenMoment.prices 4174 Bundle0521.v6 :=
  witness% EdenMoment.prices 4174 Zone521.valid6 Bundle0521.v6
private theorem check4174 : test 4174 Bundle0521.v6 (EdenMoment.prices 4174) pk4174.result = true := by decide +kernel
theorem ok4174 : Done EdenMoment.prices 4174 := ⟨Bundle0521.v6,pk4174,check4174⟩

private noncomputable def pk4175 : Packet EdenMoment.prices 4175 Bundle0521.v7 :=
  witness% EdenMoment.prices 4175 Zone521.valid7 Bundle0521.v7
private theorem check4175 : test 4175 Bundle0521.v7 (EdenMoment.prices 4175) pk4175.result = true := by decide +kernel
theorem ok4175 : Done EdenMoment.prices 4175 := ⟨Bundle0521.v7,pk4175,check4175⟩
theorem ready : Complete prices 4172 4176 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4172) (EdenMoment.single ok4173)) (EdenMoment.merge (EdenMoment.single ok4174) (EdenMoment.single ok4175)))
end TiltSeg1043
#print axioms TiltSeg1043.ready
